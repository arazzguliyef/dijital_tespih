import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:vibration/vibration.dart';
import '../core/app_colors.dart';
import '../core/app_strings.dart';
import '../data/app_data.dart';
import '../services/preferences_service.dart';
import 'widgets/drawer_menu.dart';
import 'widgets/zikir_counter_widget.dart';
import 'widgets/zikir_list_widget.dart';
import 'sureler_page.dart';

class ZikirmatikScreen extends StatefulWidget {
  const ZikirmatikScreen({super.key});

  @override
  State<ZikirmatikScreen> createState() => _ZikirmatikScreenState();
}

class _ZikirmatikScreenState extends State<ZikirmatikScreen> with SingleTickerProviderStateMixin {
  // 0: Ana Sayfa (33'lü), 1: Gelişmiş (100'lü), 2: Kısa Sureler
  int _selectedIndex = 0;
  
  // SAYAÇ DEĞİŞKENLERİ
  int _counter = 0;
  int _currentStage = 0;
  late AnimationController _pulseController;
  final PreferencesService _prefsService = PreferencesService();

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 100),
      lowerBound: 0.95,
      upperBound: 1.0,
    );
     // Başlangıçta eğer gerekirse kayıtlı veriyi burada da yükleyebiliriz.
     // Şimdilik sadece mod değişince yüklüyoruz.
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  // Aktif moda göre zikir listesini ve hedef sayıyı döndürür
  List<Map<String, dynamic>> get _currentZikirList => 
      _selectedIndex == 1 ? AppData.gelismisZikirler : AppData.standartZikirler;
  
  int get _targetCount => _selectedIndex == 1 ? 100 : 33;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
      if (_selectedIndex == 1) {
        // Gelişmiş moda geçince kaldığı yeri yükle
        _loadGelismisState(); 
      } else {
        // Diğer modlarda sıfırdan başla
        _counter = 0;
        _currentStage = 0;
      }
    });
    Navigator.pop(context); // Drawer'ı kapat
  }

  Future<void> _loadGelismisState() async {
    final state = await _prefsService.loadAdvancedState();
    setState(() {
      _counter = state['counter']!;
      _currentStage = state['stage']!;
    });
  }

  Future<void> _incrementCounter() async {
    // Sadece Sayaç Modlarında Çalış (0 ve 1)
    if (_selectedIndex == 2) return;

    _pulseController.forward().then((_) => _pulseController.reverse());

    if (await Vibration.hasVibrator() ?? false) {
      Vibration.vibrate(duration: 40);
    } else {
      HapticFeedback.lightImpact();
    }

    setState(() {
      _counter++;
      
      // Gelişmiş modda her artışta kaydet
      if (_selectedIndex == 1) {
        _prefsService.saveAdvancedState(_counter, _currentStage);
      }

      if (_counter > _targetCount) {
        // Aşama Değişimi
        _counter = 1;
        if (_currentStage < _currentZikirList.length - 1) {
          _currentStage++;
           // AŞAMA GEÇİŞİ TİTREŞİMİ (Sert)
          Vibration.vibrate(duration: 400, amplitude: 255);
        } else {
          // DÖNGÜ TAMAMLANDI (Başa Dön)
          _currentStage = 0;
           // TUR BİTİŞ TİTREŞİMİ (Çok Sert)
          Vibration.vibrate(duration: 600, amplitude: 255);
        }
        
        // Aşama değişince de kaydet
        if (_selectedIndex == 1) {
          _prefsService.saveAdvancedState(_counter, _currentStage);
        }
      } else if (_counter == _targetCount) {
        // HEDEFE ULAŞILDI UYARISI
        Vibration.vibrate(duration: 150, amplitude: 128);
      }
    });
  }

  void _reset() async {
    Vibration.vibrate(duration: 50);
    
    setState(() {
      _counter = 0;
      _currentStage = 0;
    });

    // Eğer gelişmiş moddaysa kayıtlı veriyi de temizle
    if (_selectedIndex == 1) {
      await _prefsService.clearAdvancedState();
    }
  }

  @override
  Widget build(BuildContext context) {
    // Aktif sayfa başlığı
    String appBarTitle;
    if (_selectedIndex == 0) appBarTitle = AppStrings.appTitle;
    else if (_selectedIndex == 1) appBarTitle = AppStrings.advancedTitle;
    else appBarTitle = AppStrings.surahsTitle;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text(appBarTitle),
        actions: _selectedIndex != 2 ? [
          IconButton(
            onPressed: _reset,
            icon: const Icon(Icons.refresh_rounded),
            tooltip: AppStrings.resetTooltip,
          ),
        ] : null,
      ),
      drawer: DrawerMenu(
        selectedIndex: _selectedIndex,
        onItemTapped: _onItemTapped,
      ),
      body: _selectedIndex == 2 
          ? const SurelerPage() 
          : _buildCounterPage(),
    );
  }

  Widget _buildCounterPage() {
    Color activeColor = _currentZikirList[_currentStage]['color'];

    return InkWell(
      onTap: _incrementCounter,
      splashColor: activeColor.withOpacity(0.1),
      highlightColor: activeColor.withOpacity(0.05),
      child: Stack(
        children: [
          // Arka plan
          Positioned.fill(
              child: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [AppColors.background, AppColors.black],
                  ),
                ),
              ),
            ),
          SafeArea(
            child: Column(
              children: [
                const Spacer(flex: 1),
                // Sayaç Widget'ı
                ZikirCounterWidget(
                  counter: _counter,
                  targetCount: _targetCount,
                  activeColor: activeColor,
                  pulseController: _pulseController,
                ),
                const Spacer(flex: 2),
                // Liste Widget'ı
                ZikirListWidget(
                  zikirList: _currentZikirList,
                  currentStage: _currentStage,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

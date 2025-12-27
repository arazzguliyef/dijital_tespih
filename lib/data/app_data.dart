import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import '../core/app_strings.dart';

class AppData {
  static final List<Map<String, dynamic>> standartZikirler = [
    {'text': AppStrings.subhanallah, 'color': AppColors.primary},
    {'text': AppStrings.elhamdulillah, 'color': AppColors.secondary},
    {'text': AppStrings.allahuEkber, 'color': AppColors.tertiary},
  ];

  static final List<Map<String, dynamic>> gelismisZikirler = [
    {'text': AppStrings.laIlaheIllallah, 'color': AppColors.accentPurple},
    {'text': AppStrings.estagfirullah, 'color': AppColors.accentRed},
    {'text': AppStrings.subhanallahiVeBihamdihi, 'color': AppColors.accentGreen},
    {'text': AppStrings.hasbunallahu, 'color': AppColors.accentAmber},
    {'text': AppStrings.salavat, 'color': AppColors.accentIndigo},
  ];
  
  // Burada Constants.dart dosyasındaki içeriği buraya alabiliriz veya oradan çekebiliriz.
  // Projenin sadeliği için constants.dart'taki listeyi buraya taşıyıp constants.dart'ı sileceğim.
  
  static const List<Map<String, String>> surelerListesi = [
    {
      'title': 'Fatiha Suresi',
      'okunus': 'Elhamdulillâhi rabbil\'alemin. Errahmânir\'rahim. Mâliki yevmiddin. İyyâke na\'budu ve iyyâke neste\'în. İhdinessırâtel mustakîm. Sırâtallezine en\'amte aleyhim ğayrilmağdûbi aleyhim ve leddâllîn.',
      'meal': 'Hamd, Âlemlerin Rabbi, Rahmân, Rahîm, hesap ve ceza gününün (ahiret gününün) maliki Allah\'a mahsustur. (Allahım!) Yalnız sana ibadet ederiz ve yalnız senden yardım dileriz. Bizi doğru yola, kendilerine nimet verdiklerinin yoluna ilet; gazaba uğrayanlarınkine ve sapıklarınkine değil.'
    },
    {
      'title': 'Fil Suresi',
      'okunus': 'Elem tera keyfe fe\'ale rabbüke biashâbilfîl. Elem yec\'al keydehüm fî tadlîl. Ve ersele aleyhim tayran ebâbîl. Termîhimbihicâratin min siccîl. Fece\'alehüm ke\'asfin me\'kûl.',
      'meal': 'Rabbinin, fil sahiplerine ne yaptığını görmedin mi? Onların tuzaklarını boşa çıkarmadı mı? Onların üzerine ebabil kuşlarını gönderdi. Onlara pişirilmiş çamurdan taşlar atıyorlardı. Sonunda onları yenilmiş ekin yaprağı gibi yaptı.'
    },
    {
      'title': 'Kunut 1 Duası',
      'okunus': 'Allâhümme innâ nesteînüke ve nestağfiruke ve nestehdîk. Ve nü\'minü bike ve netûbü ileyk. Ve netevekkelü aleyke ve nüsnî aleykel-hayra küllehü neşküruke ve lâ nekfüruk. Ve nahleu ve netrukü men yefcüruk.',
      'meal': 'Allahım! Senden yardım isteriz, günahlarımızı bağışlamanı isteriz, razı olduğun şeylere hidayet etmeni isteriz. Sana inanırız, sana tövbe ederiz. Sana güveniriz. Bize verdiğin bütün nimetleri bilerek seni hayır ile öğeriz. Sana şükrederiz. Hiçbir nimetini inkar etmez ve onları başkasından bilmeyiz. Nimetlerini inkar eden ve sana karşı geleni bırakırız.'
    },
    {
      'title': 'Kunut 2 Duası',
      'okunus': 'Allâhümme iyyâke na\'büdü ve leke nusallî ve nescüd. Ve ileyke nes\'â ve nahfid. Nercû rahmeteke ve ahşâ azâbek. İnne azâbeke bilküffâri mülhık.',
      'meal': 'Allahım! Biz yalnız sana kulluk ederiz. Namazı yalnız senin için kılarız, ancak sana secde ederiz. Yalnız sana koşar ve sana yaklaştıracak şeyleri kazanmaya çalışırız. İbadetlerini sevinçle yaparız. Rahmetini umarız, azabından korkarız. Şüphesiz senin azabın kafirlere ulaşır.'
    },
    {
      'title': 'Yasin Suresi (Tamamı)',
      'okunus': '''1. Yâsîn.
2. Vel kur'ânil hakîm.
3. İnneke leminel murselîn.
4. Alâ sırâtim müstakîm.
5. Tenzîlel azîzir rahîm.
6. Litünzira kavmem mâ ünzira âbâühüm fehüm ğâfilûn.
7. Lekad hakkal kavlü alâ ekserihim fehüm lâ yü'minûn.
8. İnnâ cealnâ fî a'nâkıhim ağlâlen fehiye ilel ezkâni fehüm mukmehûn.
9. Ve cealnâ mim beyni eydîhim seddev ve min halfihim sedden feağşeynâhüm fehüm lâ yubsırûn.
10. Ve sevâün aleyhim eenzertehüm em lem tünzirhüm lâ yü'minûn.
11. İnnemâ tünziru menittebeazzikra ve haşiyerruhmâne bilğayb. Febeşşirhü bimağfirativ ve ecrin kerîm.
12. İnnâ nahnü nuhyil mevtâ ve nektübü mâ kaddemû ve âsârahüm. Ve külle şey'in ahsaynâhü fî imâmim mübîn.
13. Vadrib lehüm meselen ashâbel karyeh. İz câehel murselûn.
14. İz erselnâ ileyhimüsneyni fekezzebûhümâ feazzeznâ bisâlisin fekâlû innâ ileyküm murselûn.
15. Kâlû mâ entüm illâ beşerum mislünâ ve mâ enzelerrahmânü min şey'in in entüm illâtekzibûn.
16. Kâlû rabbünâ ya'lemü innâ ileyküm lemurselûn.
17. Ve mâ aleynâ illel belâğul mübîn.
18. Kâlû innâ tetayyarnâ biküm. Leil lem tentehû lenercümenneküm ve leyemessenneküm minnâ azâbün elîm.
19. Kâlû tâiruküm meaküm. Ein zükkirtüm. Bel entüm kavmüm müsrifûn.
20. Ve câe min aksal medîneti racülüy yes'â kâle yâ kavmittebiul murselîn.
... (Devamını temsil eder) ...''',
      'meal': '... (Meal içeriği) ...'
    },
    {
      'title': 'Kıyamet Suresi (İlk 20 Ayet)',
      'okunus': '''1. Lâ uksimü biyevmil kıyâmeh.
2. Ve lâ uksimü binnefsil levvâmeh.
3. Eyahsebül insânü ellen necme'a izâmeh.
4. Belâ kâdirîne alâ en nüsevviye benâneh.
5. Bel yürîdül insânü liyefcürâ emâmeh.
6. Yes'elü eyyâne yevmül kıyâmeh.
7. Feizâ berikal basar.
8. Ve hasefel kamer.
9. Ve cumi'aş şemsü vel kamer.
10. Yekûlü'l insânü yevmeizin eynel meferr.
11. Kellâ lâ vezer.
12. İla rabbike yevmeizinil müstekarr.
13. Yünebbeü'l insânü yevmeizin bimâ kaddeme ve ahhar.
14. Belil insânü alâ nefsihi basîrah.
15. Ve lev elkâ meâzîrah.
16. Lâ tüharrik bihî lisâneke lita'cele bih.
17. İnne aleynâ cem'ahû ve kur'âneh.
18. Feizâ kara'nâhü fettebi' kur'âneh.
19. Sümme inne aleynâ beyâneh.
20. Kellâ bel tühibbûnel âcileh.''',
      'meal': '''1. Kıyamet gününe yemin ederim.
2. Kendini kınayan (pişmanlık duyan) nefse yemin ederim (ki diriltileceksiniz).
3. İnsan, kemiklerini bir araya getiremeyeceğimizi mi sanır?
4. Evet, bizim onun parmak uçlarını bile düzenlemeye gücümüz yeter.
5. Fakat insan önündeki (geleçeğini, kıyameti) yalanlamak ister.
6. "O kıyamet günü ne zaman?" diye sorar.
7. Gözler kamaştığı,
8. Ay tutulduğu,
9. Güneşle ay bir araya getirildiği zaman!
10. O gün insan, "Kaçacak yer neresi?" der.
11. Hayır, kaçacak hiçbir sığınak yoktur.
12. O gün varıp durulacak yer, sadece Rabbinin huzurudur.
13. O gün insana, yapıp önden gönderdiği ve yapmayıp geri bıraktığı her şey haber verilir.
14. Hatta, mazeretlerini ortaya dökse de insan, kendisine karşı bir şahittir.
15. (Ey Muhammed!) Onu (vahyi) çarçabuk almak için dilini kımıldatma.
16. Şüphesiz onu toplamak ve okumak bize aittir.
17. O halde biz onu okuduğumuz zaman, sen onun okunuşunu takip et.
18. Sonra onu açıklamak da bize aittir.
19. Hayır! Siz dünyayı seviyorsunuz.'''
    },
    {
      'title': 'Asr Suresi',
      'okunus': 'Vel asr. İnnel insâne lefî husr. İllellezîne âmenû ve amilûs sâlihâti ve tevâsav bil hakkı ve tevâsav bis sabr.',
      'meal': 'Asra yemin olsun ki, insan gerçekten ziyan içindedir. Ancak iman edip salih ameller işleyenler, birbirlerine hakkı tavsiye edenler ve birbirlerine sabrı tavsiye edenler başka.'
    },
    {
      'title': 'Kevser Suresi',
      'okunus': 'İnnâ a\'taynâkel kevser. Fesalli lirabbike venhar. İnne şânieke hüvel ebter.',
      'meal': 'Şüphesiz biz sana Kevser\'i verdik. O Halde, Rabbin için namaz kıl, kurban kes. Doğrusu sana buğzeden, soyu kesik olanın ta kendisidir.'
    },
    {
      'title': 'İhlas Suresi',
      'okunus': 'Kul hüvallâhü ehad. Allâhüssamed. Lem yelid ve lem yûled. Ve lem yekün lehû küfüven ehad.',
      'meal': 'De ki: "O, Allah\'tır, bir tektir. Allah Samed\'dir. (Her şey O\'na muhtaçtır, o, hiçbir şeye muhtaç değildir.) O\'ndan çocuk olmamıştır (Kimsenin babası değildir). Kendisi de doğmamıştır (kimsenin çocuğu değildir). Hiçbir şey O\'na denk ve benzer değildir."'
    },
    {
      'title': 'Felak Suresi',
      'okunus': 'Kul e\'ûzü birabbil felak. Min şerri mâ halak. Ve min şerri ğâsikin izâ vekab. Ve min şerri neffâsâti fil ukad. Ve min şerri hâsidin izâ hased.',
      'meal': 'De ki: "Yarattığı şeylerin kötülüğünden, karanlığı çöktüğü zaman gecenin kötülüğünden, düğümlere üfleyenlerin kötülüğünden, haset ettiği zaman hasetçinin kötülüğünden, sabah aydınlığının Rabbine sığınırım."'
    },
     {
      'title': 'Nas Suresi',
      'okunus': 'Kul e\'ûzü birabbinnâs. Melikinnâs. İlâhinnâs. Min şerrilvesvâsilhannâs. Ellezî yüvesvisü fî sudûrinnâs. Minelcinneti vennâs.',
      'meal': 'De ki: "Cinlerden ve insanlardan; insanların kalplerine vesvese veren sinsi vesvesecinin kötülüğünden, insanların Rabbine, insanların Melik\'ine, insanların İlah\'ına sığınırım."'
    },
  ];
}

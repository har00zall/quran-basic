import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:quran/app_data_helper.dart';

class SurahPage {
  SurahPage(this.surahName, this.surahPage);

  final String surahName;
  final int surahPage;
}

class QuranRecitationPage extends StatefulWidget {
  const QuranRecitationPage({super.key});

  @override
  State<QuranRecitationPage> createState() => _QuranRecitationPageState();
}

class _QuranRecitationPageState extends State<QuranRecitationPage> {
  PageController quranController = PageController();
  late PreferredSizeWidget appBar;

  int currentPage = 0;
  String pageNumber = "001";
  String currentJuz = "1";
  String currentSurahName = "";
  int currentSurahIndex = 0;
  Map<int, SurahPage> surah = {
    1: SurahPage("الفَاتِحَة", 1),
    2: SurahPage("البَقَرَة", 2),
    3: SurahPage("آل عِمرَان", 50),
    4: SurahPage("النِّسَاء", 77),
    5: SurahPage("المَائدة", 106),
    6: SurahPage("الأنعَام", 128),
    7: SurahPage("الأعرَاف", 151),
    8: SurahPage("الأنفَال", 177),
    9: SurahPage("التوبَة", 187),
    10: SurahPage("يُونس", 208),
    11: SurahPage("هُود", 221),
    12: SurahPage("يُوسُف", 235),
    13: SurahPage("الرَّعْد", 249),
    14: SurahPage("إبراهِيم", 255),
    15: SurahPage("الحِجْر", 262),
    16: SurahPage("النَّحْل", 267),
    17: SurahPage("الإسْرَاء", 282),
    18: SurahPage("الكهْف", 293),
    19: SurahPage("مَريَم", 305),
    20: SurahPage("طه", 312),
    21: SurahPage("الأنبيَاء", 322),
    22: SurahPage("الحَج", 332),
    23: SurahPage("المُؤمنون", 342),
    24: SurahPage("النُّور", 250),
    25: SurahPage("الفُرْقان", 259),
    26: SurahPage("الشُّعَرَاء", 367),
    27: SurahPage("النَّمْل", 377),
    28: SurahPage("القَصَص", 385),
    29: SurahPage("العَنكبوت", 396),
    30: SurahPage("الرُّوم", 404),
    31: SurahPage("لقمَان", 411),
    32: SurahPage("السَّجدَة", 415),
    33: SurahPage("الأحزَاب", 418),
    34: SurahPage("سَبَأ", 428),
    35: SurahPage("فَاطِر", 434),
    36: SurahPage("يس", 440),
    37: SurahPage("الصَّافات", 446),
    38: SurahPage("ص", 453),
    39: SurahPage("الزُّمَر", 458),
    40: SurahPage("غَافِر", 467),
    41: SurahPage("فُصِّلَتْ", 477),
    42: SurahPage("الشُّورَى", 483),
    43: SurahPage("الزُّخْرُف", 489),
    44: SurahPage("الدُّخان", 496),
    45: SurahPage("الجاثِية", 499),
    46: SurahPage("الأحقاف", 502),
    47: SurahPage("مُحَمّد", 507),
    48: SurahPage("الفَتْح", 511),
    49: SurahPage("الحُجُرات", 515),
    50: SurahPage("ق", 518),
    51: SurahPage("الذَّاريَات", 520),
    52: SurahPage("الطُّور", 523),
    53: SurahPage("النَّجْم", 526),
    54: SurahPage("القَمَر", 528),
    55: SurahPage("الرَّحمن", 531),
    56: SurahPage("الواقِعَة", 534),
    57: SurahPage("الحَديد", 537),
    58: SurahPage("المُجادَلة", 542),
    59: SurahPage("الحَشْر", 545),
    60: SurahPage("المُمتَحَنة", 549),
    61: SurahPage("الصَّف", 551),
    62: SurahPage("الجُّمُعة", 553),
    63: SurahPage("المُنافِقُون", 554),
    64: SurahPage("التَّغابُن", 556),
    65: SurahPage("الطَّلاق", 558),
    66: SurahPage("التَّحْريم", 560),
    67: SurahPage("المُلْك", 562),
    68: SurahPage("القَلـََم", 564),
    69: SurahPage("الحَاقّـَة", 566),
    70: SurahPage("المَعارِج", 568),
    71: SurahPage("نُوح", 570),
    72: SurahPage("الجِنّ", 572),
    73: SurahPage("المُزَّمّـِل", 574),
    74: SurahPage("المُدَّثــِّر", 575),
    75: SurahPage("القِيامَة", 577),
    76: SurahPage("الإنسان", 578),
    77: SurahPage("المُرسَلات", 580),
    78: SurahPage("النـَّبأ", 582),
    79: SurahPage("النـّازِعات", 583),
    80: SurahPage("عَبَس", 585),
    81: SurahPage("التـَّكْوير", 586),
    82: SurahPage("الإنفِطار", 587),
    83: SurahPage("المُطـَفِّفين", 587),
    84: SurahPage("الإنشِقاق", 589),
    85: SurahPage("البُروج", 590),
    86: SurahPage("الطّارق", 591),
    87: SurahPage("الأعلی", 591),
    88: SurahPage("الغاشِيَة", 592),
    89: SurahPage("الفَجْر", 593),
    90: SurahPage("البَـلـَد", 594),
    91: SurahPage("الشــَّمْس", 595),
    92: SurahPage("اللـَّيل", 595),
    93: SurahPage("الضُّحی", 596),
    94: SurahPage("الشَّرْح", 596),
    95: SurahPage("التـِّين", 597),
    96: SurahPage("العَلـَق", 597),
    97: SurahPage("القـَدر", 598),
    98: SurahPage("البَيِّنَة", 598),
    99: SurahPage("الزلزَلة", 599),
    100: SurahPage("العَادِيات", 599),
    101: SurahPage("القارِعَة", 600),
    102: SurahPage("التَكاثـُر", 600),
    103: SurahPage("العَصْر", 601),
    104: SurahPage("الهُمَزَة", 601),
    105: SurahPage("الفِيل", 601),
    106: SurahPage("قـُرَيْش", 602),
    107: SurahPage("المَاعُون", 602),
    108: SurahPage("الكَوْثَر", 602),
    109: SurahPage("الكَافِرُون", 603),
    110: SurahPage("النـَّصر", 603),
    111: SurahPage("المَسَد", 603),
    112: SurahPage("الإخْلَاص", 604),
    113: SurahPage("الفَلَق", 604),
    114: SurahPage("النَّاس", 604)
  };

  String getSurahName(int page) {
    // ignore: no_leading_underscores_for_local_identifiers
    String _surahname = "";
    try {
      for (int i = 0; i < surah.length; i++) {
        if (page >= surah.values.toList()[i].surahPage &&
            page < surah.values.toList()[i + 1].surahPage) {
          _surahname = surah.values.toList()[i].surahName;
          break;
        }
      }
    } catch (e) {
      //e
      _surahname = surah[114]!.surahName;
    }

    return _surahname;
  }

  @override
  void initState() {
    super.initState();

    if (AppDataHelper.quranMemory.containsKey("currentPage")) {
      currentPage = AppDataHelper.quranMemory.get("currentPage");
    } else {
      currentPage = 0;
      AppDataHelper.quranMemory.put("currentPage", currentPage);
    }
    quranController = PageController(initialPage: currentPage);

    currentJuz = ((currentPage ~/ 21.5) + 1).toString();

    try {
      for (int i = 0; i < surah.length; i++) {
        if (currentPage >= surah.values.toList()[i].surahPage - 1 &&
            currentPage < surah.values.toList()[i + 1].surahPage - 1) {
          currentSurahName = surah.values.toList()[i].surahName;
          break;
        }
      }
    } catch (e) {
      //e
      currentSurahName = surah[114]!.surahName;
    }
  }

  @override
  void dispose() {
    super.dispose();
    quranController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    appBar = AppBar(
      backgroundColor: const Color.fromARGB(235, 4, 67, 67),
      actions: [
        DropdownButton(
            alignment: Alignment.centerRight,
            style: const TextStyle(
                color: Color.fromARGB(255, 247, 247, 247),
                fontSize: 20,
                decoration: TextDecoration.none),
            value: currentSurahIndex,
            items: [
              ...List.generate(surah.length, (index) {
                return DropdownMenuItem(
                    alignment: Alignment.centerRight,
                    value: index,
                    child: Text(
                      surah[index + 1]!.surahName,
                      textDirection: TextDirection.rtl,
                      textAlign: TextAlign.right,
                      style: const TextStyle(
                          color: Color.fromARGB(255, 0, 0, 0),
                          fontSize: 20,
                          decoration: TextDecoration.none),
                    ));
              })
            ],
            onChanged: (value) {
              setState(() {
                currentSurahIndex = value!;

                quranController
                    .jumpToPage(surah[currentSurahIndex + 1]!.surahPage - 1);
              });
            }),
        GestureDetector(
            onLongPress: () {
              showModalBottomSheet(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                context: context,
                builder: (context) {
                  if (!AppDataHelper.quranMemory
                      .containsKey("quranBookmarks")) {
                    return const Center(
                      child: Text("No Bookmarks"),
                    );
                  }

                  List<int> bookmarked =
                      AppDataHelper.quranMemory.get("quranBookmarks");

                  return Padding(
                    padding: const EdgeInsets.fromLTRB(5, 5, 5, 5),
                    child: ListView(
                      children: [
                        Column(
                          children: [
                            ...List.generate(bookmarked.length, (index) {
                              return ListTile(
                                onTap: () {
                                  quranController.jumpToPage(bookmarked[index]);
                                },
                                title: Text(
                                    (bookmarked[index] + 1).toStringAsFixed(0)),
                                trailing:
                                    Text(getSurahName(bookmarked[index] + 1)),
                              );
                            })
                          ],
                        )
                      ],
                    ),
                  );
                },
              );
            },
            onTap: () async {
              setState(() {
                if (!AppDataHelper.quranMemory.containsKey("quranBookmarks")) {
                  List<int> bookmarked = [currentPage];
                  AppDataHelper.quranMemory.put("quranBookmarks", bookmarked);
                } else {
                  List<int> bookmarked =
                      AppDataHelper.quranMemory.get("quranBookmarks");

                  if (bookmarked.contains(currentPage)) {
                    bookmarked.remove(currentPage);
                  } else {
                    bookmarked.add(currentPage);
                  }

                  AppDataHelper.quranMemory.put("quranBookmarks", bookmarked);
                }
              });
            },
            child: Padding(
              padding: const EdgeInsets.only(left: 10, right: 10),
              child: AppDataHelper.quranMemory.containsKey("quranBookmarks") &&
                      (AppDataHelper.quranMemory.get("quranBookmarks")
                              as List<int>)
                          .contains(currentPage)
                  ? const Icon(
                      Icons.bookmark,
                      color: Colors.white,
                    )
                  : const Icon(
                      Icons.bookmark_border,
                      color: Colors.white,
                    ),
            ))
      ],
    );

    return Scaffold(
      appBar: appBar,
      body: SafeArea(
        child: PageView.builder(
          controller: quranController,
          onPageChanged: (value) {
            setState(() {
              currentPage = value;
              AppDataHelper.quranMemory
                  .put("currentQuranRecitationPage", value);
              // if ((value + 1) % 21 == 0) currentJuz = (((value)/21) + 1).toStringAsFixed(0);
              currentJuz =
                  (clampDouble((value ~/ 20.02) + 1, 1, 30)).toStringAsFixed(0);
              try {
                for (int i = 0; i < surah.length; i++) {
                  if (currentPage >= surah.values.toList()[i].surahPage - 1 &&
                      currentPage <
                          surah.values.toList()[i + 1].surahPage - 1) {
                    currentSurahName = surah.values.toList()[i].surahName;
                    currentSurahIndex = surah.keys.firstWhere((element) =>
                            surah[element]!.surahName == currentSurahName) -
                        1;
                    break;
                  }
                }
              } catch (e) {
                //e
                currentSurahName = surah[114]!.surahName;
                currentSurahIndex = 114 - 1;
              }
            });
          },
          reverse: true,
          itemCount: 604,
          itemBuilder: (context, index) {
            if (index < 9) {
              pageNumber = "00${index + 1}";
            } else if (index > 8 && index < 99) {
              pageNumber = "0${index + 1}";
            } else if (index > 98) {
              pageNumber = "${index + 1}";
            }

            // print(pageNumber);

            return ListView(
              shrinkWrap: true,
              children: [
                Stack(
                  alignment: Alignment.center,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(5),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Stack(
                                alignment: Alignment.center,
                                children: [
                                  // Image.asset(
                                  //   "images/quran_top/4.png",
                                  //   width: 60,
                                  //   height: 60,
                                  // ),
                                  Text("سوره $currentSurahName",
                                      textDirection: TextDirection.rtl,
                                      style: const TextStyle(
                                          color: Colors.black,
                                          fontSize: 12,
                                          fontFamily: "B Nazanin"))
                                ],
                              ),
                              Stack(
                                alignment: Alignment.center,
                                children: [
                                  // Image.asset(
                                  //   "images/quran_top/4.png",
                                  //   width: 60,
                                  //   height: 60,
                                  // ),
                                  Text("جرء $currentJuz",
                                      textDirection: TextDirection.rtl,
                                      style: const TextStyle(
                                          color: Colors.black,
                                          fontSize: 12,
                                          fontFamily: "B Nazanin"))
                                ],
                              ),
                            ],
                          ),
                          // Image(
                          //   image: AssetImage("images/quran_pages/page$pageNumber.png"),
                          //   // image: NetworkImage("https://capsizable-hilltop.000webhostapp.com/images/quran/page$pageNumber.png"),
                          //   fit: BoxFit.fitWidth,
                          // ),
                          Image(
                            image:
                                AssetImage("assets/quran/page$pageNumber.png"),
                            fit: BoxFit.fitWidth,
                          ),
                          Center(
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                // Image.asset(
                                //   "images/quran_top/4.png",
                                //   width: 60,
                                //   height: 60,
                                // ),
                                Text(pageNumber.toString(),
                                    style: const TextStyle(
                                        color: Colors.black,
                                        fontSize: 12,
                                        fontFamily: "B Nazanin"))
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    // SizedBox(
                    //   height: MediaQuery.of(context).size.height -
                    //       (1.6 * appBar.preferredSize.height) -
                    //       MediaQuery.of(context).padding.top,
                    //   child: Column(
                    //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    //     children: [
                    //       Image.asset("images/quran_top/1.png"),
                    //       Image.asset("images/quran_top/2.png"),
                    //     ],
                    //   ),
                    // )
                  ],
                )
              ],
            );
          },
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:MSB_Musteri_Platformu/anaEkran.dart';
import 'package:MSB_Musteri_Platformu/servisler.dart';

bool filtreMi = false;
String? selectedAlan;
String? selectedModul;
String selectedDuz = "Yeniden eskiye";
bool opakMiFiltre = false;
TextEditingController a = TextEditingController();

class Gorusmelerekrani extends StatefulWidget {
  final int id;

  Gorusmelerekrani({required this.id});

  @override
  State<Gorusmelerekrani> createState() => _Gorusmelerekrani(id: id);
}

class _Gorusmelerekrani extends State<Gorusmelerekrani> {
  final int id;

  @override
  void initState() {
    super.initState();
  }

  _Gorusmelerekrani({required this.id});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Color.fromARGB(255, 199, 233, 245),
        appBar: AppBar(
          backgroundColor: Color.fromARGB(255, 199, 233, 245),
          flexibleSpace: Image.asset(
            'assets/logoMSB.png',
            height: 200,
          ),
          leading: IconButton(
            icon: Icon(
              Icons.arrow_back,
              size: 48,
            ),
            onPressed: () {
              Navigator.of(context).pop();
            },
          ),
          toolbarHeight: 120,
          bottom: PreferredSize(
            preferredSize: Size.fromHeight(4.0),
            child: Container(
              color: Colors.blueGrey[200],
              height: 4.0,
            ),
          ),
        ),
        body: NestedScrollView(
            headerSliverBuilder:
                (BuildContext context, bool innerBoxIsScrolled) {
              return [
                SliverPersistentHeader(
                  delegate: _SliverAppBarDelegate(
                    minHeight: 100.0,
                    maxHeight: 100.0,
                    child: Container(
                      color: Color.fromARGB(255, 199, 233, 245),
                      child: Row(
                        children: [
                          Container(
                            width: 959,
                            height: 50,
                            child: TextField(
                              controller: a,
                              decoration: InputDecoration(
                                labelText: "Arama Yapabilirsiniz...",
                                suffixIcon: GestureDetector(
                                  onTap: () {
                                    if (a.text != "") {
                                      setState(() {
                                        aramaMiGorusme = true;
                                      });
                                    } else {
                                      if (aramaMiGorusme != false) {
                                        setState(() {
                                          aramaMiGorusme = false;
                                        });
                                      }
                                    }
                                  },
                                  child: Icon(Icons.search),
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10.0),
                                  borderSide: BorderSide(
                                    color: Colors.grey,
                                    width: 1.0,
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10.0),
                                  borderSide: BorderSide(
                                    color: Colors.blue,
                                    width: 2.0,
                                  ),
                                ),
                                contentPadding: EdgeInsets.symmetric(
                                    horizontal: 16.0, vertical: 12.0),
                              ),
                              onSubmitted: (value) {
                                if (a.text != "") {
                                  setState(() {
                                    aramaMiGorusme = true;
                                  });
                                } else {
                                  if (aramaMiGorusme != false) {
                                    setState(() {
                                      aramaMiGorusme = false;
                                    });
                                  }
                                }
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  pinned: true,
                ),
              ];
            },
            body: SingleChildScrollView(
              child: Column(
                children: [
                  if (filtreMi == false)
                    FutureBuilder(
                      future: getGorusmeSureleriByCariID(id),
                      builder: (BuildContext context,
                          AsyncSnapshot<dynamic> snapshot) {
                        if (snapshot.connectionState ==
                            ConnectionState.waiting) {
                          return Center(child: CircularProgressIndicator());
                        } else {
                          if (snapshot.hasError) {
                            return Center(
                                child: Text('Hata: ${snapshot.error}'));
                          } else if (snapshot.hasData) {
                            List gorusmeList = snapshot.data;

                            return Column(
                              children: gorusmeList
                                  .map((gorusme) => FutureBuilder(
                                        future: getCariByID(gorusme['cariID']),
                                        builder: (context, cariSnapshot) {
                                          if (cariSnapshot.connectionState ==
                                              ConnectionState.waiting) {
                                            return CircularProgressIndicator();
                                          } else if (cariSnapshot.hasError) {
                                            return Text(
                                                'Cari verisi alınamadı: ${cariSnapshot.error}');
                                          } else if (!cariSnapshot.hasData) {
                                            return Text(
                                                'Cari verisi bulunamadı.');
                                          } else {
                                            var cariData = cariSnapshot.data
                                                as Map<String, dynamic>;

                                            return buildGorusmeCard(
                                                gorusme['id'],
                                                gorusme['cariID'],
                                                gorusme['kullaniciID'],
                                                gorusme['gorusmeSuresi'],
                                                cariData['cariAdSoyad'],
                                                cariData['cariTelefon'],
                                                gorusme['gorusmeAlani'],
                                                gorusme['gorusmeModulu'],
                                                gorusme['gorusmeSorusu'],
                                                gorusme['gorusmeCevabi'],
                                                gorusme['gorusmeTarihi'],
                                                gorusme['gorusmeTutari']);
                                          }
                                        },
                                      ))
                                  .toList(),
                            );
                          } else {
                            return Center(child: Text('Veri bulunamadı.'));
                          }
                        }
                      },
                    ),
                  if (filtreMi)
                    FutureBuilder(
                      future: getGorusmeler(
                          id, selectedAlan, selectedModul, selectedDuz),
                      builder: (BuildContext context,
                          AsyncSnapshot<dynamic> snapshot) {
                        if (snapshot.connectionState ==
                            ConnectionState.waiting) {
                          return Center(child: CircularProgressIndicator());
                        } else {
                          if (snapshot.hasError) {
                            return Center(
                                child: Text('Hata: ${snapshot.error}'));
                          } else if (snapshot.hasData) {
                            List gorusmeList = snapshot.data;
                            return Column(
                              children: gorusmeList
                                  .map((gorusme) => FutureBuilder(
                                        future: getCariByID(gorusme['cariID']),
                                        builder: (context, cariSnapshot) {
                                          if (cariSnapshot.connectionState ==
                                              ConnectionState.waiting) {
                                            return CircularProgressIndicator();
                                          } else if (cariSnapshot.hasError) {
                                            return Text(
                                                'Cari verisi alınamadı: ${cariSnapshot.error}');
                                          } else if (!cariSnapshot.hasData) {
                                            return Text(
                                                'Cari verisi bulunamadı.');
                                          } else {
                                            var cariData = cariSnapshot.data
                                                as Map<String, dynamic>;

                                            return buildGorusmeCard(
                                                gorusme['id'],
                                                gorusme['cariID'],
                                                gorusme['kullaniciID'],
                                                gorusme['gorusmeSuresi'],
                                                cariData['cariAdSoyad'],
                                                cariData['cariTelefon'],
                                                gorusme['gorusmeAlani'],
                                                gorusme['gorusmeModulu'],
                                                gorusme['gorusmeSorusu'],
                                                gorusme['gorusmeCevabi'],
                                                gorusme['gorusmeTarihi'],
                                                gorusme['gorusmeTutari']);
                                          }
                                        },
                                      ))
                                  .toList(),
                            );
                          } else {
                            return Center(child: Text('Veri bulunamadı.'));
                          }
                        }
                      },
                    )
                ],
              ),
            )));
  }

  Widget buildGorusmeCard(
    int id,
    int cariId,
    int kullaniciId,
    int gorusmeSuresi,
    String cariAdi,
    String cariTelefon,
    String gorusmeAlani,
    String gorusmeModulu,
    String gorusmeSorusu,
    String gorusmeCevabi,
    String gorusmeTarihi,
    double gorusmeTutari,
  ) {
    return Container(
      child: Card(
        key: ValueKey<int>(id),
        elevation: 3,
        color: Colors.cyan[200],
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Cari Adı',
                        style: TextStyle(
                          fontSize: cariAdi.length > 20 ? 12 : 14,
                          color: Colors.grey[800],
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        cariAdi,
                        style: TextStyle(
                            fontSize: 18,
                            color: Colors.black,
                            fontWeight: FontWeight.w500),
                      ),
                      SizedBox(height: 16),
                      Text(
                        'Telefon Numarası',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[800],
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        cariTelefon,
                        style: TextStyle(
                            fontSize: 18,
                            color: Colors.black,
                            fontWeight: FontWeight.w500),
                      ),
                      SizedBox(height: 16),
                      Text(
                        'Görüştüğü Kişi',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[800],
                        ),
                      ),
                      SizedBox(height: 4),
                      FutureBuilder(
                        future: getKullaniciById(kullaniciId),
                        builder: (BuildContext context,
                            AsyncSnapshot<dynamic> snapshot) {
                          if (snapshot.connectionState ==
                              ConnectionState.waiting) {
                            return Center(child: CircularProgressIndicator());
                          } else {
                            if (snapshot.hasError) {
                              return Center(
                                  child: Text('Hata: ${snapshot.error}'));
                            } else if (snapshot.hasData) {
                              var kullanici = snapshot.data;
                              if (kullanici is Map<String, dynamic>) {
                                return Text(
                                  kullanici['kullaniciAdi'] ??
                                      'Kullanıcı adı bulunamadı',
                                  style: TextStyle(
                                      fontSize: 18,
                                      color: Colors.black,
                                      fontWeight: FontWeight.w500),
                                );
                              } else {
                                return Center(
                                    child: Text('Geçersiz veri formatı'));
                              }
                            } else {
                              return Center(child: Text('Veri bulunamadı'));
                            }
                          }
                        },
                      )
                    ],
                  ),
                  Container(
                    width: 290,
                    padding: EdgeInsets.only(left: 8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Destekte Ne İstendi',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[800],
                          ),
                        ),
                        SizedBox(height: 4),
                        Wrap(
                          children: [
                            Text(
                              gorusmeSorusu,
                              maxLines: 2,
                              style: TextStyle(
                                  fontSize: 18,
                                  color: Colors.black,
                                  fontWeight: FontWeight.w500),
                            ),
                          ],
                        ),
                        SizedBox(height: 16),
                        Text(
                          'Verilen Destek',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[800],
                          ),
                        ),
                        SizedBox(height: 4),
                        Wrap(
                          children: [
                            Text(
                              gorusmeCevabi,
                              maxLines: 2,
                              style: TextStyle(
                                  fontSize: 18,
                                  color: Colors.black,
                                  fontWeight: FontWeight.w500),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: 16,
                        ),
                        Text(
                          'Alan/Modül',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[800],
                          ),
                        ),
                        SizedBox(height: 4),
                        Row(
                          children: [
                            Text(
                              "${gorusmeAlani} - ${gorusmeModulu}",
                              style: TextStyle(
                                  fontSize: 18,
                                  color: Colors.black,
                                  fontWeight: FontWeight.w500),
                            ),
                            SizedBox(
                              width: 14,
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Görüşme Süresi',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[800],
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        zamaniCevirString(gorusmeSuresi),
                        style: TextStyle(
                            fontSize: 18,
                            color: Colors.black,
                            fontWeight: FontWeight.w500),
                      ),
                      SizedBox(height: 16),
                      Text(
                        'Ücretlendirme',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[800],
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        gorusmeTutari.toString() + " TL",
                        style: TextStyle(
                            fontSize: 18,
                            color: Colors.black,
                            fontWeight: FontWeight.w500),
                      ),
                      SizedBox(height: 16),
                      Text(
                        'Görüşme Tarihi',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[800],
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        tarihiCevir(gorusmeTarihi),
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                          color: Colors.black,
                        ),
                      )
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  String tarihiCevir(String tarih) {
    String Gun;
    String Ay;
    String Yil;
    String Saat;
    String Tarih;

    Gun = tarih.substring(8, 10);
    Ay = tarih.substring(5, 7);
    Yil = tarih.substring(0, 4);
    Saat = tarih.substring(11, 16);

    switch (Ay) {
      case '01':
        Ay = 'Ocak';
        break;
      case '02':
        Ay = 'Şubat';
        break;
      case '03':
        Ay = 'Mart';
        break;
      case '04':
        Ay = 'Nisan';
        break;
      case '05':
        Ay = 'Mayıs';
        break;
      case '06':
        Ay = 'Haziran';
        break;
      case '07':
        Ay = 'Temmuz';
        break;
      case '08':
        Ay = 'Ağustos';
        break;
      case '09':
        Ay = 'Eylül';
        break;
      case '10':
        Ay = 'Ekim';
        break;
      case '11':
        Ay = 'Kasım';
        break;
      case '12':
        Ay = 'Aralık';
        break;
      default:
        Ay = '';
        break;
    }

    Tarih = '$Gun $Ay $Yil $Saat';
    return Tarih;
  }
}

class _SliverAppBarDelegate extends SliverPersistentHeaderDelegate {
  _SliverAppBarDelegate({
    required this.minHeight,
    required this.maxHeight,
    required this.child,
  });

  final double minHeight;
  final double maxHeight;
  final Widget child;

  @override
  double get minExtent => minHeight;

  @override
  double get maxExtent => maxHeight;

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    return SizedBox.expand(child: child);
  }

  @override
  bool shouldRebuild(_SliverAppBarDelegate oldDelegate) {
    return maxHeight != oldDelegate.maxHeight ||
        minHeight != oldDelegate.minHeight ||
        child != oldDelegate.child;
  }
}

class SliverContext extends StatefulWidget {
  @override
  _SliverContextState createState() => _SliverContextState();
}

class _SliverContextState extends State<SliverContext> {
  List<String> AlanFiltre = <String>['Opak', 'Mağaza', 'Airpos', 'Donanım'];
  List<String> ModulFiltre = <String>[
    '',
    'Stok',
    'Cari',
    'Fatura',
    'Kasa',
    'Banka',
    'Dekont',
    'Çek-Senet',
    'Personel',
    'Perakende',
    'Muhasebe',
    'Dış Ticaret',
    'E-İşlemler',
    'Sanal Pazar',
    'Üretim',
    'Depo'
  ];
  List<String> duzFiltre = <String>[
    'Yeniden eskiye',
    'Eskiden yeniye',
    'Uzundan kısaya',
    'Kısadan uzuna',
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 500,
      padding: EdgeInsets.all(16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          DropdownButton<String>(
            dropdownColor: Color.fromARGB(255, 199, 233, 245),
            icon: Icon(Icons.arrow_downward),
            iconSize: 20,
            elevation: 16,
            style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
            underline: Container(
              height: 2,
              color: Colors.black,
            ),
            hint: Text('Alan'),
            value: selectedAlan,
            onChanged: (String? newValue) {
              setState(() {
                selectedAlan = newValue;
              });
              if (selectedAlan == 'Opak') {
                setState(() {
                  opakMiFiltre = true;
                });
              } else {
                opakMiFiltre = false;
                selectedModul = null;
              }
            },
            items: AlanFiltre.map<DropdownMenuItem<String>>((String value) {
              return DropdownMenuItem<String>(
                value: value,
                child: Text(value),
              );
            }).toList(),
          ),
          if (opakMiFiltre)
            DropdownButton<String>(
              dropdownColor: Color.fromARGB(255, 199, 233, 245),
              icon: Icon(Icons.arrow_downward),
              iconSize: 20,
              elevation: 16,
              style:
                  TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
              underline: Container(
                height: 2,
                color: Colors.black,
              ),
              hint: Text('Modül'),
              value: selectedModul,
              onChanged: (String? newValue) {
                setState(() {
                  selectedModul = newValue;
                });
              },
              items: ModulFiltre.map<DropdownMenuItem<String>>((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
            ),
          DropdownButton<String>(
            dropdownColor: Color.fromARGB(255, 199, 233, 245),
            icon: Icon(Icons.arrow_downward),
            iconSize: 20,
            elevation: 16,
            style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
            underline: Container(
              height: 2,
              color: Colors.black,
            ),
            hint: Text(selectedDuz),
            value: selectedDuz,
            onChanged: (String? newValue) {
              setState(() {
                selectedDuz = newValue ?? "Yeniden eskiye";
              });
            },
            items: duzFiltre.map<DropdownMenuItem<String>>((String value) {
              return DropdownMenuItem<String>(
                value: value,
                child: Text(value),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}

// ignore_for_file: unused_local_variable, unused_field

import 'dart:async';
import 'package:MSB_Musteri_Platformu/cariEkrani.dart';
import 'package:MSB_Musteri_Platformu/girisEkrani.dart';
import 'package:flutter/material.dart';
import 'package:MSB_Musteri_Platformu/gorusmelerEkrani.dart';
import 'package:MSB_Musteri_Platformu/servisler.dart';

const List<String> Alan = <String>['Opak', 'Mağaza', 'Airpos', 'Donanım'];
const List<String> Modul = <String>[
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

String dropdownValueAlan = Alan.first;
String dropdownValueModul = 'Stok';
int gelenCariID = 0;
bool aramaMiGorusme = false;
bool opakMi = true;

TextEditingController _cariController = new TextEditingController();
TextEditingController _cariSoruController = new TextEditingController();
TextEditingController _destekCevapController = new TextEditingController();
TextEditingController _destekKullanicisiController = TextEditingController();
TextEditingController _filtrelemeController = new TextEditingController();
TextEditingController _gorusmeAramaController = TextEditingController();

class Ekran extends StatefulWidget {
  final int kullaniciID;
  Ekran({required this.kullaniciID});
  @override
  State<Ekran> createState() => _EkranState();
}

class _EkranState extends State<Ekran> with TickerProviderStateMixin {
  Stopwatch _stopwatch = Stopwatch();
  Timer? _timer;
  String _elapsedTime = '00:00:00';
  String _finalTime = '00:00:00';
  bool _isRunning = false;
  String currentTime = DateTime.now().toString().substring(0, 16);
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _updateTime();
    _tabController = TabController(length: 2, vsync: this);
  }

  void _updateTime() {
    setState(() {
      currentTime = DateTime.now().toString().substring(0, 16);
    });

    DateTime now = DateTime.now();
    int secondsUntilNextMinute = 60 - now.second;

    Timer(Duration(seconds: secondsUntilNextMinute), _updateTime);
  }

  void _startTimer() {
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (_stopwatch.isRunning) {
        setState(() {
          _elapsedTime = _stopwatch.elapsed.inHours.toString().padLeft(2, '0') +
              ':' +
              (_stopwatch.elapsed.inMinutes % 60).toString().padLeft(2, '0') +
              ':' +
              (_stopwatch.elapsed.inSeconds % 60).toString().padLeft(2, '0');
          _isRunning = true;
        });
      }
    });
  }

  void _stopTimer() {
    _timer?.cancel();
    _isRunning = false;
  }

  void _resetTimer() {
    _stopwatch.reset();
    setState(() {
      _elapsedTime = '00:00:00';
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    return DefaultTabController(
      initialIndex: 0,
      length: 2,
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        appBar: AppBar(
          leading: IconButton(
            icon: Icon(
              Icons.arrow_back,
              size: 48,
              color: Colors.black,
            ),
            onPressed: () {
              if (_tabController.index > 0) {
                _tabController.animateTo(_tabController.index - 1);
              }
            },
          ),
          actions: [
            IconButton(
              icon: Icon(Icons.arrow_forward, size: 48, color: Colors.black),
              onPressed: () {
                if (_tabController.index < _tabController.length - 1) {
                  _tabController.animateTo(_tabController.index + 1);
                }
              },
            ),
          ],
          backgroundColor: Color.fromARGB(255, 199, 233, 245),
          title: Image.asset(
            'assets/logoMSB.png',
            height: 120,
          ),
          centerTitle: true,
          toolbarHeight: 100,
          bottom: TabBar(
            controller: _tabController,
            labelColor: Colors.blue,
            indicatorColor: Colors.blue,
            tabs: <Widget>[
              Tab(
                icon: Icon(Icons.more_time_rounded),
              ),
              Tab(
                icon: Icon(Icons.save_outlined),
              ),
            ],
          ),
        ),
        body: TabBarView(
          controller: _tabController,
          children: <Widget>[
            Scaffold(
              backgroundColor: Color.fromARGB(255, 199, 233, 245),
              body: Center(
                child: Container(
                  padding: EdgeInsets.all(16.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: <Widget>[
                      Stack(
                        children: <Widget>[
                          Image.asset(
                            'assets/digitalclock.png',
                            width: screenWidth * 0.9,
                            height: screenHeight * 0.2,
                          ),
                          Positioned.fill(
                            child: Center(
                              child: Text(
                                _elapsedTime,
                                style: TextStyle(
                                  fontSize: screenWidth * 0.16,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 10),
                      Container(
                        width: screenWidth - screenWidth * 0.2,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            ElevatedButton(
                              onPressed: () {
                                if (!_isRunning) {
                                  _startTimer();
                                  _stopwatch.start();
                                  setState(() {});
                                } else {
                                  setState(() {});
                                  _finalTime = _elapsedTime;
                                  _stopwatch.stop();
                                  _stopTimer();
                                }
                              },
                              style: ElevatedButton.styleFrom(
                                padding: EdgeInsets.symmetric(
                                    horizontal: 40, vertical: 15),
                                backgroundColor: Colors.green,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                elevation: 3,
                                minimumSize: Size(50, 50),
                              ),
                              child: Text(
                                _isRunning ? 'Durdur' : 'Başlat',
                                style: TextStyle(
                                    fontSize: 18, color: Colors.white),
                              ),
                            ),
                            ElevatedButton(
                                onPressed: () {
                                  if (_isRunning == false) {
                                    _stopwatch.stop();
                                    _resetTimer();
                                  } else {
                                    null;
                                  }
                                },
                                style: ElevatedButton.styleFrom(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 40, vertical: 15),
                                  backgroundColor: !_isRunning
                                      ? Colors.black87
                                      : Colors.black45,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  elevation: 3,
                                  minimumSize: Size(50, 50),
                                ),
                                child: Text(
                                  "Sıfırla",
                                  style: TextStyle(
                                      fontSize: 18, color: Colors.white),
                                )),
                            Container(
                              height: 30,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [tarihFormatiCevir(currentTime)],
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 10),
                      Row(
                        children: [
                          Container(
                            width: screenWidth * 0.9,
                            height: 60,
                            child: GestureDetector(
                              onTap: () async {
                                final result = await Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => cariEkrani()),
                                );

                                if (result != null) {
                                  var cari = await getCariByID(result);
                                  setState(() {
                                    _cariController.text =
                                        '${cari['cariAdSoyad']} || ${cari['cariUnvan']}';
                                  });
                                }
                              },
                              child: AbsorbPointer(
                                  child: TextField(
                                controller: _cariController,
                                decoration: InputDecoration(
                                  labelText: "Cari Seçim",
                                  prefixIcon: Icon(Icons.search),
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
                              )),
                            ),
                          ),
                          Container(
                            padding: EdgeInsets.only(bottom: 15),
                            child: GestureDetector(
                              onTap: () {
                                _cariController.clear();
                              },
                              child: Container(
                                child: Icon(
                                  Icons.restore_from_trash,
                                  size: 36,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 8,
                      ),
                      buildTextfield("Destekte Ne İstendi", screenWidth,
                          _cariSoruController),
                      buildTextfield("Verilen Destek Açıklama", screenWidth,
                          _destekCevapController),
                      SizedBox(height: 10),
                      Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: screenWidth * 0.05),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(
                                  "Alan:",
                                  style: TextStyle(
                                    fontSize: 24,
                                    color: Colors.black54,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(
                                  width: 15,
                                ),
                                DropdownButton<String>(
                                  value: dropdownValueAlan,
                                  dropdownColor:
                                      Color.fromARGB(255, 199, 233, 245),
                                  icon: Icon(Icons.arrow_downward),
                                  iconSize: 24,
                                  elevation: 16,
                                  style: TextStyle(
                                    fontSize: 24,
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  underline: Container(
                                    height: 2,
                                    color: Colors.black,
                                  ),
                                  onChanged: (String? value) {
                                    setState(() {
                                      dropdownValueAlan = value!;
                                      opakMi = value == 'Opak';
                                      if (!opakMi) {
                                        selectedModul = '';
                                      }
                                    });
                                  },
                                  items: Alan.map<DropdownMenuItem<String>>(
                                      (String value) {
                                    return DropdownMenuItem<String>(
                                      value: value,
                                      child: Text(value),
                                    );
                                  }).toList(),
                                ),
                                if (opakMi) ...[
                                  SizedBox(
                                    width: 140,
                                  ),
                                  Row(
                                    children: [
                                      Text(
                                        "Modül:",
                                        style: TextStyle(
                                          fontSize: 24,
                                          color: Colors.black54,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      SizedBox(
                                        width: 15,
                                      ),
                                      DropdownButton<String>(
                                        dropdownColor:
                                            Color.fromARGB(255, 199, 233, 245),
                                        value: dropdownValueModul,
                                        icon: const Icon(Icons.arrow_downward),
                                        elevation: 16,
                                        iconSize: 24,
                                        style: const TextStyle(
                                          fontSize: 24,
                                          color: Colors.black,
                                          fontWeight: FontWeight.bold,
                                        ),
                                        underline: Container(
                                          height: 2,
                                          color: Colors.black,
                                        ),
                                        onChanged: (String? value) {
                                          setState(() {
                                            dropdownValueModul = value!;
                                          });
                                        },
                                        items:
                                            Modul.map<DropdownMenuItem<String>>(
                                                (String value) {
                                          return DropdownMenuItem<String>(
                                            value: value,
                                            child: Text(value),
                                          );
                                        }).toList(),
                                      ),
                                    ],
                                  ),
                                ],
                              ],
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 30),
                      Container(
                          width: screenWidth - screenWidth * 0.8,
                          height: 45,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              ElevatedButton(
                                onPressed: () {
                                  if (_cariController.text.isEmpty ||
                                      _cariSoruController.text.isEmpty ||
                                      _destekCevapController.text.isEmpty ||
                                      _elapsedTime == "00:00:00") {
                                    showAutoDismissDialog(
                                        context,
                                        Icons.cancel,
                                        "İşlem başarısız, Boş alanları doldurunuz.",
                                        Colors.red);
                                  } else {
                                    postGorusme(
                                        gelenCariID,
                                        kullaniciID ?? 0,
                                        _elapsedTime,
                                        _cariSoruController.text,
                                        _destekCevapController.text,
                                        dropdownValueAlan,
                                        dropdownValueAlan == 'Opak'
                                            ? dropdownValueModul
                                            : "",
                                        gorusmeTutari(_elapsedTime));
                                    setState(() {
                                      _isRunning = false;
                                    });
                                    _stopwatch.stop();
                                    _resetTimer();
                                    _cariController.clear();
                                    _cariSoruController.clear();
                                    _destekCevapController.clear();
                                    dropdownValueAlan = Alan.first;
                                    dropdownValueModul = Modul.first;
                                    opakMi = true;
                                  }
                                },
                                child: Text(
                                  "Kaydet",
                                  style: TextStyle(
                                      color: Colors.white, fontSize: 17),
                                ),
                                style: ElevatedButton.styleFrom(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 40, vertical: 15),
                                  backgroundColor: Colors.green,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  elevation: 3,
                                  minimumSize: Size(50, 50),
                                ),
                              )
                            ],
                          )),
                    ],
                  ),
                ),
              ),
              bottomNavigationBar: BottomAppBar(
                color: Color.fromARGB(255, 199, 233, 245),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    SizedBox(
                      width: screenWidth - screenWidth * 85 / 100,
                    ),
                  ],
                ),
              ),
            ),
            tabbarGorusmeEkrani(),
          ],
        ),
      ),
    );
  }

  Widget buildTextfield(
      String text, double screenWidth, TextEditingController controller) {
    return Container(
      width: screenWidth * 0.99,
      height: 90,
      child: TextField(
        maxLines: 2,
        controller: controller,
        decoration: InputDecoration(
          labelText: text,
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
          contentPadding:
              EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
        ),
      ),
    );
  }

  Widget tarihFormatiCevir(String dateFormat) {
    String ay;
    switch (dateFormat.substring(5, 7)) {
      case '01':
        ay = 'Ocak';
        break;
      case '02':
        ay = 'Şubat';
        break;
      case '03':
        ay = 'Mart';
        break;
      case '04':
        ay = 'Nisan';
        break;
      case '05':
        ay = 'Mayıs';
        break;
      case '06':
        ay = 'Haziran';
        break;
      case '07':
        ay = 'Temmuz';
        break;
      case '08':
        ay = 'Ağustos';
        break;
      case '09':
        ay = 'Eylül';
        break;
      case '10':
        ay = 'Ekim';
        break;
      case '11':
        ay = 'Kasım';
        break;
      case '12':
        ay = 'Aralık';
        break;
      default:
        ay = '';
    }

    return Text(
      '${dateFormat.substring(8, 10)} $ay ${dateFormat.substring(0, 4)} ${dateFormat.substring(11, 16)}',
      style: TextStyle(fontSize: 16),
    );
  }
}

class tabbarGorusmeEkrani extends StatefulWidget {
  @override
  State<tabbarGorusmeEkrani> createState() => _tabbarGorusmeEkrani();
}

class _tabbarGorusmeEkrani extends State<tabbarGorusmeEkrani> {
  @override
  void initState() {
    super.initState();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Color.fromARGB(255, 199, 233, 245),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              SizedBox(
                height: 10,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Container(
                    width: screenWidth * 0.99,
                    height: 50,
                    child: TextField(
                      controller: _gorusmeAramaController,
                      decoration: InputDecoration(
                        labelText: "Arama Yapabilirsiniz...",
                        suffixIcon: GestureDetector(
                          onTap: () {
                            if (_gorusmeAramaController.text != "") {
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
                        if (_gorusmeAramaController.text != "") {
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
              Divider(
                color: Colors.grey,
                thickness: 1,
              ),
              if (!aramaMiGorusme)
                FutureBuilder(
                  future: getGorusmeSureleri(),
                  builder:
                      (BuildContext context, AsyncSnapshot<dynamic> snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return Center(child: CircularProgressIndicator());
                    } else {
                      if (snapshot.hasError) {
                        return Center(child: Text('Hata: ${snapshot.error}'));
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
                                        return Text('Cari verisi bulunamadı.');
                                      } else {
                                        var cariData = cariSnapshot.data
                                            as Map<String, dynamic>;

                                        return buildGorusmeCard(
                                            gorusme['cariID'],
                                            gorusme['cariID'],
                                            gorusme['toplamGorusmeSuresi'],
                                            cariData['cariAdSoyad'],
                                            cariData['cariTelefon'],
                                            gorusme['toplamGorusmeTutari']);
                                      }
                                    },
                                  ))
                              .toList(),
                        );
                      } else {
                        return Center(child: Text('Henüz Görüşme Yapılmamış.'));
                      }
                    }
                  },
                ),
              if (aramaMiGorusme)
                FutureBuilder(
                  future:
                      getCariBySearchForGorusme(_gorusmeAramaController.text),
                  builder:
                      (BuildContext context, AsyncSnapshot<dynamic> snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return Center(child: CircularProgressIndicator());
                    } else {
                      if (snapshot.hasError) {
                        return Center(child: Text('Hata: ${snapshot.error}'));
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
                                        return Text('Cari verisi bulunamadı.');
                                      } else {
                                        var cariData = cariSnapshot.data
                                            as Map<String, dynamic>;

                                        return buildGorusmeCard(
                                            gorusme['cariID'],
                                            gorusme['cariID'],
                                            gorusme['toplamGorusmeSuresi'],
                                            cariData['cariAdSoyad'],
                                            cariData['cariTelefon'],
                                            gorusme['toplamGorusmeTutari']);
                                      }
                                    },
                                  ))
                              .toList(),
                        );
                      } else {
                        return Center(child: Text('Henüz Görüşme Yapılmamış.'));
                      }
                    }
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildGorusmeCard(int id, int cariId, int gorusmeSuresi, String cariAdi,
      String cariTelefon, double gorusmeTutari) {
    return GestureDetector(
      onDoubleTap: () {
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => Gorusmelerekrani(
                      id: id,
                    )));
      },
      child: Card(
        key: ValueKey<int>(id),
        elevation: 3,
        color: Colors.cyan[200],
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.0),
        ),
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
                          fontSize: 14,
                          color: Colors.grey[800],
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        cariAdi,
                        style: TextStyle(
                          fontSize: 19,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        'Toplam Görüşme Süresi',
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
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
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
                        ),
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        'Ücretlendirme',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[800],
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(gorusmeTutari.toString() + " TL"),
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
}

void setCariController(var id) async {
  gelenCariID = id;
  var cari = await getCariByID(id);
  if (cari != null) {
    _cariController.text = "${cari['cariAdSoyad']} || ${cari['cariUnvan']}";
  }
}

int zamaniCevirInt(String elapsedTime) {
  List<String> parts = elapsedTime.split(':');

  int hours = int.parse(parts[0]);
  int minutes = int.parse(parts[1]);
  int seconds = int.parse(parts[2]);

  Duration duration = Duration(
    hours: hours,
    minutes: minutes,
    seconds: seconds,
  );
  return duration.inSeconds;
}

String zamaniCevirString(int totalSeconds) {
  int hours = totalSeconds ~/ 3600;
  int minutes = (totalSeconds % 3600) ~/ 60;
  int seconds = totalSeconds % 60;

  String hoursStr = hours.toString();
  String minutesStr = minutes.toString();
  String secondsStr = seconds.toString();

  String formattedTime = '';
  if (hours > 0) {
    formattedTime += '$hours saat ';
  }
  if (minutes > 0) {
    formattedTime += '$minutes dk ';
  }
  if (seconds > 0 || formattedTime.isEmpty) {
    formattedTime += '$seconds sn';
  }

  return formattedTime.trim();
}

double gorusmeTutari(String sure) {
  int sureInt = zamaniCevirInt(sure);
  double sureDouble = sureInt.toDouble();
  sureDouble = sureDouble * 0.41666666666;
  return sureDouble;
}

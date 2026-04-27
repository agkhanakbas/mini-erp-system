import 'dart:async';
import 'package:flutter/material.dart';
import 'package:MSB_Musteri_Platformu/anaEkran.dart';
import 'package:MSB_Musteri_Platformu/servisler.dart';
import 'package:url_launcher/url_launcher.dart';

int? kullaniciID;
List<String> Kullanicilar = <String>[''];

class GirisEkrani extends StatefulWidget {
  @override
  _GirisEkraniState createState() => _GirisEkraniState();
}

class _GirisEkraniState extends State<GirisEkrani> {
  bool sifreFormat = true;
  IconData ikon = Icons.visibility_outlined;
  bool beniHatirla = false;
  String dropDownValueKullanicilar = '';
  TextEditingController sifreController = TextEditingController();
  late Future<List<String>> kullaniciListesiFuture;

  @override
  void initState() {
    super.initState();
    kullaniciListesiFuture = loadKullanici();
  }

  Future<List<String>> loadKullanici() async {
    var liste = await getKullaniciSimple();
    Kullanicilar.clear();
    for (int i = 0; i < liste.length; i++) {
      Kullanicilar.add(liste[i]['kullaniciNicki']);
    }
    dropDownValueKullanicilar = Kullanicilar.isEmpty ? '' : Kullanicilar[0];
    return Kullanicilar;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: FutureBuilder<List<String>>(
          future: kullaniciListesiFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Container(
                color: Colors.black,
              );
            } else if (snapshot.hasError) {
              return Center(child: Text('Veri yüklenirken bir hata oluştu.'));
            } else {
              return Column(
                children: [
                  SizedBox(
                    height: 100,
                  ),
                  Image.asset(
                    'assets/MSB_TRANS.png',
                  ),
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: Color.fromARGB(255, 100, 100, 100),
                        width: 2.0,
                      ),
                    ),
                    height: 350,
                    width: 400,
                    padding: EdgeInsets.all(16),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 450,
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey),
                            borderRadius: BorderRadius.circular(10.0),
                          ),
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton<String>(
                              dropdownColor: Color.fromARGB(255, 199, 233, 245),
                              value: dropDownValueKullanicilar,
                              icon: Icon(Icons.arrow_drop_down,
                                  color: Colors.black),
                              elevation: 16,
                              iconSize: 24,
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.black,
                                fontWeight: FontWeight.w500,
                              ),
                              onChanged: (String? value) {
                                setState(() {
                                  dropDownValueKullanicilar = value!;
                                });
                              },
                              items: snapshot.data!
                                  .map<DropdownMenuItem<String>>(
                                      (String value) {
                                return DropdownMenuItem<String>(
                                  value: value,
                                  child: Padding(
                                    padding: const EdgeInsets.only(left: 8.0),
                                    child: Row(
                                      children: <Widget>[
                                        Icon(Icons.account_circle,
                                            color: Colors.blue),
                                        SizedBox(width: 10),
                                        Text(value),
                                      ],
                                    ),
                                  ),
                                );
                              }).toList(),
                            ),
                          ),
                        ),
                        SizedBox(height: 16),
                        Container(
                          height: 60,
                          child: TextField(
                            controller: sifreController,
                            obscureText: sifreFormat,
                            decoration: InputDecoration(
                              labelText: "Şifre",
                              prefixIcon: Icon(Icons.lock, color: Colors.blue),
                              suffixIcon: GestureDetector(
                                onTap: () {
                                  setState(() {
                                    sifreFormat = !sifreFormat;
                                    ikon = sifreFormat
                                        ? Icons.visibility_outlined
                                        : Icons.visibility_off_outlined;
                                  });
                                },
                                child: Icon(ikon),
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
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Container(
                                  padding: EdgeInsets.only(bottom: 4),
                                  child: Text(""),
                                ),
                              ],
                            ),
                            ElevatedButton(
                              onPressed: () async {
                                if (dropDownValueKullanicilar.isNotEmpty &&
                                    sifreController.text.isNotEmpty) {
                                  var response = await getKullanici(
                                      dropDownValueKullanicilar);
                                  if (response == null) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                            'Böyle Bir Kullanıcı Bulunamadı'),
                                        duration: Duration(seconds: 2),
                                      ),
                                    );
                                  } else if (response.statusCode == 200) {
                                    var kullanicilar = response.data;
                                    kullaniciID = kullanicilar['id'];
                                    if (kullanicilar != null &&
                                        kullanicilar.isNotEmpty) {
                                      if (kullanicilar['kullaniciSifre'] ==
                                          sifreController.text) {
                                        if (beniHatirla) {
                                        } else {
                                          sifreController.clear();
                                        }
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                              builder: (context) => Ekran(
                                                    kullaniciID:
                                                        kullaniciID ?? 0,
                                                  )),
                                        );
                                      } else {
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          SnackBar(
                                            content: Text('Şifre Hatalı!'),
                                            duration: Duration(seconds: 2),
                                          ),
                                        );
                                      }
                                    }
                                  } else {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text('Bağlantı Sağlanamadı!'),
                                        duration: Duration(seconds: 2),
                                      ),
                                    );
                                  }
                                } else {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                          'Kullanıcı Adı veya Şifre Boş Olamaz!'),
                                      duration: Duration(seconds: 2),
                                    ),
                                  );
                                }
                              },
                              child: Padding(
                                padding: EdgeInsets.symmetric(
                                    horizontal: 20, vertical: 10),
                                child: Text(
                                  "Giriş Yap",
                                  style: TextStyle(color: Colors.white),
                                ),
                              ),
                              style: ButtonStyle(
                                backgroundColor:
                                    MaterialStateProperty.all<Color>(
                                        Colors.green),
                                shape: MaterialStateProperty.all<
                                    RoundedRectangleBorder>(
                                  RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(35),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 16,
                  ),
                  Container(
                    padding: EdgeInsets.only(right: 150, left: 150),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        buildIcons(
                            "İletişim",
                            Icons.phone_enabled_rounded,
                            Colors.green,
                            "https://www.msbyazilim.com.tr/Iletisim",
                            15),
                        buildIcons(
                            "Hakkımızda",
                            Icons.supervised_user_circle_outlined,
                            Colors.blue,
                            "https://www.msbyazilim.com.tr/Kurumsal",
                            15),
                        buildIcons(
                            "Hizmetlerimiz",
                            Icons.help_rounded,
                            Colors.blueGrey,
                            "https://www.msbyazilim.com.tr/Hizmetler",
                            15)
                      ],
                    ),
                  )
                ],
              );
            }
          },
        ),
      ),
      backgroundColor: Color.fromARGB(255, 199, 233, 245),
    );
  }
}

Widget buildIcons(
    String text, IconData icon, Color color, String adres, double boyut) {
  return GestureDetector(
    onTap: () async {
      final url = adres;
      if (await canLaunch(url)) {
        await launch(url);
      } else {
        throw 'İnternet sitesi açılamadı: $url';
      }
    },
    child: Container(
      height: 100,
      width: 100,
      decoration: BoxDecoration(
        color: Color.fromARGB(255, 199, 216, 223),
        border: Border.all(
          color: Colors.grey,
          width: 1.0,
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Icon(
            icon,
            size: 64,
            color: color,
          ),
          Text(
            text,
            style: TextStyle(color: Colors.black87, fontSize: boyut),
          ),
        ],
      ),
    ),
  );
}

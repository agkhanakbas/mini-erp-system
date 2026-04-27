import 'package:flutter/material.dart';
import 'package:MSB_Musteri_Platformu/anaEkran.dart';
import 'package:MSB_Musteri_Platformu/servisler.dart';

bool guncelleMi = false;
int cariId = 0;
final TextEditingController adSoyadController = TextEditingController();
final TextEditingController unvanController = TextEditingController();
final TextEditingController cariLisansNoController = TextEditingController();
final TextEditingController telefonController = TextEditingController();
final TextEditingController adresController = TextEditingController();
final TextEditingController tcvnController = TextEditingController();
final TextEditingController aciklamaController = TextEditingController();

final TextEditingController cariEpostaController = TextEditingController();

class cariKayitEkrani extends StatefulWidget {
  @override
  State<cariKayitEkrani> createState() => _cariKayitEkrani();
}

class _cariKayitEkrani extends State<cariKayitEkrani> {
  @override
  void initState() {
    if (guncelleMi == true) {
      setState(() {});
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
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
            Navigator.pop(context, true);
            adSoyadController.clear();
            telefonController.clear();
            unvanController.clear();
            adresController.clear();
            cariLisansNoController.clear();
            aciklamaController.clear();
            tcvnController.clear();
            cariEpostaController.clear();
            guncelleMi = false;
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
      body: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              buildTextField(screenWidth, adSoyadController, "Cari Ad Soyad",
                  Icon(Icons.person)),
              buildTextField(screenWidth, cariLisansNoController, "Cari Lisans",
                  Icon(Icons.business)),
              buildTextField(screenWidth, tcvnController, "Cari TCVN",
                  Icon(Icons.numbers)),
              buildTextField(screenWidth, unvanController, "Cari Ünvan",
                  Icon(Icons.military_tech_sharp)),
              buildTextField(screenWidth, telefonController,
                  "Cari Telefon Numarası", Icon(Icons.phone)),
              buildTextField(screenWidth, adresController, "Cari Adresi",
                  Icon(Icons.location_on)),
              buildTextField(screenWidth, aciklamaController, "Cari Açıklama",
                  Icon(Icons.notes)),
              buildTextField(screenWidth, cariEpostaController, "Cari E-Posta",
                  Icon(Icons.mail)),
              SizedBox(height: 24.0),
              Row(
                children: [
                  Container(
                    width: 200,
                    child: ElevatedButton(
                      onPressed: () {
                        if (guncelleMi) {
                          if (adSoyadController.text.isEmpty ||
                              unvanController.text.isEmpty ||
                              telefonController.text.isEmpty ||
                              adresController.text.isEmpty ||
                              cariLisansNoController.text.isEmpty ||
                              tcvnController.text.isEmpty) {
                            showAutoDismissDialog(
                                context,
                                Icons.cancel,
                                "İşlem başarısız, Boş alanları doldurunuz.",
                                Colors.red);
                          } else {
                            tblCari cari = new tblCari(
                                id: cariId,
                                cariAd: adSoyadController.text,
                                cariLisansNo: cariLisansNoController.text,
                                cariTCVN: tcvnController.text,
                                cariAciklama: aciklamaController.text,
                                cariUnvan: unvanController.text,
                                cariTelefon: telefonController.text,
                                cariAdres: adresController.text,
                                cariEposta: cariEpostaController.text);
                            updateCari(cariId, cari);
                            adSoyadController.clear();
                            unvanController.clear();
                            telefonController.clear();
                            adresController.clear();
                            cariLisansNoController.clear();
                            tcvnController.clear();
                            aciklamaController.clear();
                            cariEpostaController.clear();
                            showAutoDismissDialog(context, Icons.verified,
                                "İşlem Başarılı", Colors.green);
                          }
                        } else {
                          if (adSoyadController.text.isEmpty ||
                              unvanController.text.isEmpty ||
                              telefonController.text.isEmpty ||
                              adresController.text.isEmpty ||
                              cariLisansNoController.text.isEmpty ||
                              tcvnController.text.isEmpty) {
                            showAutoDismissDialog(
                                context,
                                Icons.cancel,
                                "İşlem başarısız, Boş alanları doldurunuz.",
                                Colors.red);
                          } else {
                            postCari(
                                adSoyadController.text,
                                unvanController.text,
                                telefonController.text,
                                adresController.text,
                                cariLisansNoController.text,
                                tcvnController.text,
                                aciklamaController.text,
                                cariEpostaController.text);

                            showAutoDismissDialog(context, Icons.verified,
                                "İşlem Başarılı", Colors.green);
                            adSoyadController.clear();
                            unvanController.clear();
                            telefonController.clear();
                            adresController.clear();
                            cariLisansNoController.clear();
                            tcvnController.clear();
                            aciklamaController.clear();
                          }
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.teal[200],
                        foregroundColor: Colors.grey,
                        padding:
                            EdgeInsets.symmetric(horizontal: 12, vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        shadowColor: Colors.blueAccent,
                        elevation: 10,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.add),
                          SizedBox(width: 8),
                          Text(
                            guncelleMi ? 'Cariyi Güncelle' : 'Cari Kaydet',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(
                    width: 10,
                  ),
                  ElevatedButton(
                    onPressed: () async {
                      if (guncelleMi) {
                        if (adSoyadController.text.isEmpty ||
                            unvanController.text.isEmpty ||
                            telefonController.text.isEmpty ||
                            adresController.text.isEmpty ||
                            cariLisansNoController.text.isEmpty ||
                            tcvnController.text.isEmpty) {
                          showAutoDismissDialog(
                              context,
                              Icons.cancel,
                              "İşlem başarısız, Boş alanları doldurunuz.",
                              Colors.red);
                        } else {
                          tblCari cari = new tblCari(
                              id: cariId,
                              cariAd: adSoyadController.text,
                              cariLisansNo: cariLisansNoController.text,
                              cariTCVN: tcvnController.text,
                              cariAciklama: aciklamaController.text,
                              cariUnvan: unvanController.text,
                              cariTelefon: telefonController.text,
                              cariAdres: adresController.text,
                              cariEposta: cariEpostaController.text);
                          updateCari(cariId, cari);
                          adSoyadController.clear();
                          unvanController.clear();
                          telefonController.clear();
                          adresController.clear();
                          setCariController(cariId);
                          Navigator.of(context)
                              .popUntil((route) => route.isFirst);
                        }
                      } else {
                        if (adSoyadController.text.isEmpty ||
                            unvanController.text.isEmpty ||
                            telefonController.text.isEmpty ||
                            adresController.text.isEmpty) {
                          showAutoDismissDialog(
                              context,
                              Icons.cancel,
                              "İşlem başarısız, Boş alanları doldurunuz.",
                              Colors.red);
                        } else {
                          var deger = await postCari(
                              adSoyadController.text,
                              unvanController.text,
                              telefonController.text,
                              adresController.text,
                              cariLisansNoController.text,
                              tcvnController.text,
                              aciklamaController.text,
                              cariEpostaController.text);
                          adSoyadController.clear();
                          unvanController.clear();
                          telefonController.clear();
                          adresController.clear();
                          setState(() {});
                          setCariController(deger['id']);
                          int count = 0;
                          Navigator.of(context).popUntil((route) {
                            return count++ == 2;
                          });
                        }
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.lightGreenAccent[100],
                      foregroundColor: Colors.grey,
                      padding:
                          EdgeInsets.symmetric(horizontal: 12, vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      shadowColor: Colors.blueAccent,
                      elevation: 10,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.save_as_sharp),
                        SizedBox(width: 8),
                        Text(
                          guncelleMi
                              ? 'Cariyi Güncelle ve Seç'
                              : 'Cari Kaydet ve Seç',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              )
            ],
          ),
        ],
      ),
    );
  }

  Widget buildTextField(double screenWidth, TextEditingController controller,
      String labeltext, Icon icon) {
    return Column(
      children: [
        Container(
          width: screenWidth * 0.8,
          height: 50,
          child: TextField(
            controller: controller,
            decoration: InputDecoration(
              labelText: labeltext,
              prefixIcon: icon,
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
                  EdgeInsets.symmetric(horizontal: 1.0, vertical: 1.0),
            ),
          ),
        ),
        SizedBox(
          height: 10,
        )
      ],
    );
  }
}

setGuncellemi(
    bool deger,
    int id,
    String cariAd,
    String cariUnvan,
    String telefon,
    String adres,
    String cariLisansNo,
    String cariAciklama,
    String cariTCVN,
    String cariEposta) {
  guncelleMi = deger;
  cariId = id;
  adSoyadController.text = cariAd;
  unvanController.text = cariUnvan;
  telefonController.text = telefon;
  adresController.text = adres;
  cariLisansNoController.text = cariLisansNo;
  aciklamaController.text = cariAciklama;
  tcvnController.text = cariTCVN;
  cariEpostaController.text = cariEposta;
}

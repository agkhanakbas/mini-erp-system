import 'package:flutter/material.dart';
import 'package:MSB_Musteri_Platformu/anaEkran.dart';
import 'package:MSB_Musteri_Platformu/cariKayitEkrani.dart';
import 'package:MSB_Musteri_Platformu/servisler.dart';

TextEditingController _cariAramaController = TextEditingController();
bool aramaMi = false;

class cariEkrani extends StatefulWidget {
  @override
  _cariEkraniState createState() => _cariEkraniState();
}

class _cariEkraniState extends State<cariEkrani> {
  void reset() {
    setState(() {});
  }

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
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 5),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: TextField(
                controller: _cariAramaController,
                decoration: InputDecoration(
                  labelText: "Arama yapabilirsiniz...",
                  suffixIcon: GestureDetector(
                    onTap: () {
                      if (_cariAramaController.text != "") {
                        setState(() {
                          aramaMi = true;
                        });
                      } else {
                        if (aramaMi != false) {
                          setState(() {
                            aramaMi = false;
                          });
                        }
                      }
                    },
                    child: Icon(Icons.search),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.0),
                    borderSide: BorderSide(color: Colors.grey, width: 1.0),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.0),
                    borderSide: BorderSide(color: Colors.blue, width: 2.0),
                  ),
                  contentPadding:
                      EdgeInsets.symmetric(horizontal: 10.0, vertical: 8.0),
                ),
                onSubmitted: (value) {
                  if (_cariAramaController.text != "") {
                    setState(() {
                      aramaMi = true;
                    });
                  } else {
                    if (aramaMi != false) {
                      setState(() {
                        aramaMi = false;
                      });
                    }
                  }
                },
              ),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () async {
                final result = await Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => cariKayitEkrani()),
                );
                if (result != null && result) {
                  setState(() {});
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal[200],
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.add),
                  SizedBox(width: 8),
                  Text(
                    'Cari Ekle',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 10),
            if (aramaMi == false)
              FutureBuilder(
                future: getCari(),
                builder:
                    (BuildContext context, AsyncSnapshot<dynamic> snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Center(child: CircularProgressIndicator());
                  } else {
                    if (snapshot.hasError) {
                      return Center(child: Text('Hata: ${snapshot.error}'));
                    } else if (snapshot.hasData) {
                      List cariList = snapshot.data;
                      return Column(
                        children: cariList
                            .map((cari) => buildCariCard(
                                cari['id'],
                                cari['cariAdSoyad'],
                                cari['cariUnvan'],
                                cari['cariTelefon'],
                                cari['cariAdres'],
                                cari['cariLisansNo'],
                                cari['cariAciklama'],
                                cari['cariTCVN'],
                                cari['cariEposta']))
                            .toList(),
                      );
                    } else {
                      return Center(child: Text('Veri bulunamadı.'));
                    }
                  }
                },
              ),
            if (aramaMi == true)
              FutureBuilder(
                future: _cariAramaController.text.isEmpty
                    ? getCari()
                    : getCariBySearch(_cariAramaController.text),
                builder:
                    (BuildContext context, AsyncSnapshot<dynamic> snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Center(child: CircularProgressIndicator());
                  } else {
                    if (snapshot.hasError) {
                      return Center(child: Text('Hata: ${snapshot.error}'));
                    } else if (snapshot.hasData) {
                      List cariList = snapshot.data;
                      return Column(
                        children: cariList
                            .map((cari) => buildCariCard(
                                cari['id'],
                                cari['cariAdSoyad'],
                                cari['cariUnvan'],
                                cari['cariTelefon'],
                                cari['cariAdres'],
                                cari['cariLisansNo'],
                                cari['cariAciklama'],
                                cari['cariTCVN'],
                                cari['cariEposta']))
                            .toList(),
                      );
                    } else {
                      return Center(child: Text('Veri bulunamadı.'));
                    }
                  }
                },
              ),
          ],
        ),
      ),
    );
  }

  Widget buildCariCard(
      int id,
      String cariIsim,
      String cariUnvan,
      String cariTelNumarasi,
      String cariAdres,
      String cariLisansNo,
      String cariAciklama,
      String cariTCVN,
      String cariEposta) {
    String shortenedAdres =
        cariAdres.length > 50 ? cariAdres.substring(0, 50) + '...' : cariAdres;
    return GestureDetector(
      onDoubleTap: () {
        showDialog(
          context: context,
          builder: (BuildContext context) {
            return AlertDialog(
              backgroundColor: Colors.teal[200],
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              title: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Cari Detayları",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  IconButton(
                    icon: Icon(Icons.close),
                    color: Colors.red,
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                  ),
                ],
              ),
              content: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildDetailRow("Adı Soyadı:", cariIsim),
                    _buildDetailRow("Cari Ünvanı:", cariUnvan),
                    _buildDetailRow("Telefon Numarası:", cariTelNumarasi),
                    _buildDetailRow("Cari Türü:", cariLisansNo),
                    _buildDetailRow("TC-VN:", cariTCVN),
                    _buildDetailRow("Adres:", cariAdres),
                    _buildDetailRow("Not:", cariAciklama),
                    _buildDetailRow("E-Posta:", cariEposta),
                  ],
                ),
              ),
            );
          },
        );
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
          child: Row(
            children: [
              Expanded(
                flex: 8,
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
                              cariIsim,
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
                              'Cari Unvanı',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey[800],
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              cariUnvan,
                              style: TextStyle(
                                fontSize: 18,
                                color: Colors.black,
                              ),
                            ),
                          ],
                        )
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
                              cariTelNumarasi,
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
                              'Cari Adresi',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey[800],
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              shortenedAdres,
                              style: TextStyle(
                                fontSize: 18,
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(
                width: 8,
              ),
              Column(
                children: [
                  GestureDetector(
                    onTap: () async {
                      showDialog(
                        context: context,
                        builder: (BuildContext context) {
                          return AlertDialog(
                            backgroundColor: Colors.teal[200],
                            title: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  "?",
                                  style: TextStyle(
                                      fontSize: 72, color: Colors.red),
                                ),
                              ],
                            ),
                            content: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  'Cariyi silmek istediğinize emin misiniz?',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 18),
                                ),
                                SizedBox(height: 8),
                                Text(
                                  'Bu işlemle birlikte ilgili cariye ait görüşme verileri de silinecek',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 18),
                                ),
                                SizedBox(height: 8),
                                Text(
                                  've bu işlem geri alınamaz.',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 18),
                                ),
                              ],
                            ),
                            actions: <Widget>[
                              TextButton(
                                child: Text('Hayır'),
                                onPressed: () {
                                  Navigator.of(context).pop();
                                },
                              ),
                              TextButton(
                                child: Text('Evet'),
                                onPressed: () async {
                                  Navigator.of(context).pop();
                                  var result = await deleteCari(id);
                                  if (result == 204) {
                                    setState(() {});
                                  } else {
                                    showAutoDismissDialog(context, Icons.cancel,
                                        "Silinemedi", Colors.orangeAccent);
                                  }
                                },
                              ),
                            ],
                          );
                        },
                      );
                    },
                    child: Icon(
                      Icons.delete,
                      color: Colors.red,
                      size: 32,
                    ),
                  ),
                  SizedBox(height: 20),
                  GestureDetector(
                    onTap: () async {
                      setGuncellemi(
                          true,
                          id,
                          cariIsim,
                          cariUnvan,
                          cariTelNumarasi,
                          cariAdres,
                          cariLisansNo,
                          cariAciklama,
                          cariTCVN,
                          cariEposta);
                      final result = await Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => cariKayitEkrani()));
                      if (result != null && result) {
                        setState(() {});
                      }
                    },
                    child: Icon(
                      Icons.refresh,
                      color: Colors.blue,
                      size: 32,
                    ),
                  ),
                  SizedBox(height: 20),
                  GestureDetector(
                    onTap: () {
                      setCariController(id);
                      Navigator.pop(context, id);
                    },
                    child: Icon(
                      Icons.check,
                      color: Colors.green,
                      size: 32,
                    ),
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

Widget _buildDetailRow(String label, String value) {
  return Padding(
    padding: EdgeInsets.symmetric(vertical: 8),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        SizedBox(width: 5),
        Expanded(
          child: Text(
            value,
            style: TextStyle(fontSize: 16),
          ),
        ),
      ],
    ),
  );
}

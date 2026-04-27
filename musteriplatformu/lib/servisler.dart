import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:MSB_Musteri_Platformu/anaEkran.dart';

Future<dynamic> getCari() async {
  Dio dio = Dio();
  String url = "http://192.168.0.23:8888/api/tblCaris";

  try {
    Response response = await dio.get(url);

    if (response.statusCode == 200) {
      return response.data;
    } else {
      print("İstek başarısız oldu. Status code: ${response.statusCode}");
      return null;
    }
  } catch (e) {
    print("Hata: $e");
    return null;
  }
}

Future<dynamic> postCari(
    String cariAdi,
    String cariUnvani,
    String cariTelefon,
    String cariAdres,
    String cariLisansNo,
    String cariTcvn,
    String cariAciklama,
    cariEposta) async {
  Dio dio = Dio();
  String url = "http://192.168.0.23:8888/api/tblCaris";

  try {
    Response response = await dio.post(
      url,
      data: {
        'cariAdSoyad': cariAdi,
        'cariUnvan': cariUnvani,
        'cariLisansNo': cariLisansNo,
        'cariTelefon': cariTelefon,
        'cariAdres': cariAdres,
        'cariTCVN': cariTcvn,
        'cariAciklama': cariAciklama,
        'cariEposta': cariEposta
      },
    );

    if (response.statusCode == 201) {
      return response.data;
    } else {
      print("İstek başarısız oldu. Status code: ${response.statusCode}");
      return null;
    }
  } catch (e) {
    print("Hata: $e");
    return null;
  }
}

Future<int> deleteCari(int id) async {
  Dio dio = Dio();

  try {
    Response response = await dio.delete(
      'http://192.168.0.23:8888/api/tblCaris/$id',
      options: Options(
        headers: {
          'Authorization': 'Bearer your_token_here',
          'Content-Type': 'application/json',
        },
      ),
    );

    if (response.statusCode == 204) {
      return 204;
    } else {
      return 0;
    }
  } catch (e) {
    return 0;
  }
}

getCariByID(int id) async {
  Dio dio = Dio();
  String url = "http://192.168.0.23:8888/api/tblCaris/$id";

  try {
    Response response = await dio.get(url);

    if (response.statusCode == 200) {
      return response.data;
    } else {
      print("İstek başarısız oldu. Status code: ${response.statusCode}");
      return null;
    }
  } catch (e) {
    print("Hata: $e");
    return null;
  }
}

class tblCari {
  int id;
  String cariAd;
  String cariLisansNo;
  String cariUnvan;
  String cariTelefon;
  String cariAdres;
  String cariTCVN;
  String cariAciklama;
  String cariEposta;
  tblCari(
      {required this.id,
      required this.cariAd,
      required this.cariUnvan,
      required this.cariTelefon,
      required this.cariLisansNo,
      required this.cariTCVN,
      required this.cariAciklama,
      required this.cariAdres,
      required this.cariEposta});

  Map<String, dynamic> toJson() {
    return {
      'ID': id,
      'cariAdSoyad': cariAd,
      'cariLisansNo': cariLisansNo,
      'cariTCVN': cariTCVN,
      'cariAciklama': cariAciklama,
      'cariUnvan': cariUnvan,
      'cariTelefon': cariTelefon,
      'cariAdres': cariAdres,
      'cariEposta': cariEposta
    };
  }
}

void updateCari(int id, tblCari cari) async {
  var dio = Dio();
  final String apiUrl = 'http://192.168.0.23:8888/api/tblCaris/$id';

  try {
    var response = await dio.put(
      apiUrl,
      data: cari.toJson(),
      options: Options(
        headers: {
          'Content-Type': 'application/json; charset=UTF-8',
        },
      ),
    );

    if (response.statusCode == 200) {
      print('Cari güncellendi');
    } else {
      print('Cari güncellenemedi. HTTP ${response.statusCode}');
    }
  } catch (e) {
    print('İstek yapılırken hata oluştu: $e');
  }
}

Future<dynamic> getCariBySearch(String searchString) async {
  Dio dio = Dio();
  String baseUrl = "http://192.168.0.23:8888/api/tblCaris";
  String url = "$baseUrl/search";

  try {
    var response =
        await dio.get(url, queryParameters: {'searchString': searchString});

    if (response.statusCode == 200) {
      List<Map<String, dynamic>> data =
          List<Map<String, dynamic>>.from(response.data);
      return data;
    } else {
      print('Failed to load data, status code: ${response.statusCode}');
      return [];
    }
  } catch (e) {
    print('Error while fetching data: $e');
    return [];
  }
}

//Görüşmeler servisleri

Future<dynamic> getCariBySearchForGorusme(String aramaKelimesi) async {
  Dio dio = Dio();
  String baseUrl =
      'http://192.168.0.23:8888/api/tblGorusmes/ToplamGorusmeSuresiByArama';
  String url = '$baseUrl?arama=$aramaKelimesi';

  try {
    var response =
        await dio.get(url, queryParameters: {'arama': aramaKelimesi});

    if (response.statusCode == 200) {
      List<Map<String, dynamic>> data =
          List<Map<String, dynamic>>.from(response.data);
      return data;
    } else {
      print('Failed to load data, status code: ${response.statusCode}');
      return [];
    }
  } catch (e) {
    print('Hata oluştu: $e');
  }
}

Future<dynamic> postGorusme(
    int cariId,
    int kullaniciID,
    String gorusmeSuresi,
    String gorusmeSorusu,
    String gorusmeCevabi,
    String gorusmeAlani,
    String? gorusmeModulu,
    double gorusmeTutari) async {
  Dio dio = Dio();
  String url = "http://192.168.0.23:8888/api/tblGorusmes";
  int gorusmeSure = zamaniCevirInt(gorusmeSuresi);
  try {
    Response response = await dio.post(
      url,
      data: {
        'cariID': cariId,
        'kullaniciID': kullaniciID,
        'gorusmeTarihi': DateTime.now().toIso8601String(),
        'gorusmeSuresi': gorusmeSure,
        'gorusmeSorusu': gorusmeSorusu,
        'gorusmeCevabi': gorusmeCevabi,
        'gorusmeAlani': gorusmeAlani,
        'gorusmeModulu': gorusmeModulu,
        'gorusmeTutari': gorusmeTutari
      },
    );

    if (response.statusCode == 201) {
      return response.data;
    } else {
      print("İstek başarısız oldu. Status code: ${response.statusCode}");
      return null;
    }
  } catch (e) {
    print("Hata: $e");
    return null;
  }
}

Future<dynamic> getGorusmeSureleri() async {
  Dio dio = Dio();
  String url = "http://192.168.0.23:8888/api/tblGorusmes/ToplamGorusmeSuresi";

  try {
    Map<String, dynamic> queryParameters = {};

    Response response = await dio.get(
      url,
      queryParameters: queryParameters,
    );

    if (response.statusCode == 200) {
      return response.data;
    } else {
      print("İstek başarısız oldu. Status code: ${response.statusCode}");
      return null;
    }
  } catch (e) {
    print("Hata: $e");
    return null;
  }
}

Future<dynamic> getGorusmeSureleriByCariID(int cariid) async {
  Dio dio = Dio();
  String url = "http://192.168.0.23:8888/api/tblGorusmes/getByCariID";

  try {
    Map<String, dynamic> queryParameters = {};

    queryParameters['cariID'] = cariid.toString();

    Response response = await dio.get(
      url,
      queryParameters: queryParameters,
    );

    if (response.statusCode == 200) {
      return response.data;
    } else {
      print("İstek başarısız oldu. Status code: ${response.statusCode}");
      return null;
    }
  } catch (e) {
    print("Hata: $e");
    return null;
  }
}

Future<dynamic> getGorusmeler(
    int cariid, String? alan, String? modul, String duz) async {
  String apiUrl = 'http://192.168.0.23:8888/api/tblGorusmes/getByFilter';

  Dio dio = Dio();

  Map<String, dynamic> queryParams = {
    'cariid': cariid,
    if (alan != null) 'alan': alan,
    if (modul != null) 'modul': modul,
    'duz': duz,
  };

  try {
    Response response = await dio.get(
      apiUrl,
      queryParameters: queryParams,
    );

    if (response.statusCode == 200) {
      List<dynamic> gorusmeler = response.data;
      return gorusmeler;
    } else {
      print('API isteği başarısız oldu: ${response.statusCode}');
    }
  } catch (e) {
    print('API isteği sırasında bir hata oluştu: $e');
  }
}

//Kullanıcılar servisleri

getKullanici(String searchString) async {
  Dio dio = Dio();
  String baseUrl = "http://192.168.0.23:8888/api/tblKullanicilars";
  String url = "$baseUrl/search";

  try {
    var response =
        await dio.get(url, queryParameters: {'searchString': searchString});

    if (response.statusCode == 200) {
      return response;
    } else if (response.statusCode == 404) {
      print("Kullanıcı bulunamadı");
      return null;
    } else {
      print('Failed to load data, status code: ${response.statusCode}');
      return null;
    }
  } catch (e) {
    print('Error while fetching data: $e');
    return null;
  }
}

getKullaniciById(int id) async {
  Dio dio = Dio();
  String url = "http://192.168.0.23:8888/api/tblKullanicilars/$id";

  try {
    Response response = await dio.get(url);

    if (response.statusCode == 200) {
      return response.data;
    } else {
      print("İstek başarısız oldu. Status code: ${response.statusCode}");
      return null;
    }
  } catch (e) {
    print("Hata: $e");
    return null;
  }
}

Future<dynamic> getKullaniciSimple() async {
  Dio dio = Dio();
  String url = "http://192.168.0.23:8888/api/tblKullanicilars";

  try {
    Response response = await dio.get(url);

    if (response.statusCode == 200) {
      return response.data;
    } else {
      print("İstek başarısız oldu. Status code: ${response.statusCode}");
      return null;
    }
  } catch (e) {
    print("Hata: $e");
    return null;
  }
}

//Bir tane ortak fonksiyon için fonksiyon dosyası açmak istemedim.
void showAutoDismissDialog(
    BuildContext context, IconData iconData, String message, Color iconColor) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext context) {
      return Dialog(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Icon(iconData, color: iconColor, size: 50),
              SizedBox(height: 20),
              Text(message, style: TextStyle(fontSize: 18)),
            ],
          ),
        ),
      );
    },
  );
  const Duration autoDismissDuration = Duration(seconds: 1);
  Timer(autoDismissDuration, () {
    Navigator.of(context).pop();
  });
}

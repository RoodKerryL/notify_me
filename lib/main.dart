import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: PajNotifikasyon(),
  ));
}

class PajNotifikasyon extends StatefulWidget {
  const PajNotifikasyon({super.key});

  @override
  State<PajNotifikasyon> createState() => _PajNotifikasyonState();
}

class _PajNotifikasyonState extends State<PajNotifikasyon> {
  late FlutterLocalNotificationsPlugin plugin;

  @override
  void initState() {
    super.initState();
    _inisyalizeNotifikasyon();
  }

  Future<void> _inisyalizeNotifikasyon() async {
    plugin = FlutterLocalNotificationsPlugin();

    const androidInit = AndroidInitializationSettings('@mipmap/ic_launcher');
    const initSetting = InitializationSettings(android: androidInit);

    await plugin.initialize(initSetting);

    await plugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.requestNotificationsPermission();
  }

  void voyeNotifSenp() {
    const androidDetail = AndroidNotificationDetails(
      'kanal_1', 'Mesaj Rapid',
      importance: Importance.max,
      priority: Priority.high,
    );
    plugin.show(1, "Salitasyon!", "Sa se yon notifikasyon senp ki parèt rapid.",
        const NotificationDetails(android: androidDetail));
  }

  void voyeNotifLong() {
    const styleLong = BigTextStyleInformation(
      "Sistèm nan detekte yon tantativ koneksyon sou kont ou depi yon nouvo aparèy. Si se pat ou menm, nou rekòmande pou w chanje modpas ou imedyatman pou pwoteje done pèsonèl ou yo.",
      contentTitle: "Istwa Long",
      summaryText: "Plis Detay",
    );
    const androidDetail = AndroidNotificationDetails(
      'kanal_2', 'Mesaj Long',
      styleInformation: styleLong,
    );
    plugin.show(2, "Istwa Long", "Klike pou w wè plis detay...",
        const NotificationDetails(android: androidDetail));
  }

  void voyeNotifBouton() {
    const androidDetail = AndroidNotificationDetails(
      'kanal_3', 'Mesaj ak Aksyon',
      importance: Importance.max,
      priority: Priority.high,
      actions: [
        AndroidNotificationAction('id_konfime', 'Konfime', showsUserInterface: true),
      ],
    );
    plugin.show(3, "Sekirite", "Èske ou dakò ak kondisyon sa yo?",
        const NotificationDetails(android: androidDetail));
  }

  void voyeNotifIjan() {
    const androidDetail = AndroidNotificationDetails(
      'kanal_4', 'Mesaj Ijan',
      importance: Importance.max,
      priority: Priority.high,
      enableVibration: true,
      playSound: true,
    );
    plugin.show(4, "ALÈT IJAN!", "Sa se yon notifikasyon ki gen gwo priyorite.",
        const NotificationDetails(android: androidDetail));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Notifikasyon Demo"),
        backgroundColor: Colors.blueAccent,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildBoutonDesign("Voye Notif Senp", "Mesaj rapid san detay", voyeNotifSenp),
              _buildBoutonDesign("Voye Notif Long", "Pou afiche tèks ki gen anpil liy", voyeNotifLong),
              _buildBoutonDesign("Voye Notif ak Bouton", "Sa gen yon aksyon 'Konfime'", voyeNotifBouton),
              _buildBoutonDesign("Voye Notif Ijan", "Mesaj ak gwo vibrasyon", voyeNotifIjan),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBoutonDesign(String tit, String deskripsyon, VoidCallback fonksyon) {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          child: OutlinedButton(
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: Colors.black),
              padding: const EdgeInsets.symmetric(vertical: 12),
            ),
            onPressed: fonksyon,
            child: Text(tit, style: const TextStyle(fontSize: 16, color: Colors.black)),
          ),
        ),
        const SizedBox(height: 5),
        Text(deskripsyon, style: const TextStyle(color: Colors.grey, fontSize: 12)),
        const SizedBox(height: 25),
      ],
    );
  }
}
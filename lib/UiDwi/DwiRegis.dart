import 'package:dwi_145_uas_24/UiDwi/DwiLogin.dart';
import 'package:flutter/material.dart';

class RegisterUas extends StatefulWidget {
  const RegisterUas({super.key});

  @override
  _RegisterUas createState() => _RegisterUas(); //perbaiki
}

class _RegisterUas extends State<RegisterUas> {
  // Controllers for text fields
  final TextEditingController _namaController = TextEditingController();
  final TextEditingController _tlpnController = TextEditingController();
  final TextEditingController _emailController =
      TextEditingController(); //ditambah
  final TextEditingController _pswdController =
      TextEditingController(); //ditambah

  // Variables for other inputs
  bool _setuju = false;
  String _jenisKelamin = '';
  String _pilihKota = '<pilih>';

  @override
  void dispose() {
    // Clean up the controllers when the widget is disposed
    _namaController.dispose();
    _emailController.dispose();
    _tlpnController.dispose();
    _pswdController.dispose();
    super.dispose();
  }

  void _register() {
    String email = _emailController.text;
    String password = _pswdController.text;
    bool setuju = _setuju;
    String nama = _namaController.text;
    String tlpn = _tlpnController.text;
    String jenisKelamin = _jenisKelamin;
    String pilihKota = _pilihKota;

    if (email.isEmpty ||
        password.isEmpty ||
        setuju == false ||
        tlpn.isEmpty ||
        nama.isEmpty ||
        jenisKelamin.isEmpty ||
        pilihKota == '<pilih>') {
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text('Kesalahan !!'),
            content: Text('Data tidak boleh kosong!'),
            actions: <Widget>[
              TextButton(
                child: Text('OK'),
                onPressed: () {
                  Navigator.of(context).pop();
                },
              ),
            ],
          );
        },
      );
    } else {
      // Navigator.pushNamed dengan arguments untuk mengirim data ke halaman login
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => LoginUas(
            registeredNama02: nama,
            registeredEmail02: email,
            registeredPassword02: password,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Form Register UAS'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            // Nama input
            TextField(
              controller: _namaController,
              decoration: InputDecoration(labelText: 'Nama'),
            ),
            // Email input
            TextField(
              controller: _emailController,
              decoration: InputDecoration(labelText: 'Email'),
              keyboardType: TextInputType.emailAddress,
            ),
            TextField(
              controller: _pswdController,
              decoration: InputDecoration(labelText: 'Password'),
              keyboardType: TextInputType.visiblePassword,
              obscureText: true,
            ),
            // Telepon input
            TextField(
              controller: _tlpnController,
              decoration: InputDecoration(labelText: 'Telepon'),
              keyboardType: TextInputType.phone,
            ),
            SizedBox(height: 20),
            // Jenis Kelamin selection
            Text('Jenis Kelamin',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ListTile(
              title: const Text('Pria'),
              leading: Radio<String>(
                value: 'Pria',
                groupValue: _jenisKelamin,
                onChanged: (String? value) {
                  setState(() {
                    _jenisKelamin = value!;
                  });
                },
              ),
            ),
            ListTile(
              title: const Text('Wanita'),
              leading: Radio<String>(
                value: 'Wanita',
                groupValue: _jenisKelamin,
                onChanged: (String? value) {
                  setState(() {
                    _jenisKelamin = value!;
                  });
                },
              ),
            ),
            //Radio button Jenis Kelamin jangan ditambah lagi Pesan: MdYd.
            const SizedBox(height: 20),
            // Kota Terdekat selection
            const Text('Kota Terdekat',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            DropdownButton<String>(
              value: _pilihKota,
              onChanged: (String? newValue) {
                setState(() {
                  _pilihKota = newValue!;
                });
              },
              items: <String>[
                '<pilih>',
                'Mataram',
                'Peraya',
                'Selong',
                'Tanjung',
                'Sumbawa',
                'Dompu',
                'Bima',
                'Diluar NTB'
              ].map<DropdownMenuItem<String>>((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
            ),
            const SizedBox(height: 20),
            // Subscription checkbox
            CheckboxListTile(
              title: const Text('Saya setuju dengan peraturan yang berlaku'),
              value: _setuju,
              onChanged: (bool? value) {
                setState(() {
                  _setuju = value!;
                });
              },
            ),
            SizedBox(height: 20),
            // Submit button
            ElevatedButton(
              onPressed: () {
                _register();
              },
              child: Text('Daftar'),
            ),
          ],
        ),
      ),
    );
  }
}

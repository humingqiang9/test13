class Avtomobil {
  String marka;
  int god;

  Avtomobil(this.marka, this.god);

  @override
  String toString() {
    return 'Avtomobil(marka: $marka, god: $god)';
  }
}

void main() {
  var mojAvtomobil = Avtomobil('Tesla', 2022);
  print(mojAvtomobil);
}
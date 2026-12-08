// : Buat menu berulang menggunakan repeat-until dan case-of: 
// (1) Hitung Indeks Massa Tubuh / BMI (rumus: berat / (tinggi * tinggi) dalam 
// meter) 
// (2) Cek Kategori Suhu Tubuh (Normal jika < 37.5, Demam jika >= 37.5) 
// (3) Hitung Kebutuhan Air Minum Harian (rumus: berat * 30 ml) 
// (4) Keluar.

program KonversiSuhu;
uses crt;

var
    suhuC, suhuF: Real;

function CelciusKeFahrenheit(c: Real): Real;
begin
    CelciusKeFahrenheit := (c * 9 / 5) + 32;
end;

procedure TampilkanStatusSuhu(c: Real; f: Real);
begin
    writeln('Suhu Celcius    : ', c:0:2, ' C');
    writeln('Suhu Fahrenheit : ', f:0:2, ' F');
    if c >= 37.5 then
        writeln('Kategori        : Demam')
    else if c < 37.5 then
        writeln('Kategori        : Normal')
    else
        writeln('Kategori        : Dingin');
end;

begin
    clrscr;
    write('Masukkan suhu (Celcius): ');
    readln(suhuC);

    suhuF := CelciusKeFahrenheit(suhuC);
    TampilkanStatusSuhu(suhuC, suhuF);
    readln;
end.
//  Deklarasikan tipe TPasien = record (IDPasien, Nama: string; 
// BiayaKonsultasi, BiayaObat, TotalBayar: longint) dalam array[1 .30]. Input N 
// data pasien, hitung TotalBayar = BiayaKonsultasi + BiayaObat, lalu tampilkan 
// rekapitulasi tagihan seluruh pasien. 

program TagihanPasien;
uses crt;

type
    TPasien = record
        IDPasien, nama: string[30];
        BiayaKonsultasi, BiayaObat, TotalBayar: longint;
        status: string[15];
        kode, nama: string[30];
        harga: real;
        stok: integer;
        nilaiStok: real;
    end;

var
    pasien : array[1..30] of TPasien;

procedure InputData;
var
    i: integer;
begin
    for i := 1 to 5 do
    begin
        writeln;
        writeln('Pasien ke-', i);

        write('IDPasien: ');
        readln(pasien[i].IDPasien);

        write('Nama: ');
        readln(pasien[i].nama);

        write('BiayaObat: ');
        readln(pasien[i].BiayaObat);

        write('Biaya Konsultasi: ');
        readln(pasien[i].Biayakonsultasi);

        write('TotalBayar: ');
        readln(pasien[i].bayar);
    end;
end;


function HitungNilaiStok(i: integer): real;
begin
    HitungNilaiStok :=
        barang[i].harga * barang[i].stok;
end;

procedure ProsesIDPasien;
var
    i: integer;
begin
    for i := 1 to 5 do
    begin
        IDPasien[i].nilaiStok :=
            HitungNilaiStok(i);
    end;
end;

procedure TampilkanLaporan;
var
    i, totalStok, stokMenipis: integer;
    totalNilai: real;
begin
    totalStok := 0;
    totalNilai := 0;
    stokMenipis := 0;

    writeln;
    writeln('===== LAPORAN STOK BARANG =====');

    for i := 1 to 5 do
    begin
        writeln;
        writeln('IDPasien  : ', barang[i].IDPasien);
        writeln('Nama Pasien  : ', barang[i].nama);
        writeln('Harga        : Rp', barang[i].harga:0:2);
        writeln('Stok         : ', barang[i].stok);
        writeln('Nilai stok   : Rp', barang[i].nilaiStok:0:2);

        totalStok := totalStok + barang[i].stok;
        totalNilai := totalNilai + barang[i].nilaiStok;

        if barang[i].stok < 5 then
            stokMenipis := stokMenipis + 1;
  end;

    writeln;
    writeln('===== REKAP PERSEDIAAN =====');
    writeln('Total stok barang : ', totalStok);
    writeln('Total harga stok  : Rp', totalNilai:0:2);
    writeln('Stok kurang dari 5: ', stokMenipis);
end;

begin
    clrscr;
    Input;
    ProsesBarang;
    TampilkanLaporan;
end.
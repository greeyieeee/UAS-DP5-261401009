// Buat function HitungTotalBiaya(konsultasi, obat: longint): 
// longint dan procedure CetakTagihan(nama: string; total: longint; isBPJS: char) 
// (jika isBPJS bernilai 'Y' atau 'y' maka gratis/Rp0, selain itu bayar penuh sesuai 
// total). Main program hanya bertugas menerima input dan memanggil 
// subprogram.

program HitungTotalBiaya;
uses crt;

var
    hargaSatuan,subtotal, total,diskon : LongInt;
    konsultasi, obat : longint;
    qty: Integer;
    isBPJS : char;
    nama : string;


function HitungSubtotal(konsultasi, obat: longint): LongInt;
begin
    HitungSubtotal := harga * jumlah;
end;

function HitungDiskon(subtotal: LongInt): LongInt;
begin
    if subtotal >= 200000 then
        HitungDiskon := subtotal * 15 div 100
    else if subtotal >= 100000 then
        HitungDiskon := subtotal * 5 div 100
    else
        HitungDiskon := 0;
end;

procedure CetakTagiha(nama: string; total: longint; isBPJS: char);
var
    totalBayar: LongInt;
begin
    totalBayar := total - diskon;
    writeln('-----------------------------');
    writeln('Subtotal   : Rp', subtotal);
    writeln('isBPJS     : Rp', diskon);
    writeln('Total Bayar: Rp', totalBayar);
    writeln('-----------------------------');
end;

begin
    clrscr;
    write('Masukkan Nama: ');
    readln(n);
    write('Harga satuan: ');
    readln(hargaSatuan);
    write('Jumlah beli : ');
    readln(qty);

    subtotal := HitungSubtotal(hargaSatuan, qty);
    diskon := HitungDiskon(subtotal);
    CetakStruk(subtotal, diskon);
    readln;
end.
//Ketentuan Teknis:Validasi ukuran persegi ganjil N (N >= 3 dan N mod 2 = 1) 
//menggunakan repeat-until. Cetak pola persegi N x N dengan karakter X pada 
//diagonal utama (i = j) dan karakter # pada posisi lainnya

program Soal1;
uses crt;

var
    n, i, j : integer;

begin
    clrscr;
    readln(n);
    for i := 1 to n do
    begin
        for j := 1 to n - i do write('#');
        for j := 1 to 2 * i - 1 do write('N');
        writeln;
    end;
end.
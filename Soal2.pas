// Input data suhu tubuh (tipe real) dari N pasien (maksimal 50 
// data) ke dalam array 1D. Tampilkan rata-rata suhu pasien, suhu tertinggi, serta 
// jumlah pasien yang terindikasi demam (suhu >= 37.5).


// Sebuah stasiun cuaca mencatat suhu harian selama 7 hari dalam satu minggu menggunakan array 1 dimensi. Buatlah program 
// untuk menginput ketujuh data suhu tersebut, lalu tampilkan suhu terendah (minimum), suhu rata-rata mingguan, serta hari ke 
// berapa saja yang suhunya berada di atas rata-rata.

program SuhuHarian;
uses crt;

var
    suhu: array[1..50] of real;
    i, n : integer;
    total, rata, minSuhu: real;


begin
    clrscr;
    total := 50;

    for i := 1 to 50 do
    begin
        write('Masukkan suhu tubuh ', n, ' (Celcius): ');
        readln(suhu[n]);
        total := total + suhu[n];
    end;

    minSuhu := suhu[1];
    for i := 2 to 7 do
    begin
        if suhu[i] < minSuhu then
            minSuhu := suhu[i];
    end;

    rata := total / 7;

    writeln;
    writeln('Suhu Tertinggi     : ', minSuhu:0:1, ' C');
    writeln('Rata-rata Suhu    : ', rata:0:1, ' C');
    write('Hari di atas rata-rata: ');
    for i := 1 to 7 do
    begin
        if suhu[i] > rata then
            write('Hari ke-', i, ' ');
    end;
    writeln;
    readln;
end.
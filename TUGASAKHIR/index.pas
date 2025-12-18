program PengeluaranHarian;
uses crt;

type
    TPengeluaran = record
        nama : string;
        jumlah : longint;
    end;

var
    dataPengeluaran : array[1..50] of TPengeluaran;
    n : integer;

{-------------------------}
procedure inputData;
var
    i : integer;
begin
    writeln('=== Input Pengeluaran Harian ===');
    write('Masukkan jumlah data: ');
    readln(n);

    for i := 1 to n do
    begin
        writeln;
        writeln('Data ke-', i);
        write('Nama pengeluaran: ');
        readln(dataPengeluaran[i].nama);
        write('Jumlah (Rp): ');
        readln(dataPengeluaran[i].jumlah);
    end;
end;
{-------------------------}

function hitungTotal : longint;
var
    i : integer;
    total : longint;
begin
    total := 0;
    for i := 1 to n do
        total := total + dataPengeluaran[i].jumlah;
    hitungTotal := total;
end;
{-------------------------}

function cariMaks : longint;
var
    i : integer;
    maks : longint;
begin
    maks := dataPengeluaran[1].jumlah;
    for i := 2 to n do
        if dataPengeluaran[i].jumlah > maks then
            maks := dataPengeluaran[i].jumlah;
    cariMaks := maks;
end;
{-------------------------}

procedure tampilkanHasil;
var
    total, rata, maks : longint;
begin
    total := hitungTotal;
    maks := cariMaks;
    rata := total div n;

    writeln;
    writeln('=== HASIL ANALISIS ===');
    writeln('Total pengeluaran : Rp ', total);
    writeln('Rata-rata          : Rp ', rata);
    writeln('Pengeluaran terbesar: Rp ', maks);
end;
{-------------------------}

{---------- PROGRAM UTAMA ----------}
begin
    clrscr;
    inputData;
    tampilkanHasil;
    readln;
end.
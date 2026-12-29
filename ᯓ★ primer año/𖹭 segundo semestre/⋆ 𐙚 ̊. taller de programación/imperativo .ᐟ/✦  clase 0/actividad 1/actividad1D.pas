{--- MODIFIQUE EL PROGRAMA INCORPORANDO: ---

    d. Un módulo que imprima 20 números aleatorios.}

program numAleatorio;

procedure numAleatorios;
var
    i, ale: integer;
begin
    for i:= 1 to 20 do begin
        ale:= random(100); // Genera numeros randoms entre 0 y 99 [N - 1]
        writeln('El número aleatorio', ' ', i, 'generado es: ', ' ', ale);
    end;
end;

begin
    randomize;
    numAleatorios;
end;
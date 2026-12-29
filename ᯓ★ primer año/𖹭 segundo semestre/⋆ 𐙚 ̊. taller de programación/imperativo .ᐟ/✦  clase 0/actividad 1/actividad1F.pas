{f. Un módulo que imprima números aleatorios en el rango (A, B) hasta que se genere un valor igual a F, el cual no debe imprimirse. F, A y B son números enteros que se leen por teclado y se reciben como parámetros.}

program NumAleF;
var 
    A, B, F: integer;

procedure igualF(F, A, B: integer);
var 
    num:integer;
begin
    num:= random(B - A + 1) + A; //Explicación de cómo funciona en actividad1E
    while(num <> F) do begin
        writeln('El número es', ' ', num);
        num:= random(B - A + 1) + A;
    end;
end;

begin
    randomize;
    writeln('Ingrese un número F');
    readln(F);
    writeln('Ingrese un número A');
    readln(A);
    writeln('Ingrese un número B');
    readln(B);
    igualF(F, A, B);
end;
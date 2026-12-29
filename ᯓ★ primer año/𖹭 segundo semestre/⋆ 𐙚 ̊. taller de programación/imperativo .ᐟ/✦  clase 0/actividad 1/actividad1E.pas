{e. Un módulo que imprima N números aleatorios en el rango (A, B), donde N, A y B son números enteros que se leen por teclado y se reciben como parámetros.}

program numAleE;
var 
    N, A, B: integer;

procedure randomNum(N: integer; A: integer; B: integer)
var 
    num, cont: integer;
begin
    cont:= 1;
    while(cont <= N) do begin
        num:= random(B - A + 1) + A; 
        {Ejemplo: A = 5, B = 10
            Resolviendo el paréntesis primero, tenemos que: 
                B - A + 1 => 10 - 5 + 1 = 6 
            Se generarán números aleatorios del 0 al 5 porque el random funciona [0, N - 1]
            ¿Y el +1? Al sumar 1 en el paréntesis, incluimos el extremo B dentro de los números posibles a generar. Si no se sumase el 1, num iría desde el 0 al 4, y posteriormente del 5 al 9.
            Para que pueda generar números aleatorios desde el 5 al 10, se suma por fuera del paréntesis A, para descartar los primeros 5 números: 0, 1, 2, 3 y 4; 
        }

        writeln('El número aleatorio es', ' ', num);
        cont:= cont + 1;
    end;
end;

begin
    randomize;
    writeln('Ingrese un número N');
    readln(N);
    writeln('Ingrese un número A');
    readln(A);
    writeln('Ingrese un número B');
    readln(B);
    randomNum(N, A, B);
end.
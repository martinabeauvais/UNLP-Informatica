{a. Implemente un módulo CargarVector que cree un vector de eneteros con a lo sumo 50 valores aleatorios. 
Los valores, generados aleatoriamente (entre un mínimo y máximo recibidos por parámetro), deben ser almacenados
en el vector en el mismo orden que se generaron, hasta que se genere el valor máximo.

b. Implemente un módulo ImprimirVector que reciba el vector generado en a) e imprima todos los valores de las 
posiciones pares del vector en el mismo orden que están almacenados. ¿Qué cambiaría para imprimir en orden inverso?

c. Escriba el cuerpo principal que invoque a los módulos ya implementados.}

program ProgramaVectores;
type    
    vector = array[1..50] of integer;

{--- INCISO A ---}
procedure CargarVector(var v: vector; max, min: integer; var dimL: integer);
var 
    rango: integer;
begin
    dimL:= 0;
    rango:= random(max - min + 1) + min;
    while(rango <> max) and (dimL < 50) do begin
        dimL:= dimL + 1;
        v[dimL]:= rango;
        rango:= random(max - min + 1) + min;
    end;
end;

{--- INCISO B ---}
procedure ImprimirVector(v: vector; dimL: integer);
var 
    i: integer;
begin
    for i:=1 to dimL do begin
        if(i mod 2 = 0) then
            writeln('Posición', ' ', i, ':',  v[i]);
    end;
end;

{--- INCISO B (Imprimir inverso) ---
procedure ImprimirVectorInverso(v: vector; dimL: integer);
var
    i:integer;
begin
    for i:=dimL downto 1 do 
        writeln('Posición', ' ', i, ':', v[i]);
end;

}


{--- INCISO C ---}
var 
    max, min, dimL: integer;
    v: vector;
begin
    randomize;
    writeln('Ingrese un número');
    readln(min);
    writeln('Ingrese un número (más grande que el anterior)');
    readln(max);
    CargarVector(v, max, min, dimL);
    ImprimirVector(v, dimL);
end;
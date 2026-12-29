{ Implementar un programa que invoque a los siguientes módulos.

    a. Un módulo recursivo que retorne un vector de 30 números enteros “random” mayores a 300
y menores a 550 (incluidos ambos).

    b. Un módulo que reciba el vector generado en a) y lo retorne ordenado. (Utilizar lo realizado
en la práctica anterior)

    c. Un módulo que realice una búsqueda dicotómica en el vector, utilizando el siguiente
encabezado:
        Procedure busquedaDicotomica (v: vector; ini,fin: indice; dato:integer; var pos: indice);

    Nota: El parámetro “pos” debe retornar la posición del dato o el valor -1 si el dato no se
encuentra en el vector
}

program ejercicio4;
const
	dimF=30;
type
	indice= -1..dimF;
	vector= array[1..dimF] of integer;
	
procedure inicializar(var v: vector);
var	
	i: integer;
begin
	for i:=1 to dimF do 
		v[i]:= 0;
end;
	
procedure cargarVector(var v: vector; var dimL: integer);
var
	num: integer;
begin
	num:= random(550 - 300 + 1) + 300;
	if(dimL < dimF) then begin
		dimL:= dimL + 1;
		v[dimL]:= num;
		cargarVector(v, dimL);
	end;
end;

procedure seleccion(var v: vector; dimL: integer);
var
	i, j, pos, item: integer;
begin
	for i:= 1 to dimL -1 do begin
		pos:=i;
		for j:=(i+1) to dimL do 
			if(v[j] < v[pos]) then pos:= j;
		item:= v[pos];
		v[pos]:= v[i];
		v[i]:= item;
	end;
end;

procedure busquedaDicotomica(v: vector; ini,fin: indice ; dato: integer; var pos: indice);
var
	medio: integer;
begin
	if(ini > fin) then 
		pos:= -1
	else begin
		medio:= (ini + fin) div 2;
		if(v[medio] =dato) then
			pos:= medio
		else begin
			if(v[medio] > dato) then
				busquedaDicotomica(v, ini, medio - 1, dato, pos)
			else
				if(v[medio] < dato) then
					busquedaDicotomica(v, medio + 1, fin, dato, pos);
		end;
	end;
end;


var
	v: vector;
	dimL, num: integer;
	pos: indice;
BEGIN
	randomize;
	pos:= -1;
	dimL:= 0;
	inicializar(v);
	cargarVector(v, dimL);
	seleccion(v, dimL);
	writeln('Ingrese un numero');
	readln(num);
	busquedaDicotomica(v, 1, dimL, num, pos);
	if(pos <> - 1) then writeln('FUE ENCONTRADO EN LA POSICIÓN ', ' ', pos)
	else writeln('EL NUMERO NO FUE ENCONTRADO');
END.


{Escribir un programa que invoque a los siguientes módulos e informe el resultado:

    a. Un módulo recursivo que retorne un vector de a lo sumo 20 caracteres que conformen una
palabra. La lectura de los caracteres termina en ‘.’

    b. Un módulo recursivo que reciba la “palabra” generada en a) y determine si dicha palabra es
un palíndromo, es decir, si puede leerse de la misma manera de izquierda a derecha que de
derecha a izquierda. Este módulo debe retornar el valor booleano correspondiente.
}

program ejercicio3;
const 
	dimF = 20;
type
	vector = array[1..dimF] of char;
	
procedure inicializar(var v: vector);
var 
	i: integer;
begin
	for i:=1 to dimF do 
		v[i]:= ' ';
end;
	
procedure cargarChar(var v: vector; var dimL: integer);
var
	letra: char;
begin
	writeln('Ingrese una letra');
	readln(letra);
	if(letra <> '.') and (dimL < dimF) then begin
		dimL:= dimL +1;
		v[dimL]:= letra; 
		cargarChar(v,dimL);
	end;
end;

function palindromo(v:vector; dimL: integer):boolean;
	
	function evaluar(v:vector; ini, fin: integer): boolean;
	begin
		if (ini >= fin) then evaluar:= true
		else begin
			if(v[ini] <> v[fin]) then evaluar:= false
			else 
			evaluar:= evaluar(v, ini + 1, fin -1);
		end;
	end;

begin
	if(dimL = 0) then
		palindromo:= false
	else
		palindromo:= evaluar(v, 1, dimL);
end;

var
	v: vector;
	dimL: integer;
	ok: boolean;

BEGIN
	dimL:= 0;
	inicializar(v);
	cargarChar(v, dimL);
	ok:= palindromo(v, dimL);
	if(ok) then writeln('ES PALINDROMO')
	else writeln('NO ES PALINDROMO');
END.
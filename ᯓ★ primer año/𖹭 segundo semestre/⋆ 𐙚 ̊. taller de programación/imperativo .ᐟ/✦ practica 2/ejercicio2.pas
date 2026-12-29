{Escribir un programa que:

    a. Implemente un módulo recursivo que genere y retorne una lista de números enteros
“random” en el rango 200-230. Finalizar con el número 200.

    b. Un módulo recursivo que reciba la lista generada en a) e imprima los valores de la lista en el
mismo orden que están almacenados.

    c. Implemente un módulo recursivo que reciba la lista generada en a) e imprima los valores de
la lista en orden inverso al que están almacenados.

    d. Implemente un módulo recursivo que reciba la lista generada en a) y devuelva el mínimo
valor de la lista.

    e. Implemente un módulo recursivo que reciba la lista generada en a) y un valor y devuelva
verdadero si dicho valor se encuentra en la lista o falso en caso contrario.
}

program ejercicio2;
type
	lista = ^nodo;
	nodo = record
		dato: integer;
		sig: lista;
	end;
	
{--- INCISO A ---}

procedure generarLista(var l, ult: lista; num: integer);
var
	nue: lista; 
begin
	new(nue);
	nue^.dato:= num;
	nue^.sig:= nil; 
	
	if(l <> nil) then
		ult^.sig:= nue
	else
		l:= nue;
	ult:= nue;
end;

procedure cargarLista(var l, ult: lista);
var
	num: integer;
begin
	num:= random(230 - 200 + 1) + 200;
	if(num <> 200) then begin
		generarLista(l, ult, num);
		cargarLista(l, ult);
	end;
end;

{--- INCISO B ---}

procedure imprimirLista(l: lista);
begin
	if(l <> nil) then begin
		writeln(l^.dato);
		imprimirLista(l^.sig);
	end;
end;

{--- INCISO C ---}
procedure imprimirListaInverso(l: lista);
begin
	if(l <> nil) then begin
		imprimirListaInverso(l^.sig);
		writeln(l^.dato);
	end;
end;

{--- INCISO D ---}
function minimo(l:lista; min: integer):integer;
begin
	if(l <> nil) then begin
		if(l^.dato < min) then
			min:= l^.dato;
		minimo:= minimo(l^.sig, min);
	end
	else
		minimo:= min;
end;



{--- INCISO E ---}
function buscarValor(l:lista; valor: integer; ok: boolean): boolean;
begin
	if(l <> nil) then begin
		if(l^.dato = valor) then
			ok:= true;
		buscarValor:=buscarValor(l^.sig, valor,ok);
	end 
	else
		buscarValor:= ok;
end;


var
	l, ult: lista;
	min, num, nMin: integer;
	existe, ok: boolean;

BEGIN
	randomize;
	l:= nil;
	ult:= nil;
	cargarLista(l, ult);
	imprimirLista(l); 

	writeln('EN ORDEN REVERSO');
	imprimirListaInverso(l);

	nMin:= 9999;
	min:= minimo(l, nMin);
	writeln('MINIMO', ' ', min);

	writeln('Ingrese un numero');
	readln(num);
	ok:= false;

	existe:= buscarValor(l, num,ok);
    
	if(existe) then writeln('EXISTE EL VALOR', ' ', num)
	else writeln('NO EXISTE EL VALOR', ' ', num);
END.


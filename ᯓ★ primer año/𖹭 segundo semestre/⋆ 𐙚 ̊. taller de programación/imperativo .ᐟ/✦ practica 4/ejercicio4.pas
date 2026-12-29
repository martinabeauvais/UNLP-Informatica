{Una empresa de alquiler de bicicletas desea procesar la información de los alquileres
realizados durante un mes. De cada alquiler se conoce: código de bicicleta, número de 
cliente, día del alquiler, cantidad de horas alquiladas e importe abonado. La lectura de los
alquileres finaliza cuando se ingresa el código de bicicleta 0.
Implementar un programa que invoque a los siguientes módulos y compruebe el correcto
funcionamiento del mismo.

    a. Un módulo que lea los alquileres y genere dos estructuras de datos, ambas eficientes
para la búsqueda por código de bicicleta:
        i. En la primera estructura, cada alquiler debe almacenarse en un nodo diferente del
        árbol. Si se ingresa nuevamente un alquiler para una bicicleta cuyo código ya se
        encuentra en el árbol, el nuevo alquiler deberá insertarse a la derecha.

        ii. En la segunda estructura, cada nodo debe contener un código de bicicleta una sola
        vez y una lista con todos los alquileres realizados para dicha bicicleta.

        Nota: Prestar especial atención a los datos que se almacenan en cada estructura para
        evitar repetir información innecesariamente.
        
    b. Un módulo recursivo que reciba la estructura generada en i) y retorne el código de
bicicleta más grande.

    c. Un módulo recursivo que reciba la estructura generada en ii) y retorne el código de
bicicleta más pequeño.

    d. Un módulo recursivo que reciba la estructura generada en i) y un número de cliente.
Debe retornar la cantidad de alquileres realizados por dicho cliente.

    e. Un módulo recursivo que reciba la estructura generada en ii) y un número de cliente.
Debe retornar la cantidad de alquileres realizados por dicho cliente.

    f. Un módulo que reciba la estructura generada en i) y genere una nueva estructura
ordenada por código de bicicleta, donde cada código aparezca una única vez junto con
la cantidad total de horas alquiladas.

    g. Un módulo que reciba la estructura generada en ii) y genere una nueva estructura
ordenada por código de bicicleta, donde cada código aparezca una única vez junto con
la cantidad total de horas alquiladas.

    h. Un módulo recursivo que reciba la estructura generada en g) y muestre su contenido.

    i. Un módulo recursivo que reciba la estructura generada en i) y dos códigos de bicicleta.
Debe retornar el importe total recaudado por los alquileres de las bicicletas cuyos
códigos se encuentren comprendidos entre los dos valores recibidos, inclusive.

    j. Un módulo recursivo que reciba la estructura generada en ii) y dos códigos de bicicleta.
Debe retornar el importe total recaudado por los alquileres de las bicicletas cuyos
códigos se encuentren comprendidos entre los dos valores recibidos, inclusive.}

program ejercicio4;
type
	alquiler = record
		codigo: integer;
		cliente: integer;
		dia: 1..31;
		horas: integer;
		importe: real;
	end;
	
	alLista = record
		cliente: integer;
		dia: 1..31;
		horas: integer;
		importe: real;
	end;
		
	lista = ^nodo_lista;
	nodo_lista = record
		dato: alLista;
		sig: lista;
	end;
	
	bicicleta = record 
		codigo: integer;
		info: lista;
	end; 
	
	arbol1 = ^nodo1;
	nodo1 = record
		dato: alquiler;
		HI: arbol1;
		HD: arbol1;
	end;
	
	arbol2 = ^nodo2;
	nodo2 = record
		dato: bicicleta;
		HI: arbol2;
		HD: arbol2;
	end; 
	
	{--- INCISO F ---}
	
	bici_acumulada = record
		codigo: integer;
		totalHoras: integer;
	end;
	
	arbol_acumulado = ^nodo_acumulado;
	nodo_acumulado = record
		dato: bici_acumulada;
		HI: arbol_acumulado;
		HD: arbol_acumulado;
	end;
	
	{--- INCISO G ---}
	bici_acu = record
		codigo: integer;
		totalHoras: integer;
	end;
	
	arbol_acu = ^nodo_acu;
	nodo_acu = record
		dato: bici_acu;
		HI:arbol_acu;
		HD: arbol_acu;
	end;
	
procedure cargarArboles(var a: arbol1; var a2: arbol2);
	procedure leerAlquiler(var a: alquiler);
	begin
		a.codigo:= random(100);
		if(a.codigo <> 0) then begin
			a.cliente:= random(100) + 1;
			a.dia:= random(31) + 1;
			a.horas:= random(24) + 1;
			a.importe:= random(1000) + 1;
		end;
	end;
	
	procedure insertarElemento(var a: arbol1; alq: alquiler);
	begin
		if(a = nil) then begin
			new(a);
			a^.dato:= alq;
			a^.HI:= nil;
			a^.HD:= nil;
		end
		else begin
			if(alq.codigo < a^.dato.codigo) then
				insertarElemento(a^.HI, alq)
			else
				insertarElemento(a^.HD, alq);
		end;
	end;

	procedure agregarAdelante(var l: lista; a: alquiler);
	var
		nue: lista;
	begin
		new(nue);
		nue^.dato.cliente:= a.cliente;
		nue^.dato.dia:= a.dia;
		nue^.dato.horas:= a.horas;
		nue^.dato.importe:= a.importe;
		nue^.sig:= l;
		l:= nue;
	end;

	procedure insertarElemento2(var a: arbol2; al: alquiler);
	begin 
		if(a = nil) then begin
			new(a);
			a^.dato.codigo:= al.codigo;
			a^.dato.info:= nil;
			agregarAdelante(a^.dato.info, al);
			a^.HI:= nil;
			a^.HD:= nil;
		end
		else begin
			if(al.codigo = a^.dato.codigo) then 
				agregarAdelante(a^.dato.info, al)
			else begin
				if(al.codigo < a^.dato.codigo) then 
					insertarElemento2(a^.HI, al)
				else 
					insertarElemento2(a^.HD, al);
			end;
		end;
	end;
var
	alq: alquiler;
begin
	leerAlquiler(alq);
	while(alq.codigo <> 0) do begin
		insertarElemento(a, alq);
		insertarElemento2(a2, alq);
		leerAlquiler(alq);
	end;
end;

{--- INCISO B ---}
function codigoMaximo(a: arbol1): integer;
begin
	if(a = nil) then codigoMaximo:= 0
	else begin
		if(a^.HD = nil) then codigoMaximo:= a^.dato.codigo
		else
			codigoMaximo:= codigoMaximo(a^.HD);
	end;
end;

{--- INCISO C ---}
function codigoMinimo(a: arbol2): integer;
begin
	if(a = nil) then codigoMinimo:=9999
	else begin
		if(a^.HI = nil) then codigoMinimo:= a^.dato.codigo
		else 
			codigoMinimo:= codigoMinimo(a^.HI);
	end;
end;

{--- INCISO D ---}
function contadorAlquileres(a: arbol1; num: integer): integer;
begin
	if(a = nil) then contadorAlquileres:= 0
	else begin
		if(a^.dato.cliente = num) then 
			contadorAlquileres:= 1 + contadorAlquileres(a^.HI, num) + contadorAlquileres(a^.HD, num)
		else
			contadorAlquileres:= contadorAlquileres(a^.HI, num) + contadorAlquileres(a^.HD, num);
	end;
end;

{--- INCISO E ---}
function contadorAlquileresArbolDos(a: arbol2; num: integer): integer;
	function contador(l: lista; num: integer): integer;
	begin
		if(l = nil) then contador:= 0
		else begin
			if(l^.dato.cliente = num) then
				contador:= 1 + contador(l^.sig, num)
			else 
				contador:= contador(l^.sig, num);
		end;
	end;

begin
	if(a = nil) then 
		contadorAlquileresArbolDos:= 0
	else begin
		contadorAlquileresArbolDos:= contador(a^.dato.info, num) + contadorAlquileresArbolDos(a^.HI, num) + contadorAlquileresArbolDos(a^.HD, num);
	end;
end;

{--- INCISO F ---}
procedure cargarNuevoArbol(a: arbol1; var ac: arbol_acumulado);
	procedure cargarAcumulado(var ac: arbol_acumulado; codigo, horas: integer);
	begin
		if(ac = nil) then begin
			new(ac);
			ac^.dato.codigo:= codigo;
			ac^.dato.totalHoras:= horas;
			ac^.HI:= nil;
			ac^.HD:= nil;
		end
		else begin
			if(codigo = ac^.dato.codigo) then
				ac^.dato.totalHoras:= ac^.dato.totalHoras + horas
			else begin
				if(codigo < ac^.dato.codigo) then
					cargarAcumulado(ac^.HI, codigo, horas)
				else 
					cargarAcumulado(ac^.HD, codigo, horas);
			end;
		end;
	end;
begin
	if(a <> nil) then begin
		cargarAcumulado(ac, a^.dato.codigo, a^.dato.horas);
		cargarNuevoArbol(a^.HI, ac);
		cargarNuevoArbol(a^.HD, ac);
	end;
end;

{--- INCISO G ---}
procedure cargarAcumuladoDos(a: arbol2; var nue: arbol_acu);
	function sumarHoras(l: lista): integer;
	begin
		if(l = nil) then
			sumarHoras:= 0
		else 
			sumarHoras:= l^.dato.horas + sumarHoras(l^.sig);
	end;
	
	procedure insertarElementoAcuDos(var a_acu: arbol_acu; codigo, horas: integer);
	begin
		if(a_acu = nil) then begin
			new(a_acu);
			a_acu^.dato.codigo:= codigo;
			a_acu^.dato.totalHoras:= horas;
			a^.HI:= nil;
			a^.HD:= nil;
		end
		else begin
			if(codigo < a_acu^.dato.codigo) then
				insertarElementoAcuDos(a_acu^.HI, codigo, horas)
			else
				insertarElementoAcuDos(a_acu^.HD, codigo, horas);
		end;
	end;
begin
	if(a <> nil) then begin
		insertarElementoAcuDos(nue, a^.dato.codigo, sumarHoras(a^.dato.info));
		cargarAcumuladoDos(a^.HI, nue);
		cargarAcumuladoDos(a^.HD, nue);
	end;
end;

{--- INCISO H ---}

procedure imprimirIncisoH(a: arbol_acu);
begin
	if(a<>nil) then begin
		imprimirIncisoH(a^.HI);
		writeln('Codigo: ', a^.dato.codigo,
				'| Total horas: ', a^.dato.totalHoras);
		imprimirIncisoH(a^.HD);
	end;
end;

{--- INCISO I ---}

function importeTotal(a: arbol1; cod1, cod2: integer): real;
begin
	if(a = nil) then importeTotal:= 0
	else begin
		if(a^.dato.codigo >= cod1) and (a^.dato.codigo <= cod2) then
			importeTotal:= a^.dato.importe + importeTotal(a^.HI, cod1, cod2) + importeTotal(a^.HD, cod1, cod2)
		else begin
			if(a^.dato.codigo < cod1) then
				importeTotal:= importeTotal(a^.HD, cod1, cod2)
			else
				importeTotal:= importeTotal(a^.HI, cod1, cod2);
		end;
	end;
end;

{--- INCISO J ---}
function sumarImporte(l: lista): real;
begin
	if(l = nil) then
		sumarImporte:= 0
	else 
		sumarImporte:= l^.dato.importe + sumarImporte(l^.sig);
end;

function importeTotalDos(a: arbol2; cod1, cod2: integer): real;
begin
	if(a = nil) then importeTotalDos:= 0
	else begin
		if(a^.dato.codigo >= cod1) and (a^.dato.codigo <= cod2) then
			importeTotalDos:= sumarImporte(a^.dato.info) + importeTotalDos(a^.HI, cod1, cod2) + importeTotalDos(a^.HD, cod1, cod2)
		else begin
			if(a^.dato.codigo < cod1) then
				importeTotalDos:= importeTotalDos(a^.HD,cod1, cod2)
			else 
				importeTotalDos:= importeTotalDos(a^.HI, cod1, cod2);
		end;
	end;
end;

var
	a: arbol1;
	a2: arbol2;
	num, cli, cod1, cod2: integer;
	acu1: arbol_acumulado;
	acu2: arbol_acu;

BEGIN
	randomize;
	a:= nil;
	a2:= nil;
	acu1:= nil;
	acu2:= nil;
	cargarArboles(a, a2);
	writeln('Codigo maximo de bicicleta, arbol 1: ', codigoMaximo(a));
	writeln('Codigo maximo de bicicleta, arbol 2: ', codigoMinimo(a2));
	writeln;
	writeln('Ingrese un numero:');
	readln(num);
	writeln('Cantidad de alquileres realizados por el cliente ', num, ' : ',contadorAlquileres(a, num));
	writeln;
	writeln('Ingrese un numero de cliente:');
	readln(cli);
	writeln('Cantidad de alquileres por el cliente: ', contadorAlquileresArbolDos(a2, cli));
	cargarNuevoArbol(a, acu1);
	cargarAcumuladoDos(a2, acu2);
	imprimirIncisoH(acu2);
	writeln('Ingrese un codigo');
	readln(cod1);
	writeln('Ingrese otro codigo (mayor al anterior):');
	readln(cod2);
	writeln('El importe total entre ambos codigos, en el arbol 1, es de ', importeTotal(a, cod1, cod2):0:2);
	writeln('El importe total entre ambos codigos, en el arbol 2, es de ', importeTotalDos(a2, cod1, cod2):0:2);
END.


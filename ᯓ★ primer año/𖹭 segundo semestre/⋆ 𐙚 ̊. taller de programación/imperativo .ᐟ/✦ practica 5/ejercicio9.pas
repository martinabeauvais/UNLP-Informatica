{Una biblioteca necesita implementar un programa para procesar la información de los
libros que administra. De cada libro se conoce: ISBN, código del autor y código de género
(de 1 a 15). En el programa se debe:

    a) Implementar un módulo que lea información de los libros y retorne una estructura de
datos eficiente para la búsqueda por código de autor que contenga código de autor y
una lista de todos sus libros. La lectura finaliza al ingresar un ISBN con el valor 0.

    b) Implementar un módulo que reciba la estructura generada en el inciso a), un código de
autor y un código de género. El módulo debe retornar una lista que contenga un código
de autor y la cantidad de libros para el código de género recibido, para cada autor cuyo
código sea superior al código de autor recibido.

    c) Realizar un módulo recursivo que reciba la estructura generada en inciso b) y retorne
cantidad y código de autor con mayor cantidad de libros.}

program ejercicio9;
type
	generos = 1..15;
	libro = record
		isbn: integer;
		codAutor: integer;
		codGen: generos;
	end;
	
	informacion = record
		isbn: integer;
		codGen: generos;
	end;
	
	lista = ^nodoL;
	nodoL = record
		dato: informacion;
		sig:lista;
	end;
	
	autor = record
		codigo: integer;
		info: lista;
	end;
	
	arbol = ^nodo;
	nodo = record
		dato: autor;
		HI: arbol;
		HD: arbol;
	end;
	
	autor_retorno = record
		codigo: integer;
		cantidad: integer;
	end;
	
	lista_retorno =^nodoR;
	nodoR = record
		dato: autor_retorno;
		sig: lista_retorno;
	end;
	
procedure cargarDatos(var a:arbol);
	procedure leerLibro(var li: libro);
	begin
		li.isbn:= random(50);
		if(li.isbn <> 0) then begin
			li.codAutor:= random(50)+1;
			li.codGen:= random(15)+1;
		end;
	end;
	
	procedure agregarAdelante(var l:lista; li: libro);
	var
		nue: lista;
	begin
		new(nue);
		nue^.dato.isbn:= li.isbn;
		nue^.dato.codGen:= li.codGen;
		nue^.sig:= l;
		l:= nue;
	end;
	
	procedure insertarElemento(var a:arbol; li: libro);
	begin
		if(a=nil) then begin
			new(a);
			a^.dato.codigo:= li.codAutor;
			a^.dato.info:= nil;
			agregarAdelante(a^.dato.info, li);
			a^.HI:=nil;
			a^.HD:= nil;
		end
		else begin
			if(li.codAutor = a^.dato.codigo) then
				agregarAdelante(a^.dato.info, li)
			else begin
				if(li.codAutor < a^.dato.codigo) then
					insertarElemento(a^.HI, li)
				else 
					insertarElemento(a^.HD, li);
			end;
		end;
	end;
var
	li: libro;
begin
	a:=nil;
	leerLibro(li);
	while(li.isbn <> 0) do begin
		insertarElemento(a, li);
		leerLibro(li);
	end;
end;

procedure imprimirLista(l:lista);
begin
	while(l <> nil) do begin
		writeln('ISBN: ', l^.dato.isbn,
				' | Genero: ', l^.dato.codGen);
		l:= l^.sig;
	end;
end;

procedure imprimirArbol(a: arbol);
begin
	if(a <> nil) then begin
		imprimirArbol(a^.HI);
		writeln('Codigo autor: ', a^.dato.codigo);
		imprimirLista(a^.dato.info);
		imprimirArbol(a^.HD);
	end;
end;

procedure IncisoB(a: arbol; codAu, codGen: integer; var lr: lista_retorno);

	function contador(l:lista; codGen: integer):integer;
	begin
		if(l = nil) then contador:= 0
		else begin
			if(codGen = l^.dato.codGen) then 
				contador:= 1 + contador(l^.sig, codGen)
			else
				contador:= contador(l^.sig, codGen);
		end;
	end;

	procedure agregarALista(var l:lista_retorno; num: integer; cant: integer);
	var
		nue: lista_retorno;
	begin
		new(nue);
		nue^.dato.codigo:= num;
		nue^.dato.cantidad:= cant;
		nue^.sig:=l;
		l:= nue;
	end;
begin
	if(a <> nil) then  begin
		if(a^.dato.codigo > codAu) then begin
			agregarALista(lr,a^.dato.codigo, contador(a^.dato.info, codGen));
			IncisoB(a^.HI, codAu, codGen, lr);
			IncisoB(a^.HD, codAu, codGen, lr);
		end
		else
			IncisoB(a^.HD, codAu, codGen, lr);
	end;
end;

procedure imprimirLR(lr: lista_retorno);
begin
	while(lr <> nil) do begin
		writeln('Autor: ', lr^.dato.codigo,
				' | Cantidad de libros: ', lr^.dato.cantidad);
		lr:=lr^.sig;
	end;
end;

procedure IncisoC(lr: lista_retorno; var max, maxA:integer);
begin
	if(lr <> nil) then begin
		if(lr^.dato.cantidad > max) then begin
			max:= lr^.dato.cantidad;
			maxA:= lr^.dato.codigo;
		end;
		IncisoC(lr^.sig, max, maxA);
	end;
end;

var	
	a: arbol;
	lr: lista_retorno;
	codAu, codGen, max, maxA: integer;
BEGIN
	randomize;
	lr:= nil;
	cargarDatos(a);
	imprimirArbol(a);
	writeln;
	writeln('Ingrese un autor');
	readln(codAu);
	writeln;
	writeln('Ingrese un genero');
	readln(codGen);
	writeln;
	IncisoB(a, codAu, codGen,lr);
	if(lr = nil) then 
		writeln('La lista se encuentra vacia')
	else 
		imprimirLR(lr);
	writeln;
	max:= -1;
	maxA:= -1;
	IncisoC(lr, max, maxA);
	writeln('El autor ', maxA, ' es el tiene mas libros de entre todos, con un total de ', max, ' libros.');
END.
{La Feria del Libro necesita implementar un programa para obtener estadísticas sobre los
libros presentados. El programa debe contener los siguientes módulos:

    a) Un módulo que lea información de los libros. De cada libro se conoce: ISBN, código del
autor y código del género (1: literario, 2: filosofía, 3: biología, 4: arte, 5: computación,
6: medicina, 7: ingeniería) . La lectura finaliza con el valor 0 para el ISBN (se sugiere
utilizar el módulo para leer un libro que se especifica más abajo).
    
    Se debe retornar dos estructuras de datos:

        i) Un árbol binario de búsqueda ordenado por código de autor. Para cada código
de autor debe almacenarse la cantidad de libros correspondientes al código.
        ii) Un vector que almacena para cada género, el código del género y la cantidad
de libros del género.

    b) Implementar un módulo que reciba el vector generado en el inciso a) y lo ordene por
cantidad de libros de mayor a menor.

    c) Implementar un módulo que retorne el nombre de género con mayor cantidad
cantidad de libros.

    d) Implementar un módulo que reciba el árbol generado en el inciso a) y dos códigos de
autores. El módulo debe retornar la cantidad total de libros correspondientes a los
códigos de autores entre los dos códigos ingresados (incluidos ambos).}

program ejercicio4;
type
	subGenero = 1..7;
	libro = record
		isbn: integer;
		codAutor: integer;
		genero: subGenero;
	end;
	
	autor_lista = record
		isbn: integer;
		genero: subGenero;
	end;
	
	lista = ^nodoL;
	nodoL = record
		dato: autor_lista;
		sig: lista;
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
	genero_vector = record
		codigo: integer;
		cantidad: integer;
	end;
	vector = array[subGenero] of genero_vector;

var
	v: array[subGenero] of string = ('literatura', 'filosofia', 'biologia', 'arte', 'computacion', 'medicina', 'ingenieria');
	

procedure cargarDatos(var a: arbol; var v: vector);

	procedure leerLibro(var l: libro);
	begin
		l.isbn:= random(1000);
		if(l.isbn <> 0) then begin
			l.codAutor:= random(300) + 100;
			l.genero:= random(7) + 1;
		end;
	end;

	procedure agregarAdelante(var l: lista; li: libro);
	var
		nue: lista;
	begin
		new(nue);
		nue^.dato.isbn:= li.isbn;
		nue^.dato.genero:= li.genero;
		nue^.sig:= l;
		l:= nue;
	end;

	procedure insertarElemento(var a:arbol; l: libro);
	begin
		if(a = nil) then begin
			new(a);
			a^.dato.codigo:= l.codAutor;
			a^.dato.info:= nil;
			agregarAdelante(a^.dato.info, l);
			a^.HI:= nil;
			a^.HD:= nil;
		end
		else begin
			if(l.codAutor = a^.dato.codigo) then 
				agregarAdelante(a^.dato.info, l)
			else begin
				if(l.codAutor < a^.dato.codigo) then
					insertarElemento(a^.HI, l)
				else 
					insertarElemento(a^.HD, l);
			end;
		end;
	end;

	procedure inicializar(var vec: vector);
	var
		i: integer;
	begin
		for i:= 1 to 7 do begin
			vec[i].codigo:= i;
			vec[i].cantidad:= 0;
		end;
	end;
var
	l: libro;
begin
	leerLibro(l);
	inicializar(v);
	while(l.isbn <> 0) do begin
		insertarElemento(a, l);
		v[l.genero].cantidad:= v[l.genero].cantidad + 1;
		leerLibro(l);
	end;
end;

procedure imprimirLista(l: lista);
begin
	while(l <> nil) do begin
		writeln('ISBN: ', l^.dato.isbn,
				'| Genero: ', l^.dato.genero);
		l:= l^.sig;
	end;
end;
procedure imprimirArbol(a: arbol);
begin
	if(a <> nil) then begin
		imprimirArbol(a^.HI);
		writeln('Autor: ', a^.dato.codigo);
		imprimirLista(a^.dato.info);
		imprimirArbol(a^.HD);
	end;
end;

//INCISO B

procedure ordenar(var v: vector);
var
	j, pos, i: integer;
	item: genero_vector;
begin
	for i:= 1 to 7-1 do begin
		pos:= i;
		for j:= (i+1) to 7 do 
			if(v[j].cantidad > v[pos].cantidad) then pos:= j;
		item:= v[pos];
		v[pos]:= v[i];
		v[i]:=item;
	end;
end;

procedure imprimirVector(v: vector);
var
	i: integer;
begin
	for i:= 1 to 7 do begin
		writeln('Codigo: ', v[i].codigo,
				' | Cantidad: ', v[i].cantidad);
	end;
end;

//INCISO C
function GeneroConMayorCantidad(v_gen:vector): string;
var
	maximo: subGenero;
begin
	maximo:= v_gen[1].codigo;
	GeneroConMayorCantidad:= v[maximo];
end;

//INCISO D 
function EntreDosAutores(a: arbol; cod1, cod2: integer): integer;
	function contador(l: lista): integer;
	begin
		if(l = nil) then contador:=0
		else 
			contador:= 1 + contador(l^.sig);
	end;
begin
	if(a = nil) then EntreDosAutores:= 0
	else begin
		if(a^.dato.codigo >= cod1) and (a^.dato.codigo <= cod2) then
			EntreDosAutores:= contador(a^.dato.info) + EntreDosAutores(a^.HI, cod1, cod2) + EntreDosAutores(a^.HD, cod1, cod2)
		else begin
			if(a^.dato.codigo >= cod1) then
				EntreDosAutores:= EntreDosAutores(a^.HI, cod1, cod2);
			if(a^.dato.codigo <= cod2) then
				EntreDosAutores:= EntreDosAutores(a^.HD, cod1, cod2);
		end;
	end;
end;

var
	a: arbol;
	vec: vector;
	cod1, cod2: integer;
BEGIN
	randomize; 
	a:= nil;
	cargarDatos(a,vec); //INCISO A
	imprimirArbol(a);
	ordenar(vec); //INCISO B
	imprimirVector(vec);
	writeln;
	writeln('El genero con mayor cantidad de libros es ', GeneroConMayorCantidad(vec)); //INCISO C
	writeln;
	writeln('Ingrese un codigo de autor');
	readln(cod1);
	writeln('Ingrese un codigo de autor (mayor al anterior)');
	readln(cod2);
	writeln('Cantidad de libros entre ambos autores: ', EntreDosAutores(a, cod1, cod2)); //INCISO D
END.


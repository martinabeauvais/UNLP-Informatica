{Una librería requiere el procesamiento de la información de sus productos. De cada 
producto se conoce el código del producto, código de rubro (del 1 al 6) y precio.  
Implementar un programa que invoque a módulos para cada uno de los siguientes 
puntos: 

    a. Lea los datos de los productos y los almacene ordenados por código de 
producto y agrupados por rubro, en una estructura de datos adecuada. El 
ingreso de los productos finaliza cuando se lee el precio -1. 

    b. Una vez almacenados, muestre los códigos de los productos pertenecientes a 
cada rubro.

    c. Genere un vector (de a lo sumo 20 elementos) con los productos del rubro 3. 
Considerar que puede haber más o menos de 20 productos del rubro 3. Si la 
cantidad de productos del rubro 3 es mayor a 20, se debe almacenar los 
primeros 20 que están en la lista e ignore el resto. 

    d. Ordenar, por precio, los elementos del vector generado en c) utilizando el 
método visto en la teoría. 

    e. Muestre los precios del vector resultante del punto d). 

    f. Calcule el promedio de los precios del vector resultante del punto d). }

program ejercicio4;
const
	dimF = 20;
type
	rango = 1..6;
	producto = record
		cod: integer;
		rubro: rango;
		precio: real;
	end;
	
	prodRango = record
		cod: integer;
		precio: real;
	end;
	
	lista = ^nodo;
	nodo = record
		dato: producto;
		sig: lista;
	end; 
	
	
	vector = array[rango] of lista;
	vector2 = array[1..dimF] of prodRango;
	
{--- INCISO A ----}
procedure inicializarVector(var v: vector);
var
	i:integer;
begin
	for i:=1 to 6 do 
		v[i]:= nil;
end;
	
procedure cargarVector(var v: vector);
	procedure leerProducto(var p: producto);
	begin
		p.precio:= random(100)-1;
		if(p.precio <> -1) then begin
			p.cod:= random(100) +1;
			p.rubro:= random(6) + 1;
		end;
	end;

	procedure insertarOrdenado(var l: lista; p: producto);
	var
		nue, act, ant: lista;
	begin
		new(nue);
		nue^.dato:= p;
		
		act:= l;
		ant:=nil;
		
		while(act <> nil) and (act^.dato.cod < p.cod) do begin
			ant:= act;
			act:= act^.sig;
		end;

		if(ant = nil) then
			l:= nue
		else
			ant^.sig:= nue;
		nue^.sig:= act;
	end;
var
	p: producto;
begin
	leerProducto(p);
	while(p.precio <> -1) do begin
		insertarOrdenado(v[p.rubro], p);
		leerProducto(p);
	end;
end;

{--- INCISO B ---}

procedure imprimirLista(l: lista);
begin
	while(l <> nil) do begin
		writeln('CODIGO PRODUCTO', ' ', l^.dato.cod);
		l:= l^.sig;
	end;
end;

procedure imprimirVector(v: vector);
var
	i: integer;
begin
	for i:= 1 to 6 do begin
		writeln('-----------------------------');
		writeln('RUBRO', ' ', i);
		writeln;
		imprimirLista(v[i]);
	end;
end;

{--- INCISO C ---}
procedure cargarVectorRUBRO3(l: lista; var v: vector2; var dimL: integer);
begin
	dimL:= 0; 
	while(l<>nil) and (dimL < dimF) do begin
		dimL:= dimL + 1;
		v[dimL].cod:= l^.dato.cod;
		v[diml].precio:= l^.dato.precio;
		l:= l^.sig;
	end;
end; 


{--- INCISO D ---}
procedure seleccion(var v: vector2; dimL: integer);
var
	i, j, pos: integer;
	item: prodRango;
begin
	for i:=1 to dimL-1 do begin
		pos:= i;
		for j:= (i+1) to dimL do 
			if(v[j].precio < v[pos].precio) then pos:= j;
		item:= v[pos];
		v[pos]:= v[i];
		v[i]:= item;
	end;
end;

{--- INCISO E ---}
procedure imprimirVector2(v: vector2; dimL: integer);
var
	i: integer;
begin
	for i:= 1 to dimL do 
		writeln('PRECIO PRODCUTO', ' ', v[i].precio);
end;

{--- INCISO F ---}
function promedio(v: vector2; dimL: integer): real;
var
	i: integer;
	cant: real;
begin
	cant:= 0;
	if(dimL <> 0) then begin
		for i:=1 to dimL do 
			cant:= cant + v[i].precio;
	end;
		
	promedio:= cant/dimL;
end;

var
	v: vector;
	v2: vector2;
	dimL: integer;
	prom: real;

BEGIN
	{--- INCISO A ---}
	randomize;
	inicializarVector(v);
	cargarVector(v);
	
	{--- INCISO B ---}
	imprimirVector(v);
	
	{--- INCISO C ---}
	cargarVectorRUBRO3(v[3], v2, dimL);
	
	{--- INCISO D ---}
	seleccion(v2, dimL);
	
	{--- INCISO E ---}
	imprimirVector2(v2, dimL);
	
	{--- INCISO F ---}
	prom:=promedio(v2, dimL);
	writeln('EL PROMEDIO TOTAL ES:', ' ', prom);
END.


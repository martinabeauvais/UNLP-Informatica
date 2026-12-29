{La Feria del Artesano necesita implementar un programa para obtener estadísticas sobre
las artesanías presentadas. En el programa se pide:

    a) Implementar un módulo que lea información de las artesanías. De cada artesanía se
conoce: código de identificación de la artesanía, DNI del artesano y nombre del
material base. La lectura finaliza con el valor 0 para el DNI. Este módulo debe retornar
dos estructuras de datos:

        i) Un árbol binario de búsqueda ordenado por el DNI del artesano. Para cada DNI del
artesano debe almacenarse la cantidad de artesanías correspondientes.

        ii) Una lista que almacene en cada nodo el nombre del material base y la cantidad
total de artesanías de ese material.

    b) Implementar un módulo que reciba el árbol generado en el inciso a)i), y un DNI. El
módulo debe retornar la cantidad de artesanos con DNI menor al DNI ingresado.

    c) Implementar un módulo recursivo que reciba la lista generada en el inciso a)ii) y
retorne el nombre de material base con mayor cantidad de artesanías.}

program ejercicio5;
type
	rango_material = 1..5;
	artesania = record
		codigo: integer;
		dni: integer;
		materialBase: string;
	end;
	
	material = record
		nombre: string;
		cantidad: integer;
	end;
	
	lista =^nodoL;
	nodoL = record
		dato: material;
		sig: lista;
	end;
	
	artesano = record
		dni: integer;
		cantidad: integer;
	end;
	
	arbol = ^nodo;
	nodo = record
		dato: artesano;
		HI: arbol;
		HD: arbol;
	end;
	
	
procedure cargarDatos(var a: arbol; var l: lista);	
	procedure leerArtesania(var a: artesania);
	var
		v: array[rango_material] of string = ('arcilla', 'lana', 'cemento', 'pintura', 'papel');
	begin
		a.dni:= random(50);
		if(a.dni <> 0) then begin
			a.codigo:= random(50) + 1;
			a.materialBase:= v[random(5)+1];
		end;
	end;
	
	procedure insertarElemento(var a: arbol; ar: artesania);
	begin
		if(a = nil) then begin
			new(a);
			a^.dato.dni:= ar.dni;
			a^.dato.cantidad:= 1;
			a^.HI:= nil;
			a^.HD:= nil;
		end
		else begin
			if(ar.dni = a^.dato.dni) then
				a^.dato.cantidad:= a^.dato.cantidad + 1
			else begin
				if(ar.dni < a^.dato.dni) then
					insertarElemento(a^.HI, ar)
				else 
					insertarElemento(a^.HD, ar);
			end;
		end;
	end;
	
	procedure agregarALista(var l:lista; ar: artesania);
	begin
		if(l = nil) then begin
			new(l);
			l^.dato.nombre:= ar.materialBase;
			l^.dato.cantidad:= 1;
			l^.sig:= nil;
		end
		else begin
			if(ar.materialBase = l^.dato.nombre) then
				l^.dato.cantidad:= l^.dato.cantidad + 1
			else 
				agregarALista(l^.sig, ar);
		end;
	end;
var
	ar: artesania;
begin
	leerArtesania(ar);
	while(ar.dni <> 0) do begin
		insertarElemento(a, ar);
		agregarALista(l, ar);
		leerArtesania(ar);
	end;
end;

procedure imprimirArbol(a: arbol);
begin
	if(a <> nil) then begin
		imprimirArbol(a^.HI);
		writeln('DNI: ', a^.dato.dni,
				' | Cantidad de artesanias: ', a^.dato.cantidad);
		imprimirArbol(a^.HD);
	end;
end;

procedure imprimirLista(l: lista);
begin
	while(l<>nil) do begin
		writeln('Material base: ', l^.dato.nombre,
				'| Cantidad: ', l^.dato.cantidad);
		l:= l^.sig;
	end;
end;

function IncisoB(a: arbol; num: integer): integer;
begin
	if(a = nil) then IncisoB:= 0
	else begin
		if(a^.dato.dni < num) then 
			IncisoB:=  1 + IncisoB(a^.HI, num) + IncisoB(a^.HD, num)
		else  
			IncisoB:= IncisoB(a^.HI, num)
	end;
end;

function IncisoC(l: lista; maxN: string; maxC: integer): string;
begin
	if(l = nil) then IncisoC:= maxN
	else begin
		if(l^.dato.cantidad > maxC) then
			IncisoC:= IncisoC(l^.sig, l^.dato.nombre, l^.dato.cantidad)
		else 
			IncisoC:= IncisoC(l^.sig, maxN, maxC);
	end;
end;

var
	a:arbol;
	l: lista;
	num: integer;
	max:string;

BEGIN
	randomize;
	a:= nil;
	l:= nil;
	cargarDatos(a, l); 
	imprimirArbol(a);
	writeln;
	imprimirLista(l);
	writeln;
	writeln('Ingrese un dni');
	readln(num);
	writeln('Cantidad de artesanos con DNI menor a ', num, ' : ', IncisoB(a, num));
	max:= IncisoC(l, '', -1);
	writeln('Material base con mayor cantidad de artesanias: ', max);
END.


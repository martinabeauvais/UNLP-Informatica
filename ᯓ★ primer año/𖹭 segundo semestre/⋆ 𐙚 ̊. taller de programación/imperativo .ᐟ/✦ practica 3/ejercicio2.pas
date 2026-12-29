{Escribir un programa que:

    a. Implemente un módulo que genere aleatoriamente información de ventas de un comercio.
Para cada venta generar código de producto (entre 1 y 100), fecha (dia, mes, año) y cantidad de
unidades vendidas. Finalizar con el código de producto 0. Un producto puede estar en más de
una venta. Se pide:
        i. Generar y retornar un árbol binario de búsqueda de ventas ordenado por código de
        producto. Los códigos repetidos van a la derecha.

        ii. Generar y retornar otro árbol binario de búsqueda de productos vendidos ordenado por
        código de producto. Cada nodo del árbol debe contener el código de producto y la
        cantidad total de unidades vendidas.

        iii. Generar y retornar otro árbol binario de búsqueda de productos vendidos ordenado por
        código de producto. Cada nodo del árbol debe contener el código de producto y la lista de
        las ventas realizadas del producto. Nota: No repetir información!!!

        Nota: El módulo debe retornar TRES árboles.

    b. Implemente un módulo que reciba el árbol generado en i. y una fecha (día, mes y año) y
    retorne la cantidad total de productos vendidos en la fecha recibida.

    c. Implemente un módulo que reciba el árbol generado en ii. y retorne el código de producto
    con mayor cantidad total de unidades vendidas.

    d. Implemente un módulo que reciba el árbol generado en iii. y retorne el código de producto
    con mayor cantidad de ventas.
}

program ejercicio2;
type
	rangoProducto = 0..100;

{--- i. Arbol 1: árbol binario de búsqueda de ventas ordenado por código de producto. Los códigos repetidos van a la derecha ---}

	fecha = record
		dia: 1..31;
		mes: 1..12;
		anio: integer;
	end;
	
	venta = record
		codigo: rangoProducto;
		fec: fecha;
		cantidad: integer;
	end;
	
	arbol = ^nodo;
	nodo = record
		dato: venta;
		HI: arbol;
		HD: arbol;
	end;
	
{--- ii. Arbol 2: árbol binario de búsqueda de productos vendidos ordenado por 
código de producto. Cada nodo del árbol debe contener el código de producto y la 
cantidad total de unidades vendidas ---}

	prodVendidos = record 
		codigo: integer;
		cantidad: integer;
	end;
	
	arbol2 = ^nodo2;
	nodo2 = record
		dato: prodVendidos;
		HI: arbol2;
		HD: arbol2;
	end;
	
{--- iii. Arbol 3:  árbol binario de búsqueda de productos vendidos ordenado por 
código de producto. Cada nodo del árbol debe contener el código de producto y la lista de 
las ventas realizadas del producto ---}

	venta_realizada = record
		fec: fecha;
		cantidad: integer;
	end;

	lista = ^nodo3;
	nodo3 = record
		dato: venta_realizada;
		sig: lista;
	end;
	
	pLista = record
		codigo: integer;
		ventas: lista; 
	end;
	
	
	arbol3 = ^nodo_arbol;
	nodo_arbol = record
		dato: pLista;
		HI: arbol3;
		HD: arbol3;
	end;
	



{--- INCISO A ---}

procedure leerFecha(var f: fecha);
begin
	f.dia:= random(31) + 1;
	f.mes:= random(12) + 1;
	f.anio:= 2026 + random(1) ;
end;

procedure leerVenta(var v: venta);
var
	f: fecha;
begin
	v.codigo:= random(101);
	if(v.codigo <> 0) then begin
		leerFecha(f);
		v.fec:= f;
		v.cantidad:= random(99) + 1;
	end;
end;

procedure insertarElemento(var a: arbol; v: venta);
begin
	if(a = nil) then begin
		new(a);
		a^.dato:= v;
		a^.HI:= nil;
		a^.HD:= nil;
	end
	else begin
		if(v.codigo < a^.dato.codigo) then
			insertarElemento(a^.HI, v)
		else
			insertarElemento(a^.HD, v);
	end;
end;

procedure insertarElemento2 (var a: arbol2; cod: integer; cant: integer);
begin
	if(a = nil) then begin
		new(a);
		a^.dato.codigo := cod;
		a^.dato.cantidad:= cant;
		a^.HI:= nil;
		a^.HD:= nil;
	end
	else begin
		if(cod = a^.dato.codigo) then 
			a^.dato.cantidad:= a^.dato.cantidad + cant
		else begin
			if(cod  < a^.dato.codigo) then
				insertarElemento2(a^.HI, cod, cant)
			else
				insertarElemento2(a^.HD, cod, cant);
		end;
	end;
end;


procedure agregarAdelante(var l: lista; f: fecha; cant: integer);
var
	nue: lista;
begin
	new(nue);
	nue^.dato.fec:= f;
	nue^.dato.cantidad:= cant;
	nue^.sig:= l;
	l:= nue;
end;

procedure insertarElemento3(var a: arbol3; cod: integer; f: fecha; cant: integer);
begin
	if(a = nil) then begin
		new(a);
		a^.dato.codigo:= cod;
		a^.dato.ventas:= nil;
		agregarAdelante(a^.dato.ventas, f, cant);
		a^.HI:= nil;
		a^.HD:= nil;
	end
	else begin
		if(cod = a^.dato.codigo) then
			agregarAdelante(a^.dato.ventas, f, cant)
		else begin
			if(cod  < a^.dato.codigo) then
				insertarElemento3(a^.HI, cod, f, cant)
			else 
				insertarElemento3(a^.HD, cod, f, cant);
		end;
	end;
end;
procedure cargarVenta(var a: arbol; var a2: arbol2; var a3: arbol3);
var
	v: venta;
begin
	a:= nil;
	a2:= nil;
	a3:= nil;
	writeln;
	writeln ('----- Ingreso de ventas y armado del arboles ----->');
	writeln;
	leerVenta(v);
	while(v.codigo <> 0) do begin
		insertarElemento(a, v);
		insertarElemento2(a2, v.codigo, v.cantidad);
		insertarElemento3(a3, v.codigo, v.fec, v.cantidad);
		leerVenta(v);
	end;
end;

{--- INCISO B ---}
procedure informarTotal(a: arbol);
	function total(a: arbol; f: fecha): integer;
	begin
		if(a = nil) then total:= 0
		else begin
			if(a^.dato.fec.dia = f.dia) and (a^.dato.fec.mes = f.mes) and (a^.dato.fec.anio = f.anio) then 
				total:= a^.dato.cantidad + total(a^.HI, f) + total(a^.HD, f)
			else 
				total:= total(a^.HI, f) + total(a^.HD, f);
		end;
	end;
var
	cant: integer;
	f: fecha;
begin
	write('Ingrese el dia: '); readln(f.dia);
	write('Ingrese el mes: '); readln(f.mes);
	write('Ingrese el anio: '); readln(f.anio);
	cant:= total(a, f);
	writeln('Unidades vendidas en esa fecha:', ' ', cant);
end;

{--- INCISO C ---}

procedure informarMaximo(a: arbol2);
	procedure maximo(a: arbol2; var max: integer; var maxC: integer);
	begin
		if(a <> nil) then begin
			if(a^.dato.cantidad > max) then begin
				max:= a^.dato.cantidad;
				maxC:= a^.dato.codigo;
			end;
			maximo(a^.HI, max, maxC);
			maximo(a^.HD, max, maxC);
		end;
	end;
var
	maxCod, max: integer;
begin
	maxCod:= -1;
	max:= -9999;
	maximo(a, max, maxCod);
	writeln('El producto con mayor cantidad total de unidades vendidas:', maxCod);
end;


{--- INCISO D ---}

procedure informarMaximoVentas(a: arbol3);

	function contador(l:lista):integer;
	begin
		if(l = nil) then contador:= 0
		else 
			contador:= 1 + contador(l^.sig);
	end;
	
	procedure maxVentas(a: arbol3; var max: integer; var maxC: integer);
	var
		cant: integer;
	begin
		if(a <> nil) then begin
			cant:= contador(a^.dato.ventas);
			if(cant > max) then begin
				max:= cant;
				maxC:= a^.dato.codigo;
			end;
			maxVentas(a^.HI, max, maxC);
			maxVentas(a^.HD, max, maxC);
		end;
	end; 
var
	max, maxC: integer;
begin
	max:= -9999;
	maxC:= -1;
	maxVentas(a, max, maxC);
	writeln;
	writeln('El producto con mayor cantidad de ventas es:', maxC);
end;


procedure imprimirArbol1(a: arbol);
begin
	if(a <> nil) then begin
		imprimirArbol1(a^.HI);
		writeln('[VENTA] Cod:', a^.dato.codigo,
				'| Fecha:', a^.dato.fec.dia, '/', a^.dato.fec.mes, '/', a^.dato.fec.anio,
				'| Cantidad: ', a^.dato.cantidad);
		imprimirArbol1(a^.HD);
	end;
end;

procedure imprimirArbol2(a: arbol2);
begin
	if(a <> nil) then begin
		imprimirArbol2(a^.HI);
		writeln('Cod:', a^.dato.codigo,
				'| Cantidad vendidas: ', a^.dato.cantidad);
		imprimirArbol2(a^.HD);
	end;
end;

procedure imprimirLista(l: lista);
begin
	while(l <> nil) do begin
		writeln('| Fecha: ', l^.dato.fec.dia, '/', l^.dato.fec.mes, '/', l^.dato.fec.anio,
				'| Cantidad: ', l^.dato.cantidad);
		l:= l^.sig;
	end;
end;

procedure imprimirArbol3(a:arbol3);
begin
	if(a  <> nil) then begin
		imprimirArbol3(a^.HI);
		write('Codigo: ', a^.dato.codigo);
		imprimirLista(a^.dato.ventas);
		imprimirArbol3(a^.HD);
	end;
end;

var
	a: arbol;
	a2: arbol2;
	a3: arbol3;

BEGIN
	randomize;
	{--- INCISO A ---}
	cargarVenta(a, a2, a3);
	writeln('--- ARBOL 1 ---');
	imprimirArbol1(a);
	writeln;
	writeln('--- ARBOL 2 ---');
	imprimirArbol2(a2);
	writeln;
	writeln('--- ARBOL 3 ---');
	imprimirArbol3(a3);
	informarTotal(a);
	informarMaximo(a2);
	informarMaximoVentas(a3);
END.


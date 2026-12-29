{Un supermercado necesita implementar un programa para procesar la información de sus
ventas. De cada venta se conoce: DNI de cliente, código de sucursal (1..10), número de
factura y monto total de la venta. En el programa se debe:

    a) Implementar un módulo que lea información de las ventas. La lectura finaliza al
ingresar DNI de cliente igual a 0 y se debe retornar dos estructuras de datos:

        i) Una estructura de datos eficiente para la búsqueda por DNI de cliente. Para cada
DNI debe almacenarse una lista de todas sus compras (número de factura y monto
total).
        ii) Una estructura de datos que almacene la cantidad de ventas para cada sucursal.

    b) Implementar un módulo que reciba la estructura generada en el inciso a) i), un monto y
un DNI. El módulo debe retornar la cantidad de facturas cuyo monto es superior al
monto recibido para el DNI recibido.

    c) Implementar un módulo recursivo que reciba la estructura generada en inciso a) ii) y
retorne el código de sucursal con mayor cantidad de ventas.}

program ejercicio8;
const
	dimL= 10;
type 
	sucursales = 1..dimL;
	venta = record
		DNIcliente: integer;
		codSuc: sucursales;
		numFactura: integer;
		monto: real;
	end;
	
	informacion = record
		numFactura: integer;
		monto: real;
	end;
	
	lista = ^nodoL;
	nodoL = record
		dato: informacion;
		sig: lista;
	end;
	
	cliente = record
		dni: integer;
		info: lista;
	end;
	
	arbol =^nodo;
	nodo = record
		dato: cliente;
		HI: arbol;
		HD: arbol;
	end;
	
	vector = array[sucursales] of integer;
	
	
procedure cargarDatos(var a:arbol; var vt:vector);	
	procedure leerVenta(var v: venta);
	begin
		v.DNIcliente:= random(50);
		if(v.DNIcliente <> 0) then begin
			v.codSuc:= random(10) +1;
			v.numFactura:= random(50) + 1;
			v.monto:= random(100)+1;
		end;
	end;
	
	procedure inicializar(var v:vector);
	var
		i: integer;
	begin
		for i:=1 to 10 do 
			v[i]:= 0;
	end;
	
	procedure agregarAdelante(var l:lista; v: venta);
	var
		nue: lista;
	begin
		new(nue);
		nue^.dato.numFactura:= v.numFactura;
		nue^.dato.monto:= v.monto;
		nue^.sig:= l;
		l:= nue;
	end;
	
	procedure insertarElemento(var a:arbol; v:venta);
	begin
		if(a=nil) then begin
			new(a);
			a^.dato.dni:= v.DNIcliente;
			a^.dato.info:= nil;
			agregarAdelante(a^.dato.info, v);
			a^.HI:= nil;
			a^.HD:= nil;
		end
		else begin
			if(v.DNIcliente = a^.dato.dni) then 
				agregarAdelante(a^.dato.info, v)
			else begin
				if(v.DNIcliente < a^.dato.dni) then 
					insertarElemento(a^.HI, v)
				else
					insertarElemento(a^.HD, v);
			end;
		end;
	end;
var
	ven: venta;
begin
	a:= nil;
	inicializar(vt);
	leerVenta(ven);
	while(ven.DNIcliente <> 0) do begin
		vt[ven.codSuc]:= vt[ven.codSuc] + 1;
		insertarElemento(a, ven);
		leerVenta(ven);
	end;
end;


procedure imprimirLista(l:lista);
begin
	while(l <> nil) do begin
		writeln('Numero de factura: ', l^.dato.numFactura,
				' | Monto: ', l^.dato.monto:0:2);
		l:=l^.sig;
	end;
end;

procedure imprimirArbol(a: arbol);
begin
	if(a <> nil) then begin
		imprimirArbol(a^.HI);
		writeln('Codigo cliente: ', a^.dato.dni);
		imprimirLista(a^.dato.info);
		imprimirArbol(a^.HD);
	end;
end;

procedure imprimirVector(vt: vector);
var
	i:integer;
begin
	for i:= 1 to 10 do begin
		writeln('Sucursal', i);
		writeln('Cantidad de ventas: ', vt[i]);
	end;
end;

function IncisoB(a:arbol; monto: real; dni: integer):integer;
	function contador(l:lista; monto: real):integer;
	begin
		if(l=nil) then contador:= 0
		else begin
			if(l^.dato.monto > monto) then 
				contador:= 1 + contador(l^.sig, monto)
			else
				contador:= contador(l^.sig, monto);
		end;
	end;
begin
	if(a = nil) then IncisoB:= 0
	else begin
		if(a^.dato.dni = dni) then
			IncisoB:= contador(a^.dato.info, monto)
		else begin
			if(dni < a^.dato.dni) then
				IncisoB:= IncisoB(a^.HI, monto, dni)
			else
				IncisoB:= IncisoB(a^.HD, monto, dni);
		end;
	end;
end;

procedure IncisoC(var vt:vector; dimL: integer; var max, maxV: integer);
begin
	if(dimL <> 0)then begin
		if(vt[dimL] > max) then begin
			max:= vt[dimL];
			maxV:= dimL;
		end;
		IncisoC(vt, dimL - 1, max, maxV);
	end;
end;

var
	a:arbol;
	vt: vector;
	monto: real;
	dni, maxV, max:integer;
BEGIN
	randomize;
	cargarDatos(a, vt);
	imprimirArbol(a);
	writeln;
	imprimirVector(vt);
	writeln;
	writeln('ingrese un dni');
	readln(dni);
	writeln('ingrese un monto');
	readln(monto);
	writeln;
	writeln('Cantidad de facturas cuyo monto es superior a ', monto:0:2, ' es ', IncisoB(a, monto, dni));
	max:= -1;
	maxV:= 0;
	IncisoC(vt, dimL, max ,maxV);
	writeln('La sucursal con mayor cantidad de ventas es ', maxV);
END.
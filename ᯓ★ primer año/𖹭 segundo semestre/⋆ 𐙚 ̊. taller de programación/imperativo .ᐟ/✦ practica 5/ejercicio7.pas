{Una empresa aérea necesita un programa para procesar los pasajes vendidos en el mes de
enero de 2026. De cada pasaje se conoce el código de vuelo, día del mes (1..31), DNI del
pasajero, código ciudad destino y monto del pasaje. En el programa se debe

    a) Implementar un módulo que lea pasajes, genere y retorne un árbol binario de
búsqueda por código de ciudad destino y que almacene una lista con los pasajes
(código de vuelo, día del mes, DNI del pasajero y monto del pasaje) correspondientes.
La lectura finaliza con dni 0.

    b) Implementar un módulo que reciba la estructura generada en el inciso a), dos códigos
de destino y un DNI. El módulo debe retornar la cantidad de vuelos que realizó el
pasajero con el DNI recibido cuyo código de destino está entre los dos códigos de
destino recibidos (no incluirlos).

    c) Implementar un módulo que reciba la estructura generada en el inciso a) y retornar el
monto total acumulado en cada día del mes.}

program ejercicio7;
type
	dias = 1..31;
	pasaje = record
		codigo: integer;
		dia: dias;
		dni: integer;
		codDestino: integer;
		monto: real;
	end;
	
	informacion = record
		codVue: integer;
		dia: dias;
		dni: integer;
		monto: real;
	end;
	
	lista = ^nodoL;
	nodoL = record
		dato: informacion;
		sig: lista;
	end;
	
	destino = record
		codigo: integer;
		info: lista;
	end;
	
	arbol = ^nodo;
	nodo = record
		dato: destino; 
		HI: arbol;
		HD: arbol;
	end;
	
	vector = array[dias] of real;
	
procedure cargarDatos(var a: arbol);
	
	procedure leerPasaje(var p: pasaje);
	begin
		p.dni:= random(50);
		if(p.dni <> 0) then begin
			p.codigo:= random(1000) + 1;
			p.dia:= random(31) + 1;
			p.codDestino:= random(500) + 1;
			p.monto:= random(1000) + 1;
		end;
	end;
	
	procedure agregarAdelante(var l: lista; p: pasaje);
	var	
		nue: lista;
	begin
		new(nue);
		nue^.dato.codVue:= p.codigo;
		nue^.dato.dia:= p.dia;
		nue^.dato.dni:= p.dni;
		nue^.dato.monto:= p.monto;
		nue^.sig:= l;
		l:= nue;
	end;
	
	procedure insertarElemento(var a: arbol; p: pasaje);
	begin
		if(a = nil) then begin
			new(a);
			a^.dato.codigo:= p.codDestino;
			a^.dato.info:= nil;
			agregarAdelante(a^.dato.info, p);
			a^.HI:= nil;
			a^.HD:= nil;
		end
		else begin
			if(p.codDestino = a^.dato.codigo) then 
				agregarAdelante(a^.dato.info, p)
			else begin
				if(p.codDestino < a^.dato.codigo) then
					insertarElemento(a^.HI, p)
				else
					insertarElemento(a^.HD, p);
			end;
		end;
	end;
var
	p: pasaje;
begin
	a:= nil;
	leerPasaje(p);
	while(p.dni <> 0) do begin
		insertarElemento(a, p);
		leerPasaje(p);
	end;
end;

function IncisoB(a: arbol; cod1, cod2: integer; dni: integer):integer;
	function contador(l: lista; dni: integer): integer;
	begin
		if(l = nil) then contador:= 0
		else begin
			if(dni = l^.dato.dni) then 
				contador:= 1 + contador(l^.sig, dni)
			else 
				contador:= contador(l^.sig, dni);
		end;
	end;
begin
	if(a = nil) then IncisoB:= 0
	else begin
		if(a^.dato.codigo > cod1) and (a^.dato.codigo < cod2) then 
			IncisoB:= contador(a^.dato.info, dni) + IncisoB(a^.HI, cod1, cod2, dni) +IncisoB(a^.HD, cod1, cod2, dni)
		else begin
			if(a^.dato.codigo > cod1) then 
				IncisoB:= IncisoB(a^.HI, cod1, cod2, dni)
			else 
				if(a^.dato.codigo < cod2) then
					IncisoB:= IncisoB(a^.HD, cod1, cod2, dni);
		end;
	end;
end;


procedure imprimirLista(l: lista);
begin
	while(l <> nil) do begin
		writeln('Codigo de vuelo: ', l^.dato.codVue,
				' | Dia: ', l^.dato.dia,
				' | DNI: ', l^.dato.dni,
				' | Monto: ', l^.dato.monto:0:2);
		l:= l^.sig;
	end;
end;

procedure imprimirArbol(a: arbol);
begin
	if(a  <> nil) then begin
		imprimirArbol(a^.HI);
		writeln;
		writeln('Codigo de ciudad destino: ', a^.dato.codigo);
		imprimirLista(a^.dato.info);
		imprimirArbol(a^.HD);
	end;
end;

procedure inicializar(var v: vector);
var
	i: integer;
begin
	for i:= 1 to 31 do 
		v[i]:= 0;
end;

procedure IncisoC(a: arbol; var v: vector);
	procedure contador(l: lista; var v: vector);
	begin
		if(l<> nil) then begin
			v[l^.dato.dia]:= v[l^.dato.dia] + l^.dato.monto;
			contador(l^.sig, v); 
		end;
	end;
begin
	if(a <> nil) then begin
		IncisoC(a^.HI, v);
		contador(a^.dato.info, v);
		IncisoC(a^.HD, v);
	end;
end;

procedure imprimirVector(v: vector);
var
	i: integer;
begin
	for i:= 1 to 31 do 
		writeln('Monto del dia ', i, ' : ', v[i]:0:2);
end;

var
	a:arbol;
	cod1, cod2, dni: integer;
	v:vector;
BEGIN
	randomize;
	inicializar(v);
	cargarDatos(a);
	imprimirArbol(a);
	writeln;
	writeln('Ingrese un codigo');
	readln(cod1);
	writeln;
	writeln('Ingrese otro codigo (mayor al anterior)');
	readln(cod2);
	writeln;
	writeln('Ingrese un dni');
	readln(dni);
	writeln('La cantidad de vuelos que realizo el pasajero ', dni, ' entre ambos codigos de destino: ', IncisoB(a, cod1, cod2, dni));
	writeln('El monto total para cada dia: ');
	IncisoC(a, v);
	writeln;
	writeln('Cantidad de ventas por dia: ');
	imprimirVector(v);
END.
{3. Implementar un programa que contenga:

    a. Un módulo que lea información de los préstamos de libros realizados por los socios de una
biblioteca y los almacene en una estructura de datos. De cada préstamo se lee: número de
socio (1 a 60), código de libro (200 a 230), fecha de préstamo y cantidad de días del préstamo.
La lectura de los préstamos finaliza con número de socio 0. La estructura generada debe ser
eficiente para la búsqueda por número de socio y, para cada socio, deben almacenarse en una
lista los préstamos de libros que realizó. Nota: No repetir información.

    b. Un módulo que reciba la estructura generada en el inciso a) y retorne la cantidad de socios
cuyo número de socio es múltiplo de 5.

    c. Un módulo que reciba la estructura generada en el inciso a) e informe, para cada socio, su
número de socio y la cantidad de préstamos de libros cuya duración fue menor o igual a 7 días.

    d. Un módulo que reciba la estructura generada en el inciso a) y un valor real que representa
una cantidad promedio de días. El módulo debe retornar los números de socio y el promedio
de días de préstamo de aquellos socios cuyo promedio supere el valor ingresado.}

program ejercicio3;
type
	rango_socio = 0..60;
	rango_libro = 200..230;
	
	fecha = record
		dia: 1..31;
		mes: 1..12;
		anio: integer;
	end;
	
	prestamo = record
		numero: rango_socio;
		codigo: rango_libro;
		fec: fecha;
		cantidad: integer;
	end;
	
	pLibro = record
		codigo: rango_libro;
		fec: fecha;
		cantidad: integer;
	end;
	
	lista = ^nodo_lista;
	nodo_lista = record
		dato: pLibro;
		sig: lista;
	end;

	socio = record
		numero: rango_socio;
		prestamos: lista;
	end;
	
	arbol = ^nodo;
	nodo = record
		dato: socio;
		HI: arbol;
		HD: arbol;
	end;
	
	info_retorno = record
		numero: rango_socio;
		promedio: real;
	end;
	
	lista_retorno = ^nodo_retorno;
	nodo_retorno = record
		dato:info_retorno;
		sig: lista_retorno;
	end;
	
procedure leerFecha(var f: fecha);
begin
	f.dia:= random(31)+1;
	f.mes:= random(12)+1;
	f.anio:= random(1) + 2026;
end;

procedure leerPrestamo(var p:prestamo);
var
	f: fecha;
begin
	p.numero:= random(61); 
	if(p.numero <> 0) then begin
		p.codigo:= random(230 - 200 + 1) + 200;
		leerFecha(f);
		p.fec:= f;
		p.cantidad= 1;
	end;
end;

procedure agregarAdelante(var l: lista; p: prestamo);
var
	nue: lista;
begin
	new(nue);
	nue^.dato.codigo:= p.codigo;
	nue^.dato.fec:= p.fec;
	nue^.dato.cantidad:= p.cantidad;
	nue^.sig:= l;
	l:= nue;
end;


procedure insertarElemento(var a: arbol; p:prestamo);
begin
	if(a = nil) then begin
		new(a);
		a^.dato.numero:= p.numero;
		a^.dato.prestamos:= nil;
		agregarAdelante(a^.dato.prestamos, p);
		a^.HI:= nil;
		a^.HD:= nil;
	end
	else begin
		if(p.numero = a^.dato.numero ) then
			agregarAdelante(a^.dato.prestamos, p)
		else begin
			if(p.numero < a^.dato.numero) then 
				insertarElemento(a^.HI, p)
			else
				insertarElemento(a^.HD, p);
		end;
	end;
end;

procedure cargarSocio(var a: arbol);
var
	p: prestamo;
begin
	a:= nil;
	leerPrestamo(p);
	while(p.numero <> 0) do begin
		insertarElemento(a,p);
		leerPrestamo(p);
	end;
end;

procedure imprimirLista(l: lista);
begin
	while(l <> nil) do begin
		writeln('| Codigo: ', l^.dato.codigo,
				'| Fecha: ', l^.dato.fec.dia, '/', l^.dato.fec.mes, '/', l^.dato.fec.anio,
				'| Cantidad: ', l^.dato.cantidad);
		l:=l^.sig;
	end;
end;

procedure imprimirArbol(a: arbol);
begin
	if(a <> nil) then begin
		imprimirArbol(a^.HI);
		writeln('Socio: ', a^.dato.numero);
		imprimirLista(a^.dato.prestamos);
		imprimirArbol(a^.HD);
	end;
end;

procedure informarSociosMultiplosde5(a: arbol);
	function multiplo(a: arbol): integer;
	begin
		if(a = nil) then multiplo:= 0
		else begin
			if(a^.dato.numero mod 5 = 0) then
				multiplo:= 1 + multiplo(a^.HI) + multiplo(a^.HD)
			else
				multiplo:= multiplo(a^.HI) + multiplo(a^.HD);
		end;
	end;
var
	cant: integer;
begin
	cant:= multiplo(a);
	writeln;
	writeln('Cantidad de socios, cuyo numero de socio es multiplo de 5: ', cant);
end;

procedure informarPrestamosMenorOIgualA7(a: arbol);
	function contador(l: lista): integer;
	begin
		if(l = nil) then contador:=0
		else begin
			if(l^.dato.cantidad <= 7) then
				contador:= 1 + contador(l^.sig)
			else
				contador:= contador(l^.sig);
		end;
	end;
	

begin
	if(a <> nil) then begin
		informarPrestamosMenorOIgualA7(a^.HI);
		writeln('Socio: ', a^.dato.numero,
				'| Cantidad de prestamos menor o igual a 7 dias: ', contador(a^.dato.prestamos));
		informarPrestamosMenorOIgualA7(a^.HD);
	end;
end;

procedure sociosSuperandoElPromedio(a: arbol; promedio: real; var l: lista_retorno);
	function contador(l:lista): integer;
	begin
		if(l = nil) then contador:= 0
		else 
			contador:= 1 + contador(l^.sig);
	end;
	
	function sumarDias(l: lista):integer;
	begin
		if(l = nil) then sumarDias:= 0
		else 
			sumarDias:= l^.dato.cantidad + sumarDias(l^.sig);
	end;

	procedure agregarAdelante(var l: lista_retorno; num: rango_socio; prom: real);
	var
		nue: lista_retorno;
	begin
		new(nue);
		nue^.dato.numero:= num;
		nue^.dato.promedio:= prom;
		nue^.sig:= l;
		l:= nue;
	end;
var
	cant, suma: integer;
	prom: real;
begin
	if(a<>nil) then begin
		sociosSuperandoElPromedio(a^.HI, promedio, l);
		cant:= contador(a^.dato.prestamos);
		if(cant > 0) then begin
			suma:= sumarDias(a^.dato.prestamos);
			prom:= suma/cant;
			if(prom > promedio) then 
				agregarAdelante(l, a^.dato.numero, prom);
		end;
		sociosSuperandoElPromedio(a^.HD, promedio, l);
	end;
end;

procedure imprimirRetorno(l:lista_retorno);
begin
	if(l<>nil) then begin
		writeln('Socio:', l^.dato.numero,
				'| Promedio: ', l^.dato.promedio:0:2);
		imprimirRetorno(l^.sig);
	end;
end;

var
	a:arbol;
	promedio: real;
	l: lista_retorno;

BEGIN
	randomize;
	writeln('--- CARGO ARBOL CON SUS SOCIOS ---');
	cargarSocio(a);
	imprimirArbol(a);
	informarSociosMultiplosde5(a);
	informarPrestamosMenorOIgualA7(a);
	l:= nil;
	writeln('Ingrese un promedio');
	readln(promedio);
	sociosSuperandoElPromedio(a, promedio, l);
	imprimirRetorno(l);
END.


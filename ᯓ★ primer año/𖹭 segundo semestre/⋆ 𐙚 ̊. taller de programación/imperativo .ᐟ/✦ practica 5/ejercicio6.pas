{Una empresa de logística necesita implementar un programa para procesar los envíos
realizados durante 2026. De cada envío se conoce el código del cliente, día, mes, código
postal de destino y peso del paquete. En el programa se debe:

    a) Implementar un módulo que lea los envíos, genere y retorne un árbol binario de
búsqueda ordenado por código postal, donde para cada código postal se almacenen la
cantidad de paquetes enviados por mes. La lectura finaliza con código de cliente 0.

    b) Implementar un módulo que reciba la estructura generada en el inciso a), un código
postal y un valor entero. El módulo debe retornar la cantidad de meses cuya cantidad
supere al valor entero recibido para el código postal recibido.

    c) Implementar un módulo que reciba la estructura generada en el inciso a), dos códigos
postales y retorne los códigos postales dentro de los dos códigos recibidos (incluirlos),
que tuvieron al menos un mes sin envíos.
}

program ejercicio6;
type
	dias= 1..31;
	meses=1..12;
	envio = record 
		codCli: integer;
		dia:dias;
		mes:meses;
		codPostal: integer;
		peso: real;
	end;
	
	vector = array[meses] of integer;
	
	enviosPostal = record
		codigo: integer;
		cantidad: vector;
	end;
	
	arbol = ^nodo;
	nodo = record
		dato: enviosPostal;
		HI: arbol;
		HD: arbol;
	end;
	
	
	lista =  ^nodoL;
	nodoL = record
		codigo: integer; 
		sig: lista;
	end;
	
	
procedure cargarArbol(var a: arbol);	
	procedure leerEnvio(var e: envio);
	begin
		e.codCli:= random(15000);
		if(e.codCli <> 0) then begin
			e.dia:= random(31) + 1;
			e.mes:= random(12) + 1;
			e.codPostal:= random(100) +1;
			e.peso:= random(40)+ 1;
		end;
	end;
	
	procedure inicializar(var v: vector);
	var
		i: integer;
	begin
		for i:= 1 to 12 do 
			v[i]:= 0;
	end;
	
	procedure insertarElemento(var a: arbol; e: envio);
	begin
		if(a = nil) then begin
			new(a);
			a^.dato.codigo:= e.codPostal;
			inicializar(a^.dato.cantidad);
			a^.dato.cantidad[e.mes]:= 1;
			a^.HI:= nil;
			a^.HD:= nil;
		end
		else begin
			if(e.codPostal = a^.dato.codigo) then
				a^.dato.cantidad[e.mes]:= a^.dato.cantidad[e.mes] + 1
			else begin
				if(e.codPostal < a^.dato.codigo) then
					insertarElemento(a^.HI, e)
				else
					insertarElemento(a^.HD, e);
			end;
		end;
	end;
var
	e: envio;
begin
	a:= nil;
	leerEnvio(e);
	while(e.codCli <> 0) do begin
		insertarElemento(a, e);
		leerEnvio(e);
	end;
end;

procedure imprimirVector(v: vector);
var
	i: integer;
begin
	for i:= 1 to 12 do 
		writeln('MES: ', i, ' TOTAL: ', v[i]);
end;

procedure imprimirArbol(a: arbol);
begin
	if(a <> nil) then begin
		imprimirArbol(a^.HI);
		writeln('Codigo postal: ', a^.dato.codigo);
		writeln('Cantidad: ');
		imprimirVector(a^.dato.cantidad);
		imprimirArbol(a^.HD);
	end;
end;


function IncisoB(a: arbol; codP, valor: integer): integer;
var
	suma, i: integer;
begin
	if(a = nil) then IncisoB:= 0
	else begin
		suma:= 0;
		if(a^.dato.codigo = codP) then begin
			for i:= 1 to 12 do begin
				if(a^.dato.cantidad[i] > valor) then 
					 suma:= suma + 1;
			end;
			IncisoB:= suma;
		end 
		else begin
			if(codP < a^.dato.codigo) then
				IncisoB:= IncisoB(a^.HI, codP, valor)
			else 
				IncisoB:= IncisoB(a^.HD, codP, valor);
		end;
	end;
end;

procedure agregarAdelante(var l: lista; cod: integer);
var
	nue: lista;
begin
	new(nue);
	nue^.codigo:= cod;
	nue^.sig:= l;
	l:= nue;
end;

function SinEnvios(v: vector): boolean;
var
	i: integer;
	ok: boolean;
begin
	ok:= false;
	i:= 1;
	while(i <= 12) and (not ok) do begin
		if(v[i] = 0) then ok:= true
		else 
			i:= i + 1;
	end;
	SinEnvios:= ok;
end;

procedure IncisoC(a: arbol; cod1, cod2: integer; var l: lista);
begin
	if(a <> nil) then begin
		if(a^.dato.codigo >= cod1) and (a^.dato.codigo <= cod2) then begin
			if(SinEnvios(a^.dato.cantidad)) then
				agregarAdelante(l, a^.dato.codigo);
			IncisoC(a^.HI, cod1, cod2, l);
			IncisoC(a^.HD, cod1, cod2, l);
		end
		else begin
			if(a^.dato.codigo >= cod1) then
				IncisoC(a^.HI, cod1, cod2, l)
			else begin
				if(a^.dato.codigo <= cod2) then
					IncisoC(a^.HD, cod1, cod2, l);
			end;
		end;
	end;
end;

procedure imprimirLista(l:lista);
begin
	while(l  <> nil) do begin
		writeln('Codigo: ', l^.codigo);
		l:= l^.sig;
	end;
end;

var
	a: arbol;
	codP, valor, cod1, cod2: integer;
	l: lista;
BEGIN
	randomize;
	l:= nil;
	cargarArbol(a);
	imprimirArbol(a);
	writeln('Ingrese un codigo postal: ');
	readln(codP);
	writeln;
	writeln('Ingrese un valor: ');
	readln(valor);
	writeln( 'Cantidad de meses que superan el valor ingresado: ', IncisoB(a, codP, valor));
	writeln;
	writeln('Ingrese un numero');
	readln(cod1);
	writeln;
	writeln('Ingrese un numero (mas grande al anterior)');
	readln(cod2);
	IncisoC(a, cod1, cod2, l);
	if(l = nil) then 
		writeln('La lista se encuentra vacia')
	else
		imprimirLista(l);
END.


{Un supermercado necesita implementar un programa para administrar las compras
realizadas por sus clientes durante el año 2025. De cada compra se lee el código de
cliente, día del mes (1..31), mes (1..12) y monto total gastado. La lectura finaliza cuando se
lee el cliente con código 0. En el programa se debe:

    a) Implementar un módulo que lea la información de las compras y retorne un árbol
binario de búsqueda ordenado por código de cliente. Para cada código de cliente, se
debe almacenar un vector con el monto total gastado por dicho cliente en cada mes del
año 2025.

    b) Realizar un módulo que reciba la estructura generada en el inciso a) y un código de
cliente, y retorne el mes con mayor gasto de dicho cliente.

    c) Realizar un módulo que reciba la estructura generada en el inciso a) y un número de
mes, y retorne la cantidad de clientes que no gastaron nada en dicho mes.}

program ejercicio10;
type
	dias = 1..31;
	meses = 1..12;
	compra = record
		codCli: integer;
		dia: dias;
		mes: meses;
		monto: real;
	end;
	
	vector = array[meses] of real;
	
	cliente = record
		codCli: integer;
		info: vector;
	end;
	
	arbol = ^nodo;
	nodo = record
		dato: cliente;
		HI: arbol;
		HD: arbol;
	end;
	
procedure cargarDatos(var a: arbol);	
	procedure leerCompra(var c: compra);
	begin
		c.codCli:= random(10);
		if(c.codCli <> 0) then begin
			c.dia:= random(31) +1;
			c.mes:= random(12)+1;
			c.monto:= random(1000)+1;
		end;
	end;
	
	procedure inicializar(var v: vector);
	var
		i:integer;
	begin
		for i:= 1 to 12 do 
			v[i]:= 0;
	end;
	
	procedure insertarElemento(var a: arbol; c: compra);
	begin
		if(a = nil) then begin
			new(a);
			a^.dato.codCli:= c.codCli;
			inicializar(a^.dato.info);
			a^.dato.info[c.mes]:=c.monto;
			a^.HI:= nil;
			a^.HD:= nil;
		end
		else begin
			if(c.codCli = a^.dato.codCli) then 
				a^.dato.info[c.mes]:= a^.dato.info[c.mes] + c.monto
			else begin
				if(c.codCli < a^.dato.codCli) then
					insertarElemento(a^.HI, c)
				else
					insertarElemento(a^.HD, c);
			end;
		end;
	end;
var
	c: compra;
begin
	a:=nil;
	leerCompra(c);
	while(c.codCli <> 0) do begin
		insertarElemento(a, c);
		leerCompra(c);
	end;
end;

procedure imprimirVector(v: vector);
var
	i: integer;
begin
	for i:= 1 to 12 do begin
		writeln('MES ', i, 
				' | Monto total: ', v[i]:0:2);
	end;
end;

procedure imprimirArbol(a: arbol);
begin
	if(a <> nil) then begin
		imprimirArbol(a^.HI);
		writeln;
		writeln('Codigo cliente: ', a^.dato.codCli);
		imprimirVector(a^.dato.info);
		imprimirArbol(a^.HD);
	end;
end;

function IncisoB(a: arbol; cod: integer): integer;

	procedure maximo(v: vector; var max: real; var mesM: integer);
	var
		i: integer;
	begin
		for i:= 1 to 12 do begin
			if(v[i] > max) then begin
				max:= v[i];
				mesM:= i;
			end;
		end;
	end;
var
	max: real;
	mes: integer;
begin
	if(a = nil) then IncisoB:= 0
	else begin
		max:= -1;
		mes:= 0;
		if(a^.dato.codCli = cod) then begin
			maximo(a^.dato.info, max, mes);
			IncisoB:= mes;
		end
		else begin
			if(cod < a^.dato.codCli) then 
				IncisoB:= IncisoB(a^.HI, cod)
			else 
				IncisoB:= IncisoB(a^.HD, cod);
		end;
	end;
end;	

procedure IncisoC(a: arbol; num: integer; var cant: integer);
begin
	if(a <> nil) then begin
		if(a^.dato.info[num] = 0) then 
			cant:= cant + 1;
		IncisoC(a^.HI, num, cant);
		IncisoC(a^.HD, num, cant);
	end;
end;
	
var
	a: arbol;
	cod, num, cant: integer;
BEGIN
	randomize;
	cargarDatos(a);
	imprimirArbol(a);
	writeln;
	writeln('Ingerse codigo de cliente');
	readln(cod);
	writeln('El mes con mayor gasto del cliente ', cod, ' es ', IncisoB(a, cod));
	writeln;
	writeln('Ingrese un mes');
	readln(num);
	cant:= 0;
	IncisoC(a, num, cant);
	writeln('Cantidad de clientes q no gastaron nada en el mes ', num, ' es ',cant);
END.
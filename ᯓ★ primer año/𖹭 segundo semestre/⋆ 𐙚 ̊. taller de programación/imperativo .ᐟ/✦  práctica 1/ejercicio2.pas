{El administrador de un edificio de oficinas cuenta, en papel, con la información del pago de las expensas
de dichas oficinas. Implementar un programa que invoque a módulos para cada uno de los siguientes puntos:

    a. Genere un vector, sin orden, con a lo sumo las 300 oficinas que administra. De cada oficina se ingresa
el código de identificación, DNI del propietario y valor de la expensa. La lectura finaliza cuand ose ingresa 
el código de identificación -1, el cual no se procesa.

    b. Ordene el vector aplicando el método de selección, por código de identificación de la oficina.}

program ejercicio2;
const
	dimF = 300;
type
	oficina = record
		codigoI: integer;
		dni: integer;
		expensa: integer;
	end;

	vector = array [1..dimF] of oficina;
	

procedure cargarVector(var v: vector; var dimL: integer);

	procedure leerVector(var o: oficina);
	begin
		o.codigoI:= random(100) - 1;
		if(o.codigoI <> -1) then begin
			o.dni:= random (100) + 1;
			o.expensa:= random(100);
		end;
	end;
	
var
	o: oficina;
begin
	dimL:=0;
	leerVector(o);
	while(o.codigoI <> -1) and (dimL  < dimF) do begin
		dimL:= dimL + 1;
		v[dimL]:= o;
		leerVector(o);
	end;
	
end;

procedure seleccion(var v:vector; dimL: integer);
var
	i, j, pos: integer;
	item: oficina;
begin
	for i:= 1 to (dimL - 1) do begin
		pos:= i;
		for j:=(i+1) to dimL do 
			if(v[j].codigoI < v[pos].codigoI) then pos:= j;
		item:= v[pos];
		v[pos]:= v[i];
		v[i]:= item;
	end;
end;

procedure imprimirVector(v: vector; dimL: integer);
var
	i: integer;
begin
	for i:= 1 to dimL do begin
		writeln('-------------------------------');
		write('CODIGO:', ' ', v[i].codigoI, '|');
		write('DNI:', ' ',v[i].dni,'|');
		writeln('EXPENSA:', ' ',v[i].expensa);
	end;
end;

var
	v: vector;
	dimL: integer;
BEGIN
	randomize;
	cargarVector(v, dimL);
	writeln;
	writeln('--- VECTOR SIN ORDENAR ----');
	imprimirVector(v, dimL);
	seleccion(v, dimL);
	writeln;
	writeln('--- VECTOR ORDENADO ----');
	writeln;
	imprimirVector(v, dimL);
END.


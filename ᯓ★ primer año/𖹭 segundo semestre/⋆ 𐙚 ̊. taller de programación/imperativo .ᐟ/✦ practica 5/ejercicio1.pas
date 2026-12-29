{El administrador de un edificio de oficinas tiene la información del pago de expensas.
Implementar un programa con:

    a) Un módulo que retorne un vector, sin orden, con a lo sumo las 300 oficinas. Se deben
cargar, para cada oficina, el código de identificación, DNI del propietario y valor de la
expensa. La lectura finaliza cuando llega el código de identificación 0.

    b) Un módulo que reciba el vector retornado en inciso a) y retorne dicho vector ordenado
por código de identificación de la oficina.

    c) Un módulo que realice una búsqueda dicotómica. Este módulo debe recibir el vector
generado en el inciso b) y un código de identificación de oficina. En caso de
encontrarlo, debe retornar la posición del vector donde se encuentra y en caso
contrario debe retornar 0. Luego el programa debe informar el DNI del propietario o un
cartel indicando que no se encontró la oficina.

    d) Un módulo recursivo que retorne el monto total acumulado de las expensas.}

program ejercicio1;
const
	dimF = 300;
type 
	indice = 0..dimF;
	oficina = record
		codigo: integer;
		dni: integer;
		valor: real;
	end;
	
	vector = array[1..dimF] of oficina;
	
procedure leerOficina(var o: oficina);
begin
	o.codigo:= random(301);
	if(o.codigo <> 0) then begin
		o.dni:= random(100)+1;
		o.valor:= random(100);
	end;
end;

procedure inicializar(var v: vector);
var
	i: integer;
begin
	for i:=1 to dimF do begin
		v[i].codigo:= 0;
		v[i].dni:= 0;
		v[i].valor:= 0;
	end;
end;

procedure cargarVector(var v: vector; var dimL: integer);
var
	o:oficina;
begin
	leerOficina(o);
	while(o.codigo <> 0) and (dimL < dimF) do begin
		dimL:= dimL + 1;
		v[dimL]:= o;
		leerOficina(o);
	end;
end;


procedure ordenarVector(var v: vector; dimL: integer);
var
	i, j, pos: integer;
	item: oficina;
begin
	for i:=1 to dimL-1 do begin
		pos:= i;
		for j:= (i+ 1) to dimL do 
			if(v[j].codigo < v[pos].codigo) then pos:= j;
		item:= v[pos];
		v[pos]:= v[i];
		v[i]:= item;
	end;
end;

procedure busquedaDicotomica(v: vector; ini, fin: indice; dato:integer; var pos: indice);
var
	medio: integer;
begin
	if(ini > fin) then 
		pos:= 0
	else begin
		medio:= (ini + fin) div 2;
		if(v[medio].codigo = dato) then
			pos:= medio
		else begin
			if(v[medio].codigo > dato) then 
				busquedaDicotomica(v, ini, medio - 1, dato, pos)
			else 
				busquedaDicotomica(v, medio + 1,fin, dato, pos);
		end;
	end;
end;


function montoTotal(v: vector; dimL: integer): real;
begin
	if (dimL = 0) then montoTotal:=0
	else begin
		montoTotal:= v[dimL].valor + montoTotal(v, dimL - 1);
	end;
end;


procedure imprimirVector(v: vector; dimL: integer);
var 
	i: integer;
begin
	for i:= 1 to dimL do
		writeln('Codigo de identificacion: ', v[i].codigo,
				'| DNI del propietario: ', v[i].dni,
				'| Valor de expensa: ', v[i].valor:0:2);
end;

var
	v: vector;
	dimL, num: integer;
	pos: indice;
BEGIN
	randomize;
	pos:= 0;
	dimL:= 0;
	inicializar(v);
	cargarVector(v, dimL); //INCISO A 
	imprimirVector(v, dimL);
	writeln;
	writeln('VECTOR ORDENADO:');
	writeln;
	ordenarVector(v, diml); //INCISO B
	imprimirVector(v, dimL);
	writeln;
	writeln('Ingrese un numero'); 
	readln(num);
	busquedaDicotomica(v, 1, dimL, num, pos); //INCISO C
	writeln;
	if(pos = 0) then 
		writeln('No se encontro el propietario de la oficina')
	else
		writeln('El propietario de la oficina es ', v[pos].dni);
	writeln('El monto total acumulado de las expensas es: ', montoTotal(v, dimL):0:2);
END.


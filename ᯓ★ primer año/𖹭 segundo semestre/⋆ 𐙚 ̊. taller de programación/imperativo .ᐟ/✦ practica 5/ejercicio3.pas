{PlayStation Store requiere procesar las compras realizadas por sus clientes durante el año
2025. Implementar un programa que implemente e invoque los siguientes módulos:

    a) Implementar un módulo que lea compras de videojuegos. De cada compra se lee
código del videojuego, código de cliente y mes. La lectura finaliza con el código de
cliente 0 (se sugiere utilizar el módulo para leer una compra, el cual se especifica más
abajo) y se debe retornar un árbol binario de búsqueda ordenado por código de
videojuego. En el árbol, para cada código de videojuego debe almacenarse una lista
con código de cliente y mes perteneciente a cada compra.

    b) Implementar un módulo que reciba el árbol generado en el inciso a) y un código de
videojuego. Este módulo debe retornar la lista de las compras de ese videojuego.

    c) Implementar un módulo recursivo que reciba la lista generada en el inciso b) y un mes.
El módulo debe retornar la cantidad de clientes que compraron en el mes ingresado.}

program ejercicio3;
type
	meses = 1..12;
	compra = record
		cod_vj: integer;
		cod_cli: integer;
		mes: meses;
	end;
	
	compra_vj = record
		cod_cli: integer;
		mes: meses;
	end;
	
	lista =^nodoL;
	nodoL = record
		dato: compra_vj;
		sig: lista;
	end;
	
	videojuego = record
		cod_vj: integer;
		info: lista;
	end;
	
	
	arbol = ^nodo;
	nodo = record
		dato: videojuego;
		HI: arbol;
		HD:arbol;
	end;
procedure cargarArbol(var a: arbol);
	
	procedure leerCompra(var c: compra);
	begin
		c.cod_cli:= random(200);
		if(c.cod_cli <> 0 ) then begin
			c.mes:= random(12) +1;
			c.cod_vj:= random(200) + 1000;
		end;
	end;	

	procedure agregarAdelante(var l:lista; c: compra);
	var
		nue: lista;
	begin
		new(nue);
		nue^.dato.cod_cli:= c.cod_cli;
		nue^.dato.mes:= c.mes;
		nue^.sig:= l;
		l:= nue;
	end;
	procedure insertarElemento(var a: arbol; c: compra);
	begin
		if(a = nil) then begin
			new(a);
			a^.dato.cod_vj:= c.cod_vj;
			a^.dato.info:= nil;
			agregarAdelante(a^.dato.info, c);
			a^.HI:= nil;
			a^.HD:= nil;
		end
		else begin
			if(c.cod_vj = a^.dato.cod_vj) then 
				agregarAdelante(a^.dato.info, c)
			else begin
				if(c.cod_vj < a^.dato.cod_vj) then
					insertarElemento(a^.HI, c)
				else 
					insertarElemento(a^.HD, c);
			end;
		end;
	end;
var
	c: compra;
begin
	leerCompra(c);
	while(c.cod_cli <> 0) do begin
		insertarElemento(a, c);
		leerCompra(c);
	end; 
end;

procedure imprimirLista(l:lista);
begin
	while(l <> nil) do begin
		writeln('Codigo cliente: ', l^.dato.cod_cli,
				' | Mes: ', l^.dato.mes);
		l:= l^.sig;
	end;
end;

procedure imprimirArbol(a: arbol);
begin
	if(a<>nil) then begin
		imprimirArbol(a^.HI);
		writeln('Codigo videojuego: ', a^.dato.cod_vj);
		imprimirLista(a^.dato.info);
		imprimirArbol(a^.HD);
	end;
end;

//INCISO B

function IncisoB(a: arbol; cod: integer): lista;
begin
	if(a = nil) then IncisoB:= nil
	else begin
		if(a^.dato.cod_vj = cod) then
			IncisoB:= a^.dato.info
		else begin
			if(cod < a^.dato.cod_vj) then
				IncisoB:= IncisoB(a^.HI,cod)
			else 
				IncisoB:= IncisoB(a^.HD, cod);
		end;
	end;
end;


//INCISO C

function contador(l: lista; mes: integer): integer;
begin
	if(l = nil) then contador:=0
	else begin
		if(mes = l^.dato.mes) then
			contador:= 1 + contador(l^.sig, mes)
		else 
			contador:= contador(l^.sig, mes);
	end;
end;



var
	a:arbol;
	mes, cod: integer;
	lis: lista;
	
BEGIN
	randomize;
	a:= nil;
	cargarArbol(a); //INCISO A
	imprimirArbol(a);
	writeln;
	writeln('Ingrese un codigo');
	readln(cod);
	lis:= IncisoB(a, cod);
	if(lis = nil) then writeln('No se encontraron compras')
	else imprimirLista(lis);
	writeln;
	writeln('Ingrese un mes');
	readln(mes);
	writeln('La cantidad de clientes que compraron en el mes ', mes, ' : ', contador(lis, mes));
END.

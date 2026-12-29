{a. Implemente un módulo CargarLista que cree una lista de enteros y le agregue valores
aleatorios entre 100 y 150, hasta que se genere el 120.

b. Implemente un módulo ImprimirLista que reciba una lista generada en a) e imprima todos
los valores de las posiciones impares de la lista en el mismo orden que están almacenados.

c. Implemente un módulo BuscarElemento que reciba la lista generada en a) y un valor entero
y retorne true si el valor se encuentra en la lista y false en caso contrario.

d. Invocar desde el programa principal a los módulos implementados para crear una lista, 
mostrar todos sus elementos y determinar si un valor leído por teclado se encuentra o no 
en la lista.}

program ProgramaListas;
type    
    lista = ^nodo;
    nodo = record  
        dato: integer;
        sig: lista;
    end;


{--- INCISO A ---}
procedure CargarLista(var l: lista);
var 
    num: integer;
    nue, ult: lista;
begin
    num:= random(150 - 100 + 1) + 100;
    while(num <> 120) do begin
        new(nue);
        nue^.dato:= num;
        nue^.sig:= nil;

        if(l = nil) then begin
            l:= nue;
            ult:= nue;
        end
        else begin
            ult^.sig:= nue;
            ult:= nue;
        end;
        num:= random(150 - 100 + 1) + 100;
    end;
end;

{--- INCISO B ---}

procedure ImprimirLista(l:lista);
begin
    while(l <> nil) do begin
        writeln('El número es', ' ', l^.dato);
        l:= l^.sig;
    end;
end;

{--- INCISO C ---}
function  BuscarElemento(l: lista; num: integer): boolean;
var 
    ok: boolean;
begin
    ok:= false;
    while(l <> nil) and (ok = false) do begin
        if(l^.dato = num) then  
            ok:= true
        else
            l:= l^.sig;
    end;

    BuscarElemento:= ok;
end;

{--- INCISO D ---}
var
    l: lista;
    num: integer;
    ok: boolean;
begin
    randomize;
    ok:= false;
    l:= nil;
    CargarLista(l);
    ImprimirLista(l);
    writeln('Ingrese un valor');
    readln(num);
    ok:= BuscarElemento(l, num);
    if(ok = true) then  
        writeln('Se encuentra en la lista')
    else    
        writeln('No se encuentra en la lista');
end.
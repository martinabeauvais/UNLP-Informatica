{a. Implemente un módulo CargarListaOrdenada que se cree una lsita de enteros y le agregue valores aleatorios entre el 100 y 150, hasta que se genere el 120. 
Los valores dentro de la lista deben quedar ordenados de menor a mayor.

b. Reutilice el módulo ImprimirLista que reciba una lista generada en a) e imprima todos los valores de la lsita en el mismo orden que están almacenados.

c. Implemente un módulo BuscarElementoOrdenado que reciba la lista generada en a) y un valor entero y retorne true si el valor se encuentra en la lista y false
en caso contrario.

d. Invocar desde el programa principal a los módulos implementados para crear una lista ordenada, mostrar todos sus elementos y determinar si un valor leído por teclado
se encuentra o no en la lista. }

program ProgramaListasOrdenadas;
type   
    lista = ^nodo;
    nodo = record   
        dato: integer;
        sig: lista;
    end;


{--- INCISO A ---}

procedure CargarListaOrdenada(var l: lista);
var 
    num: integer;
    nue, act, ant: lista;
begin
    num:= random(150 - 100 + 1) + 100;
    while(num <> 120) do begin
        new(nue);
        nue^.dato:= num;
        act:= l;
        ant:= nil;

        while(act <> nil) and (act^.dato < nue^.dato) do begin
            ant:= act;
            act:= act^.sig;
        end;

        if(ant = nil) then begin
            nue^.sig := l;
            l:= nue;
        end
        else begin
            nue^.sig:= act;
            ant^.sig:= nue;
        end;
        num:= random(150 - 100 + 1) + 100;
    end;
end;

{--- INCISO B ---}
procedure ImprimirLista(l: lista);
begin
    while(l <> nil) do begin
        writeln('Número:', ' ', l^.dato);
        l:= l^.sig;
    end;
end;

{--- INCISO C ---}
function BuscarElementoOrdenado(l:lista; num: integer): boolean;
var 
    ok: boolean;
begin
    ok:= false;
    while(l <> nil) and (not ok) and (l^.dato <= num) do begin
        if(l^.dato = num) then 
            ok:= true
        else
            l:= l^.sig;
    end;
    BuscarElementoOrdenado:= ok;
end;

{--- INCISO D ---}
var
    l: lista;
    num: integer;
    ok: boolean;
begin
    randomize;
    l:= nil;
    ok:= false;
    CargarListaOrdenada(l);
    ImprimirLista(l);
    writeln('Ingrese un número');
    readln(num);
    ok:= BuscarElementoOrdenado(l, num);
    if(ok) then 
        writeln('Se encontró')
    else
        writeln('No se encontró');
end.
-- Pacote genérico para listas em Ada
generic
    type Item_Type is private;
package e4dc75b2c591e29a is

    -- Tipo para representar a lista
    type List;
    type List_Access is access List;

    -- Ponteiro para um elemento da lista
    type Node;
    type Node_Ptr is access Node;
    
    -- Tipo para iteradores
    type Cursor is private;
    
    -- Cria uma nova lista vazia
    function Create return List;
    
    -- Adiciona um item ao final da lista
    procedure Append(L : in out List; Item : in Item_Type);
    
    -- Adiciona um item no início da lista
    procedure Prepend(L : in out List; Item : in Item_Type);
    
    -- Remove o primeiro item da lista
    procedure Remove_First(L : in out List);
    
    -- Remove o último item da lista
    procedure Remove_Last(L : in out List);
    
    -- Retorna o número de elementos na lista
    function Length(L : in List) return Natural;
    
    -- Verifica se a lista está vazia
    function Is_Empty(L : in List) return Boolean;
    
    -- Limpa todos os elementos da lista
    procedure Clear(L : in out List);
    
    -- Obtém o primeiro elemento
    function First(L : in List) return Item_Type;
    
    -- Obtém o último elemento
    function Last(L : in List) return Item_Type;
    
    -- Verifica se um cursor é nulo
    function Is_Null(C : in Cursor) return Boolean;
    
    -- Obtém o cursor para o primeiro elemento
    function First_Cursor(L : in List) return Cursor;
    
    -- Move o cursor para o próximo elemento
    procedure Next(C : in out Cursor);
    
    -- Obtém o valor do elemento no cursor
    function Element(C : in Cursor) return Item_Type;

private
    type Node is record
        Data : Item_Type;
        Next : Node_Ptr := null;
        Prev : Node_Ptr := null;
    end record;
    
    type List is record
        Head : Node_Ptr := null;
        Tail : Node_Ptr := null;
        Size : Natural := 0;
    end record;
    
    type Cursor is record
        Current : Node_Ptr := null;
    end record;

end e4dc75b2c591e29a;
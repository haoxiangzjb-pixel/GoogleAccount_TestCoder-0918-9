-- Corpo do pacote genérico para listas em Ada
with Ada.Unchecked_Deallocation;

package body e4dc75b2c591e29a is

    function Create return List is
        L : List;
    begin
        return L;
    end Create;

    procedure Append(L : in out List; Item : in Item_Type) is
        New_Node : Node_Ptr := new Node'(Data => Item, Next => null, Prev => L.Tail);
    begin
        if L.Head = null then
            L.Head := New_Node;
            L.Tail := New_Node;
        else
            L.Tail.Next := New_Node;
            L.Tail := New_Node;
        end if;
        L.Size := L.Size + 1;
    end Append;

    procedure Prepend(L : in out List; Item : in Item_Type) is
        New_Node : Node_Ptr := new Node'(Data => Item, Next => L.Head, Prev => null);
    begin
        if L.Head = null then
            L.Head := New_Node;
            L.Tail := New_Node;
        else
            L.Head.Prev := New_Node;
            L.Head := New_Node;
        end if;
        L.Size := L.Size + 1;
    end Prepend;

    procedure Remove_First(L : in out List) is
        procedure Free is new Ada.Unchecked_Deallocation(Node, Node_Ptr);
        Old_Head : Node_Ptr := L.Head;
    begin
        if L.Head /= null then
            if L.Head = L.Tail then
                -- Apenas um elemento
                L.Head := null;
                L.Tail := null;
            else
                L.Head := L.Head.Next;
                L.Head.Prev := null;
            end if;
            Free(Old_Head);
            L.Size := L.Size - 1;
        end if;
    end Remove_First;

    procedure Remove_Last(L : in out List) is
        procedure Free is new Ada.Unchecked_Deallocation(Node, Node_Ptr);
        Old_Tail : Node_Ptr := L.Tail;
    begin
        if L.Tail /= null then
            if L.Head = L.Tail then
                -- Apenas um elemento
                L.Head := null;
                L.Tail := null;
            else
                L.Tail := L.Tail.Prev;
                L.Tail.Next := null;
            end if;
            Free(Old_Tail);
            L.Size := L.Size - 1;
        end if;
    end Remove_Last;

    function Length(L : in List) return Natural is
    begin
        return L.Size;
    end Length;

    function Is_Empty(L : in List) return Boolean is
    begin
        return L.Size = 0;
    end Is_Empty;

    procedure Clear(L : in out List) is
        procedure Free is new Ada.Unchecked_Deallocation(Node, Node_Ptr);
    begin
        while L.Head /= null loop
            declare
                Temp : Node_Ptr := L.Head;
            begin
                L.Head := L.Head.Next;
                Free(Temp);
            end;
        end loop;
        L.Tail := null;
        L.Size := 0;
    end Clear;

    function First(L : in List) return Item_Type is
    begin
        if L.Head /= null then
            return L.Head.Data;
        else
            raise Constraint_Error with "Lista vazia";
        end if;
    end First;

    function Last(L : in List) return Item_Type is
    begin
        if L.Tail /= null then
            return L.Tail.Data;
        else
            raise Constraint_Error with "Lista vazia";
        end if;
    end Last;

    function Is_Null(C : in Cursor) return Boolean is
    begin
        return C.Current = null;
    end Is_Null;

    function First_Cursor(L : in List) return Cursor is
        C : Cursor;
    begin
        C.Current := L.Head;
        return C;
    end First_Cursor;

    procedure Next(C : in out Cursor) is
    begin
        if C.Current /= null then
            C.Current := C.Current.Next;
        end if;
    end Next;

    function Element(C : in Cursor) return Item_Type is
    begin
        if C.Current /= null then
            return C.Current.Data;
        else
            raise Constraint_Error with "Cursor nulo";
        end if;
    end Element;

end e4dc75b2c591e29a;
-- Generic package body for lists in Ada
with Unchecked_Deallocation;
package body Generic_List is
    
    procedure Free is new Unchecked_Deallocation(Node, Node_Ptr);
    
    function Create return List is
        Result : List;
    begin
        return Result;
    end Create;
    
    procedure Add(Item : in Item_Type; To_List : in out List) is
        New_Node : Node_Ptr := new Node'(Data => Item, Next => To_List.Head);
    begin
        To_List.Head := New_Node;
        To_List.Size := To_List.Size + 1;
    end Add;
    
    function Length(List_Obj : List) return Natural is
    begin
        return List_Obj.Size;
    end Length;
    
    function Is_Empty(List_Obj : List) return Boolean is
    begin
        return List_Obj.Size = 0;
    end Is_Empty;
    
    procedure Clear(List_Obj : in out List) is
        Current : Node_Ptr := List_Obj.Head;
        Temp    : Node_Ptr;
    begin
        while Current /= null loop
            Temp := Current.Next;
            Free(Current);
            Current := Temp;
        end loop;
        List_Obj.Head := null;
        List_Obj.Size := 0;
    end Clear;
    
    procedure Remove_First(List_Obj : in out List) is
        Temp : Node_Ptr;
    begin
        if List_Obj.Head /= null then
            Temp := List_Obj.Head;
            List_Obj.Head := List_Obj.Head.Next;
            Free(Temp);
            List_Obj.Size := List_Obj.Size - 1;
        end if;
    end Remove_First;
    
    function First(List_Obj : List) return Item_Type is
    begin
        if List_Obj.Head /= null then
            return List_Obj.Head.Data;
        else
            raise Constraint_Error with "List is empty";
        end if;
    end First;
    
end Generic_List;
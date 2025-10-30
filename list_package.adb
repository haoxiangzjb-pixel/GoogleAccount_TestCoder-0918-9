-- Generic package for lists in Ada
generic
    type Item_Type is private;
package List_Package is
    type List is limited private;
    
    -- Constructor for a new list
    function Create return List;
    
    -- Add an item to the list
    procedure Add(Item : in Item_Type; To_List : in out List);
    
    -- Get the number of items in the list
    function Length(List_Obj : List) return Natural;
    
    -- Check if the list is empty
    function Is_Empty(List_Obj : List) return Boolean;
    
    -- Clear all items from the list
    procedure Clear(List_Obj : in out List);
    
private
    type Node;
    type Node_Ptr is access Node;
    type Node is record
        Data : Item_Type;
        Next : Node_Ptr := null;
    end record;
    
    type List is record
        Head : Node_Ptr := null;
        Size : Natural := 0;
    end record;
end List_Package;

-- Package body
package body List_Package is
    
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
    
end List_Package;
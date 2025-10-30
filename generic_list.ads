-- Generic package specification for lists in Ada
generic
    type Item_Type is private;
package Generic_List is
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
    
    -- Remove the first item from the list
    procedure Remove_First(List_Obj : in out List);
    
    -- Get first item (without removing)
    function First(List_Obj : List) return Item_Type;
    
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
end Generic_List;
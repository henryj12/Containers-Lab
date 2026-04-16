with Ada.Text_IO; use Ada.Text_IO;
with Ada.Unchecked_Deallocation;
package body Integer_Containers is
   -- Import Integer_IO for input/output operations with integers
   package IntIO is new Ada.Text_IO.Integer_IO(Integer);
   use IntIO;
   
   -- Create a deallocation procedure for freeing nodes
   procedure Free_Node is new Ada.Unchecked_Deallocation(Integer_Container, Integer_Node_Point);
   
   -- Procedure to insert a new node at the front of the list
   procedure InsertFront(amt : in Integer) is
      New_node : Integer_Node_Point := new Integer_Container;
   begin
      -- Set the new node's value
      New_node.value := amt;
      -- The new node has no previous node (it's the first node)
      New_node.previous := null;
      -- The new node points to the current head
      New_node.next := MyList.Head;
      
      -- If the list is not empty, update the previous head's previous pointer
      if MyList.Head /= null then
         MyList.Head.previous := New_node;     
      end if;
      
      -- Update the head of the list to be the new node
      MyList.Head := New_node;
   end InsertFront;

   -- Procedure to insert a new node at the end of the list
   procedure InsertRear(amt : in Integer) is
      New_node : Integer_Node_Point := new Integer_Container;
      Current : Integer_Node_Point := MyList.Head;
   begin
      -- Set the new node's value
      New_node.value := amt;
      -- The new node has no next node (it's the last node)
      New_node.next := null;

      -- If the list is empty, set the new node as the head
      if MyList.Head = null then
         MyList.Head := New_node;
      else
         -- Traverse to the end of the list
         while Current.next /= null loop
            Current := Current.next;
         end loop;
         -- Set the new node as the next of the last node
         Current.next := New_node;
         -- Update the new node's previous pointer
         New_node.previous := Current;
      end if;
   end InsertRear;

   -- Function to find an item in the list
   function findItem(value: in Integer) return Integer_Node_Point is
      current : Integer_Node_Point := MyList.Head;
      cnt : Integer := 1;
   begin
      -- Traverse the list to find the value
      while current /= null loop
         if current.value = value then
            Put_Line("Item" & Integer'Image(value) & " has been found in node" & Integer'Image(cnt));
            return current;
         end if;
         current := current.next;
         cnt := cnt + 1;
      end loop;
      -- If the value is not found
      if current = null then
         Put_Line("node " & Integer'Image(value) & " has not been found");
      end if;
      return null;
   end findItem;
   
   -- Procedure to find and delete a node with a specified value
   procedure findAndDelete(value : in Integer) is
      current : Integer_Node_Point := MyList.Head;
   begin
      -- Find the node to be deleted
      while current /= null and then current.value /= value loop
         current := current.next;
      end loop;
      
      -- If the node is found
      if current /= null then
         -- Update pointers to bypass the current node
         if current.previous /= null then 
            current.previous.next := current.next;
         else
            -- If deleting the head, update the head pointer
            MyList.Head := current.next;
         end if;
         
         if current.next /= null then
            current.next.previous := current.previous;
         end if;
         
         -- Free the memory of the deleted node
         Free_Node(current);
         Put_Line("the node " & Integer'Image(value) & " has been deleted");
      else
         Put_Line("the item " & Integer'Image(value) & " has not been found");
      end if;
   end findAndDelete;

   -- Function to count the number of nodes in the list
   function countList return integer is
      current : Integer_Node_Point := MyList.Head;
      cnt : Integer := 0;
   begin
      -- Count nodes in the list
      if current = null then
         put(cnt);
      else
         while current /= null loop
            cnt := cnt + 1;
            current := current.next;
         end loop;
      end if;
      Put_Line("There are" & Integer'Image(cnt) & " in the list");
      return cnt;
   end countList;

   -- Procedure to print the list from head to tail
   procedure PrintLR is
      current : Integer_Node_Point := MyList.Head;
   begin
      if current = null then
         Put_Line("List is empty");
      else
         while current /= null loop
            Put(current.value'Img & " ");
            current := current.next;
         end loop;
         New_Line;
      end if;
   end PrintLR;

   -- Procedure to print the list from tail to head
   procedure PrintRL is
      current : Integer_Node_Point := MyList.Head;
   begin
      if current = null then
         Put_Line("List is empty");
      else
         -- Traverse to the end of the list
         while current.next /= null loop
            current := current.next;
         end loop;

         -- Print the list from last node to head
         while current /= null loop
            Put(current.value'Img & " ");
            current := current.previous;
         end loop;
         New_Line;
      end if;
   end PrintRL;

   -- Procedure to print the value of a specific node by position
   procedure printNode(value: in out Integer) is
      current : Integer_Node_Point := MyList.Head;
      cnt : Integer := 1;
   begin
      -- Traverse to the specified node
      while cnt /= value and current /= null loop
         current := current.next;
         cnt := cnt + 1;
      end loop;
      
      -- If the node is found
      if current = null then
         put("There is no node here");
      else
         value := current.value;
         Put_Line("Node" & Integer'Image(cnt) & " is " & current.value'Img);
      end if;
   end printNode;

   -- Function to check if the list is empty
   function isEmpty return boolean is
      current : Integer_Node_Point := myList.Head;
   begin
      if current = null then
         put("List is empty");
         return True;
      else
         put("List is not empty");
         return false;
      end if;
   end isEmpty;

end Integer_Containers;

package Integer_Containers is
   type Integer_Container is private;  
   type Integer_Node_Point is access Integer_Container; 
   procedure PrintLR;
   procedure PrintRL;
   procedure findAndDelete(value: Integer);
   procedure PrintNode(value: in out Integer);
   procedure InsertFront( amt: in Integer); 
   procedure InsertRear( amt: in Integer);
   function countList return integer;
   private
   type Integer_Container is record  
		value: Integer;
		next, previous: Integer_Node_Point;
   end record;
   type List is record
      Head: Integer_Node_Point:=null;
   end record;
   MyList: List;
end Integer_Containers;

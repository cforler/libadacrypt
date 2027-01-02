--  libadacrypt -- test helpers
--  SPDX-License-Identifier: Apache-2.0

with Adacrypt;
with Adacrypt.AES;
with Adacrypt.AES_GCM;
with Adacrypt.AES_GCM.Explicit_Nonce;

package Test_Support is

   --  Records and prints the result of one check.
   procedure Check (Name : String; Condition : Boolean);

   function Passed return Natural;
   function Failed return Natural;

   --  Runs the tests of one unit and prints one line for it: how many of
   --  its checks passed and failed. A test procedure that made no check
   --  at all counts as a failure (a test that runs nothing). Test_Main
   --  calls every test procedure through Run (tools/check_docs.py).
   procedure Run (Unit : String; Test : not null access procedure);

   --  Called by a test procedure that cannot run in this build (the
   --  fault campaign without injection points): Run then prints the unit
   --  as skipped, with the reason, instead of failing it for no checks.
   procedure Skip (Reason : String);

   --  Decodes a hex string of a vector file with Adacrypt.From_Hex, so
   --  that every vector checks it as well; "-" stands for the empty
   --  string, and a broken string raises Constraint_Error.
   function Vector_Hex (Text : String) return Adacrypt.Byte_Array
   with Pre => Text = "-" or else Text'Length mod 2 = 0;

   --  Initializes Schedule from a key of 16, 24 or 32 bytes.
   procedure Initialize
     (Schedule : out Adacrypt.AES.Key_Schedule;
      Key      : Adacrypt.Byte_Array)
   with Pre => Key'Length in 16 | 24 | 32;

   procedure Initialize
     (Ctx : out Adacrypt.AES_GCM.Explicit_Nonce.Context;
      Key : Adacrypt.Byte_Array)
   with Pre => Key'Length in 16 | 24 | 32;

   --  Initializes an AES-GCM decryption context likewise.
   procedure Initialize
     (Ctx : out Adacrypt.AES_GCM.Decrypt_Context;
      Key : Adacrypt.Byte_Array)
   with Pre => Key'Length in 16 | 24 | 32;

   --  The whole contents of a file, and a file with exactly Data.
   function Read_File (Name : String) return Adacrypt.Byte_Array;
   procedure Write_File (Name : String; Data : Adacrypt.Byte_Array);

   --  True if a temporary file of the file interfaces for Target
   --  (Target & ".XXXXXX.part") exists.
   function Temp_Exists (Target : String) return Boolean;

end Test_Support;

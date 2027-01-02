--  libadacrypt -- test driver
--  SPDX-License-Identifier: Apache-2.0
--
--  Run from the tests/ directory (make test), so that vectors/ is found.

with Ada.Command_Line;
with Ada.Environment_Variables;
with Ada.Text_IO;

with Adacrypt.Test_AES;
with Adacrypt.AES.Test_Inverse;
with Adacrypt.Test_AES_CTR;
with Adacrypt.Test_PBKDF2;
with Adacrypt.Test_Random_Nonces;
with Test_AES_CMAC;
with Test_AES_CMAC_SecOC;
with Test_AES_GCM_SIV;
with Test_AES_CCM;
with Test_BLAKE2b;
with Test_SHA2;
with Test_HMAC;
with Test_HMAC_Files;
with Test_SHA2_Files;
with Test_Argon2;
with Test_Argon2_Parallel;
with Test_AES_SIV;
with Test_AES_KW;
with Test_KDF_CMAC;
with Test_AES_GCM;
with Test_Base;
with Test_Text;
with Test_CTR_DRBG;
with Test_Fast_Key_Erasure;
with Test_GCM_Context;
with Test_CMAC_Files;
with Test_BLAKE2b_Files;
with Test_GCM_Files;
with Test_Preconditions;
with Test_Health_Monitor;
with Test_Nonce_Counters;
with Test_Support;
with Test_Fault;
with Test_Fork;
with Test_Self_Test;
with Test_Wipe;
with Test_Wipe_Stack;
with Test_Stack_Scrub;

procedure Test_Main is
begin
   Test_Support.Run ("Root package", Test_Base'Access);
   Test_Support.Run ("Text and hex conversions", Test_Text'Access);
   Test_Support.Run ("AES", Adacrypt.Test_AES'Access);
   Test_Support.Run ("AES decryption", Adacrypt.AES.Test_Inverse'Access);
   Test_Support.Run ("AES-CTR", Adacrypt.Test_AES_CTR'Access);
   Test_Support.Run ("AES-GCM", Test_AES_GCM'Access);
   Test_Support.Run ("AES-CMAC", Test_AES_CMAC'Access);
   Test_Support.Run ("AES-CMAC for SecOC", Test_AES_CMAC_SecOC'Access);
   Test_Support.Run ("AES-GCM-SIV", Test_AES_GCM_SIV'Access);
   Test_Support.Run ("AES-CCM", Test_AES_CCM'Access);
   Test_Support.Run ("BLAKE2b", Test_BLAKE2b'Access);
   Test_Support.Run ("SHA-2", Test_SHA2'Access);
   Test_Support.Run ("HMAC", Test_HMAC'Access);
   Test_Support.Run ("HMAC of files", Test_HMAC_Files'Access);
   Test_Support.Run ("PBKDF2", Adacrypt.Test_PBKDF2'Access);
   Test_Support.Run ("SHA-2 of files", Test_SHA2_Files'Access);
   Test_Support.Run ("Argon2id", Test_Argon2'Access);
   Test_Support.Run ("Argon2id, parallel", Test_Argon2_Parallel'Access);
   Test_Support.Run ("AES-SIV", Test_AES_SIV'Access);
   Test_Support.Run ("AES-KW and AES-KWP", Test_AES_KW'Access);
   Test_Support.Run ("KDF in counter mode (CMAC)", Test_KDF_CMAC'Access);
   Test_Support.Run ("CTR_DRBG", Test_CTR_DRBG'Access);
   Test_Support.Run ("Fast-key-erasure RNG", Test_Fast_Key_Erasure'Access);
   Test_Support.Run ("AES-GCM with a nonce source", Test_GCM_Context'Access);
   Test_Support.Run ("AES-GCM of files", Test_GCM_Files'Access);
   Test_Support.Run ("Defensive checks", Test_Preconditions'Access);
   Test_Support.Run ("Entropy health tests", Test_Health_Monitor'Access);
   Test_Support.Run ("AES-CMAC of files", Test_CMAC_Files'Access);
   Test_Support.Run ("BLAKE2b of files", Test_BLAKE2b_Files'Access);
   Test_Support.Run ("Nonce counters", Test_Nonce_Counters'Access);
   Test_Support.Run ("Random nonces", Adacrypt.Test_Random_Nonces'Access);
   Test_Support.Run ("Fork protection", Test_Fork'Access);
   Test_Support.Run ("Fault campaign", Test_Fault'Access);
   Test_Support.Run ("Self-test", Test_Self_Test'Access);
   Test_Support.Run ("Wipe", Test_Wipe'Access);

   --  The coverage build (tools/coverage.sh) puts a call into every
   --  statement; to keep values across those calls the compiler saves
   --  registers on the stack, round keys included. That binary is not
   --  the product, and stack contents there say nothing about the real
   --  builds, where the test runs at every optimization level.
   if Ada.Environment_Variables.Exists ("ADACRYPT_COVERAGE") then
      Ada.Text_IO.Put_Line ("skip  Wipe on the stack, stack scrubbing: instrumented build");
   else
      Test_Support.Run ("Wipe on the stack", Test_Wipe_Stack'Access);

      --  Needs the library built with ADACRYPT_STACK_SCRUB=on (default).
      if Ada.Environment_Variables.Exists ("ADACRYPT_STACK_SCRUB")
        and then Ada.Environment_Variables.Value ("ADACRYPT_STACK_SCRUB") = "off"
      then
         Ada.Text_IO.Put_Line ("skip  Stack scrubbing: ADACRYPT_STACK_SCRUB=off");
      else
         Test_Support.Run ("Stack scrubbing", Test_Stack_Scrub'Access);
      end if;
   end if;

   Ada.Text_IO.Put_Line
     ("Passed:" & Test_Support.Passed'Image & "   Failed:" & Test_Support.Failed'Image);

   if Test_Support.Failed > 0 then
      Ada.Command_Line.Set_Exit_Status (Ada.Command_Line.Failure);
   end if;
end Test_Main;

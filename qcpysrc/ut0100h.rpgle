        //***************************************************************
        // JAX400 Software Program Description & Modification Log
        //***************************************************************
        //  Program Name: UT0100H
        //  Description: These are the definitions for the procedures
        //                found in service program UT0100
        //===============================================================
        //  Modification Log
        //===============================================================
        // Control#       Date    Pgmr  Description
        // -----------  --------  ----  ---------------------------------
        //
        //
        //***************************************************************


        //***************************************************************
        // RunQCmdExc - Run QCMDEXC
        //  A Proceduralized version of the QCMDEXC program.
        //   Parm       Type/Length Optional? Description/Instruction
        //   ---------- ----------- --------- ---------------------------
        //   Command    Char/256       No     Must be passed when the
        //                                     procedure is used.
        //***************************************************************
         dcl-pr RunQCmdExc ind;
           Command char(5000) Const;
         end-pr RunQCmdExc;


        //***************************************************************
        // SndPgmMsg - Send Program Message
        //  Sends a program message to the message subfile of a display.
        //   Parm       Type/Length Optional? Description/Instruction
        //   ---------- ----------- --------- ---------------------------
        //   MsgID      Char/7         No     Must be passed when the
        //                                     procedure is used.
        //   MsgData    Char/256       Yes    Not needed if the listed
        //                                     MsgID uses no variable(s).
        //   MsgFile    Char/10        Yes    If not passed, the default
        //                                     value of QCPFMSG will be
        //                                     used.
        //***************************************************************
         dcl-pr SndPgmMsg;
           MsgID char(7) Const;
           MsgData char(256) Const Options(*omit);
           MsgFile char(10) Const Options(*omit);
         end-pr SndPgmMsg;


        //***************************************************************
        // RmvPgmMsg - Remove Program Message
        //  Removes a message from the message subfile of a display.
        //   Parm       Type/Length Optional? Description/Instruction
        //   ---------- ----------- --------- ---------------------------
        //***************************************************************
         dcl-pr RmvPgmMsg;
         end-pr RmvPgmMsg;


        //***************************************************************
        // GetCursorPos - Get Cursor Position
        //  Returns the cursor position (Row & Column) on a display.
        //   Parm       Type/Length Optional? Description/Instruction
        //   ---------- ----------- --------- ---------------------------
        //   CsrRowCol  Bin/1,0        No     Input of the display info
        //                                     for the procedure.
        //   Row        Dec/3,0        No     Returns the row position
        //                                     to the caller.
        //   Col        Dec/3,0        No     Returns the column position
        //                                     to the caller.
        //***************************************************************
         dcl-pr GetCursorPos;
           CsrRowCol packed(4:0) Const;
           Row packed(3:0) Const;
           Col packed(3:0) Const;
         end-pr GetCursorPos;


        //***************************************************************
        // GetKeyPressed - Get Key Pressed
        //  Returns the key that was pressed to the program.
        //   Parm       Type/Length Optional? Description/Instruction
        //   ---------- ----------- --------- ---------------------------
        //   KeyCode    Char/1         No     Must be passed when the
        //                                     procedure is used.
        //***************************************************************
         dcl-pr GetKeyPressed char(10);
           KeyCode char(1) Const;
         end-pr GetKeyPressed;


        //***************************************************************
        // GetDayofWeek - Get Day of Week
        //  Returns the Day of the Week on which a given date falls.
        //   Parm       Type/Length Optional? Description/Instruction
        //   ---------- ----------- --------- ---------------------------
        //   InDate     Date           No     Must be passed when the
        //                                     procedure is used.
        //***************************************************************
         dcl-pr GetDayofWeek char(10);
           InDate date(*ISO) Const;
         end-pr GetDayofWeek;




         ctl-opt nomain thread(*serialize)
                 copyright('(C) JAX400 Software - 2025');
        //***************************************************************
        // JAX400 Software Program Description & Modification Log
        //***************************************************************
        //  Program Name: UT0100
        //  Description: Service program to contain various utility
        //                prototypes to help standardize coding methods.
        //===============================================================
        // Compile Directions:
        //  1) Create the Module
        //     CRTRPGMOD MODULE(*CURLIB/UT0100) SRCFILE(*LIBL/QRPGLESRC)
        //               DBGVIEW(*SOURCE) BNDDIR(*CURLIB/UT0100)
        //  2) Create the Service Program
        //     CRTSRVPGM SRVPGM(*CURLIB/UT0100) EXPORT(*ALL)
        //               BNDDIR(*CURLIB/UT0100) ACTGRP(UT0100)
        //===============================================================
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
         dcl-proc RunQCmdExc Export;

            dcl-pi RunQCmdExc ind;
              Command char(5000) Const;
            end-pi RunQCmdExc;

           // Variable Definitions
           //---------------------------------------------------------------
            dcl-s CmdLength packed(15:5)  inz;

           // External Procedure Definitions
           //---------------------------------------------------------------
           // QCMDEXC API prototyped
            dcl-pr QCMDEXC  ExtPgm('QCMDEXC');
              Cmd char(5000) Const Options(*varsize);
              CmdLen packed(15:5) Const;
            end-pr QCMDEXC;




           //Get the length of the Command field
            CmdLength = %len(%trim(Command));

           //Call QCMDEXC
            Monitor;
               QCMDEXC(Command : CmdLength);
               Return *off;
             On-Error;
               Return *on;
            Endmon;

         end-proc RunQCmdExc;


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
         dcl-proc SndPgmMsg Export;

            dcl-pi SndPgmMsg;
              MsgID char(7) Const;
              MsgData char(256) Const Options(*omit);
              MsgFile char(10) Const Options(*omit);
            end-pi SndPgmMsg;

            /include QSysinc/Qrpglesrc,Qusec

           // Data Structure Definitions
           //---------------------------------------------------------------
            dcl-ds APIErrDS INZ LikeDS(QUSEC);

            dcl-ds MsgFLib INZ LEN(20);
              MsgF char(10) inz('QCPFMSG');
              MsgLib char(10) inz('*LIBL');
            end-ds MsgFLib;

           // Variable Definitions
           //---------------------------------------------------------------
            dcl-s Command char(5000)  inz;
            dcl-s MsgI char(7)  inz;
            dcl-s MsgDta char(256)  inz;
            dcl-s DataLength int(10)  inz;
            dcl-s MsgType char(10)  inz('*DIAG');
            dcl-s CallStkEnt char(10)  inz('*');
            dcl-s CallStkCount int(10)  inz(1);
            dcl-s RtnMsgKey char(4)  inz;
            dcl-s IncInv int(10)  inz(1);

           // External Procedure Definitions
           //---------------------------------------------------------------
           // QMHSNDPM API prototyped
            dcl-pr SendMsg  ExtPgm('QMHSNDPM');
              MsgI char(7) Const;
              MsgFLib char(20) Const;
              MsgDta char(256) Const Options(*varsize);
              DataLength int(10) Const;
              MsgType char(10) Const;
              CallStkEnt char(10) Const;
              RelCallStkEnt int(10) Const;
              RtnMsgKey char(4) Const;
              APIErrDS  LikeDS(QUSEC) Options(*varsize);
            end-pr SendMsg;

           //***************************************************************

           //Initialize the ErrorDS
           APIErrDS = *allx'00';

           //If passed, use that value for message file name
           If %addr(MsgFile) <> *null;
              MsgF = MsgFile;
           Endif;

           //If passed, use the message data value, else clear it
           If %addr(MsgData) <> *null;
              MsgDta = MsgData;
            Else;
              Clear MsgDta;
           Endif;

           //Get the length of the message data field
           DataLength = %len(%trim(MsgData));

           //Send the message
           SendMsg(MsgID : MsgFLib : MsgData : DataLength : MsgType :
                   CallStkEnt : CallStkCount : RtnMsgKey : APIErrDS);

           Return;

         end-proc SndPgmMsg;


        //***************************************************************
        // RMvPgmMsg - Remove Program Message
        //  Removes messages from the message subfile of a display.
        //   Parm       Type/Length Optional? Description/Instruction
        //   ---------- ----------- --------- ---------------------------
        //***************************************************************
         dcl-proc RmvPgmMsg Export;

            dcl-pi RmvPgmMsg;
            end-pi RmvPgmMsg;

            /include QSysinc/Qrpglesrc,Qusec

           // Data Structure Definitions
           //---------------------------------------------------------------
            dcl-ds APIErrDS INZ LikeDS(QUSEC);

           // Variable Definitions
           //---------------------------------------------------------------
            dcl-s CallStkEntry char(10)  inz('*');
            dcl-s CallStkCount int(10)  inz(1);
            dcl-s MsgKey char(4)  inz;
            dcl-s MsgToRemove char(10)  inz('*ALL');

           // External Procedure Definitions
           //---------------------------------------------------------------
           // QMHRMVPM API prototyped
            dcl-pr RemoveMsg  ExtPgm('QMHRMVPM');
              CallStkEntry char(10) Const;
              CallStkCount int(10) Const;
              MsgKey char(4) Const;
              MsgToRemove char(10) Const;
              APIErrDS  LikeDS(QUSEC) Options(*varsize);
            end-pr RemoveMsg;

           //***************************************************************


           //Initialize the ErrorDS
           APIErrDS = *allx'00';

           //Remove the message
           RemoveMsg(CallStkEntry : CallStkCount : MsgKey :
                     MsgToRemove : APIErrDS);

           Return;

         end-proc RmvPgmMsg;


        //***************************************************************
        // GetKeyPressed - Get Key Pressed
        //  Returns the key that was pressed to the program.
        //   Parm       Type/Length Optional? Description/Instruction
        //   ---------- ----------- --------- ---------------------------
        //   KeyCode    Char/1         No     Must be passed when the
        //                                     procedure is used.
        //***************************************************************
         dcl-proc GetKeyPressed Export;

            dcl-pi GetKeyPressed char(10);
              KeyCode char(1) Const;
            end-pi GetKeyPressed;

           // Constant Definitions
           //---------------------------------------------------------------
            dcl-c F01 x'31';
            dcl-c F02 x'32';
            dcl-c F03 x'33';
            dcl-c F04 x'34';
            dcl-c F05 x'35';
            dcl-c F06 x'36';
            dcl-c F07 x'37';
            dcl-c F08 x'38';
            dcl-c F09 x'39';
            dcl-c F10 x'3A';
            dcl-c F11 x'3B';
            dcl-c F12 x'3C';
            dcl-c F13 x'B1';
            dcl-c F14 x'B2';
            dcl-c F15 x'B3';
            dcl-c F16 x'B4';
            dcl-c F17 x'B5';
            dcl-c F18 x'B6';
            dcl-c F19 x'B7';
            dcl-c F20 x'B8';
            dcl-c F21 x'B9';
            dcl-c F22 x'BA';
            dcl-c F23 x'BB';
            dcl-c F24 x'BC';
            dcl-c CLEAR x'BD';
            dcl-c ENTER x'F1';
            dcl-c HELP x'F3';
            dcl-c PAGEUP x'F4';
            dcl-c PAGEDOWN x'F5';
            dcl-c PRINT x'F6';
            dcl-c RECBACKSP x'F8';

           //***************************************************************

           //Return the value of the Key Pressed
            Select;
               When KeyCode = F01;
                  Return 'F01';
               When KeyCode = F02;
                  Return 'F02';
               When KeyCode = F03;
                  Return 'F03';
               When KeyCode = F04;
                  Return 'F04';
               When KeyCode = F05;
                  Return 'F05';
               When KeyCode = F06;
                  Return 'F06';
               When KeyCode = F07;
                  Return 'F07';
               When KeyCode = F08;
                  Return 'F08';
               When KeyCode = F09;
                  Return 'F09';
               When KeyCode = F10;
                  Return 'F10';
               When KeyCode = F11;
                  Return 'F11';
               When KeyCode = F12;
                  Return 'F12';
               When KeyCode = F13;
                  Return 'F13';
               When KeyCode = F14;
                  Return 'F14';
               When KeyCode = F15;
                  Return 'F15';
               When KeyCode = F16;
                  Return 'F16';
               When KeyCode = F17;
                  Return 'F17';
               When KeyCode = F18;
                  Return 'F18';
               When KeyCode = F19;
                  Return 'F19';
               When KeyCode = F20;
                  Return 'F20';
               When KeyCode = F21;
                  Return 'F21';
               When KeyCode = F22;
                  Return 'F22';
               When KeyCode = F23;
                  Return 'F23';
               When KeyCode = F24;
                  Return 'F24';
               When KeyCode = CLEAR;
                  Return 'Clear';
               When KeyCode = ENTER;
                  Return 'Enter';
               When KeyCode = HELP;
                  Return 'Help';
               When KeyCode = PAGEUP;
                  Return 'PageUp';
               When KeyCode = PAGEDOWN;
                  Return 'PageDown';
               When KeyCode = PRINT;
                  Return 'Print';
               When KeyCode = RECBACKSP;
                  Return 'RecBackSp';
            Endsl;



         end-proc GetKeyPressed;


        //***************************************************************
        // GetCursorPos - Get Cursor Position
        //  Returns the cursor position on a display.
        //   Parm       Type/Length Optional? Description/Instruction
        //   ---------- ----------- --------- ---------------------------
        //   CsrRowCol  Bin/1,0        No     Provides display info
        //                                     to the procedure.
        //   Row        Dec/3,0        No     Returns the position of
        //                                     the row to the caller.
        //   Col        Dec/3,0        No     Returns the position of
        //                                     the column to the caller.
        //***************************************************************
         dcl-proc GetCursorPos Export;

            dcl-pi GetCursorPos;
              CsrRowCol packed(4:0) Const;
              Row packed(3:0);
              Col packed(3:0);
            end-pi GetCursorPos;

           //***************************************************************

           //Calculate the Row value
            Row = %div(CsrRowCol : 256);

           //Calculate the Column value
            Col = %rem(CsrRowCol : 256);

            Return;

         end-proc GetCursorPos;


        //***************************************************************
        // GetDayofWeek - Get Day of Week
        //  Returns the Day of the Week on which a given date falls.
        //   Parm       Type/Length Optional? Description/Instruction
        //   ---------- ----------- --------- ---------------------------
        //   InDate     Date           No     Must be passed when the
        //                                     procedure is used.
        //***************************************************************
         dcl-proc GetDayofWeek Export;

            dcl-pi GetDayofWeek char(10);
              InDate date(*ISO) Const;
            end-pi GetDayofWeek;

           // Variable Definitions
           //---------------------------------------------------------------
            dcl-s BaseDate date(*ISO)  Static inz(d'1582-10-14');
            dcl-s NbrofDays int(10)  inz;
            dcl-s DoWNumber int(10)  inz;

           // External Procedure Definitions
           //---------------------------------------------------------------
            dcl-pr CeeDyWk int(10) ExtProc('CEEDYWK');
              NbrofDays int(10) Const;
              DoWNumber int(10);
            end-pr CeeDyWk;

           //***************************************************************

           //Test the date and return an error code if not valid
            Test(E) InDate;
            If %error();
               Return '1';
            Endif;

            //Retrieve the Lillian numbered day of the week
            CeeDyWk(%diff(InDate : BaseDate : *days) :DoWNumber);


            //Translate that number into a character value
            Select;
               When DoWNumber = 1;
                  Return 'Sunday';
               When DoWNumber = 2;
                  Return 'Monday';
               When DoWNumber = 3;
                  Return 'Tuesday';
               When DoWNumber = 4;
                  Return 'Wednesday';
               When DoWNumber = 5;
                  Return 'Thursday';
               When DoWNumber = 6;
                  Return 'Friday';
               When DoWNumber = 7;
                  Return 'Saturday';
            Endsl;

         end-proc GetDayofWeek;



" Vim / Neovim syntax file
" Language:     COBOL/400 (OPM COBOL, AS/400)
" Maintainer:   Custom AS/400 Repository
" Last Change:  2026

if exists("b:current_syntax")
  finish
endif

let s:cpo_save = &cpo
set cpo&vim

syn case ignore

" ============================================================================
" 1. Fixed-Column Layout (Cols 1-6 Seq, Col 7 Indicator, Cols 8-72 Area A/B)
" ============================================================================
syn match cobol400SeqNum /^.\{1,6}/ nextgroup=cobol400Indicator,cobol400CommentLine,cobol400DebugLine,cobol400Continuation

syn match cobol400CommentLine /[\*\/].*$/ contained
syn match cobol400DebugLine   /D.*$/ contained
syn match cobol400Continuation /-/ contained
syn match cobol400Indicator    / / contained

" Columns 73+ identification / margin overflow
syn match cobol400RightMargin /\%>72v.*/

" ============================================================================
" 2. Divisions, Sections & Headers (Area A: Column 8+)
" ============================================================================
syn match cobol400Division /^\s*\%8v\s*\(IDENTIFICATION\|ID\|ENVIRONMENT\|DATA\|PROCEDURE\)\s\+DIVISION\>/
syn match cobol400Section  /^\s*\%8v\s*[A-Z0-9-]\+\s\+SECTION\s*\./
syn match cobol400Header   /^\s*\%8v\s*\(PROGRAM-ID\|AUTHOR\|INSTALLATION\|DATE-WRITTEN\|DATE-COMPILED\|SECURITY\|SOURCE-COMPUTER\|OBJECT-COMPUTER\|SPECIAL-NAMES\|FILE-CONTROL\|I-O-CONTROL\)\s*\./

" Data Division level numbers (OPM: 01, 77 in Area A; 02-49, 66, 88)
syn match cobol400LevelNumber /^\s*\%8v\s*\(01\|77\)\>/
syn match cobol400LevelNumber /^\s*\%>7v\s*\(0[2-9]\|[1-4][0-9]\|66\|88\)\>/

" ============================================================================
" 3. OPM Compiler Directives, Copybooks & Embedded SQL (SQLCBL)
" ============================================================================
syn keyword cobol400Directive PROCESS CBL COPY REPLACE EJECT SKIP1 SKIP2 SKIP3 TITLE
syn match   cobol400CopyDDS   /\<COPY\s\+DD\(R\|S\)\?-[A-Z0-9_-]\+\>/

syn region cobol400ExecSQL start=/\<EXEC\s\+SQL\>/ end=/\<END-EXEC\>/ contains=ALLBUT,cobol400SeqNum,cobol400RightMargin

" ============================================================================
" 4. COBOL/400 (OPM) Keywords
" ============================================================================
syn keyword cobol400Statement ACCEPT ADD ALTER CALL CANCEL CLOSE COMPUTE CONTINUE
syn keyword cobol400Statement DELETE DISPLAY DIVIDE ENABLE ENTER EVALUATE EXIT
syn keyword cobol400Statement GENERATE GO GOBACK IF INITIALIZE INITIATE INSPECT
syn keyword cobol400Statement MERGE MOVE MULTIPLY OPEN PERFORM READ RELEASE
syn keyword cobol400Statement RETURN REWRITE SEARCH SEND SET SORT START STOP
syn keyword cobol400Statement STRING SUBTRACT SUPPRESS TERMINATE UNSTRING USE WRITE

syn keyword cobol400ScopeEnd END-ACCEPT END-ADD END-CALL END-COMPUTE END-DELETE
syn keyword cobol400ScopeEnd END-DIVIDE END-EVALUATE END-IF END-MULTIPLY
syn keyword cobol400ScopeEnd END-PERFORM END-READ END-RETURN END-REWRITE
syn keyword cobol400ScopeEnd END-SEARCH END-START END-STRING END-SUBTRACT
syn keyword cobol400ScopeEnd END-UNSTRING END-WRITE

syn keyword cobol400Conditional ALSO AND AT BEFORE AFTER BY ELSE END EOP
syn keyword cobol400Conditional EXCEPTION FALSE FOR FROM GIVING IN INTO INVALID
syn keyword cobol400Conditional IS KEY NOT OF OFF ON OR OTHER OVERFLOW
syn keyword cobol400Conditional REMAINDER ROUNDED SIZE THAN THEN THROUGH THRU
syn keyword cobol400Conditional TIMES TO TRUE UNTIL UPON VARYING WHEN WITH

syn keyword cobol400DataClause ACCESS ADDRESS ADVANCING ALPHABET ALPHABETIC
syn keyword cobol400DataClause ALPHABETIC-LOWER ALPHABETIC-UPPER ALPHANUMERIC
syn keyword cobol400DataClause ALPHANUMERIC-EDITED ARE AREA AREAS ASSIGN
syn keyword cobol400DataClause AUTHOR BINARY BLANK BLOCK BOTTOM CHARACTER
syn keyword cobol400DataClause CHARACTERS CLASS CLOCK-UNITS CODE CODE-SET
syn keyword cobol400DataClause COLLATING COLUMN COMMA COMMON COMMUNICATION
syn keyword cobol400DataClause COMP COMP-1 COMP-2 COMP-3 COMP-4
syn keyword cobol400DataClause COMPUTATIONAL COMPUTATIONAL-1 COMPUTATIONAL-2
syn keyword cobol400DataClause COMPUTATIONAL-3 COMPUTATIONAL-4
syn keyword cobol400DataClause CONFIGURATION CONTENT CONTROL CONTROLS
syn keyword cobol400DataClause CONVERTING CORR CORRESPONDING COUNT CURRENCY
syn keyword cobol400DataClause DATA DATE DATE-COMPILED DATE-WRITTEN DAY
syn keyword cobol400DataClause DAY-OF-WEEK DBCS DE DEBUGGING DECIMAL-POINT
syn keyword cobol400DataClause DECLARATIVES DEFAULT DELIMITED DELIMITER
syn keyword cobol400DataClause DEPENDING DESCENDING DESTINATION DETAIL
syn keyword cobol400DataClause DISABLE DOWN DUPLICATES DYNAMIC EGCS END-OF-PAGE
syn keyword cobol400DataClause ENVIRONMENT EQUAL ERROR EVERY EXTEND EXTERNAL
syn keyword cobol400DataClause FD FILE FILE-LIMIT FILE-LIMITS FILLER FINAL
syn keyword cobol400DataClause FIRST FOOTING GLOBAL GROUP HEADING HIGH-VALUE
syn keyword cobol400DataClause HIGH-VALUES I-O INDEX INDEXED INDICATE
syn keyword cobol400DataClause INITIAL INPUT INPUT-OUTPUT JUST JUSTIFIED
syn keyword cobol400DataClause KANJI LABEL LAST LEADING LEFT LENGTH LESS
syn keyword cobol400DataClause LIMIT LIMITS LINAGE LINAGE-COUNTER LINE
syn keyword cobol400DataClause LINE-COUNTER LINES LINKAGE LOCK
syn keyword cobol400DataClause LOW-VALUE LOW-VALUES MEMORY MODE MODULES
syn keyword cobol400DataClause MULTIPLE NATIVE NEGATIVE NEXT NO NUMERIC
syn keyword cobol400DataClause NUMERIC-EDITED OCCURS OMITTED OPTIONAL ORDER
syn keyword cobol400DataClause ORGANIZATION OUTPUT PACKED-DECIMAL PADDING PAGE
syn keyword cobol400DataClause PAGE-COUNTER PASSWORD POINTER POSITION POSITIVE
syn keyword cobol400DataClause PRINTING PROCEDURE PROCEDURES PROCEED PROGRAM
syn keyword cobol400DataClause PURGE QUEUE QUOTE QUOTES RANDOM RD RECORD
syn keyword cobol400DataClause RECORDING RECORDS REDEFINES REEL REFERENCE
syn keyword cobol400DataClause REFERENCES RELATIVE REMOVAL RENAMES REPLACING
syn keyword cobol400DataClause REPORT REPORTING REPORTS RERUN RESERVE RESET
syn keyword cobol400DataClause REVERSED REWIND RIGHT RUN SAME SD SECURITY
syn keyword cobol400DataClause SEGMENT SEGMENT-LIMIT SELECT SEPARATE SEQUENCE
syn keyword cobol400DataClause SEQUENTIAL SIGN SORT-MERGE SOURCE SPACE SPACES
syn keyword cobol400DataClause STANDARD STANDARD-1 STANDARD-2 STATUS SUB-QUEUE-1
syn keyword cobol400DataClause SUB-QUEUE-2 SUB-QUEUE-3 SUM SYMBOLIC SYNC
syn keyword cobol400DataClause SYNCHRONIZED TABLE TALLYING TAPE TERMINAL
syn keyword cobol400DataClause TEST TEXT TOP TRAILING TYPE UNIT UNLOCK UP
syn keyword cobol400DataClause UPDATE USAGE VALUE VALUES WHEN-COMPILED WORDS
syn keyword cobol400DataClause WORKING-STORAGE ZERO ZEROES ZEROS

" AS/400 COBOL/400 (OPM) Specific Extensions
syn keyword cobol400ExtKeyword DATABASE WORKSTATION TRANSACTION SUBFILE
syn keyword cobol400ExtKeyword EXTERNALLY-DESCRIBED-KEY FORMAT INDICATOR
syn keyword cobol400ExtKeyword INDICATORS ROLLUP ROLLDOWN PRIOR FIRST LAST
syn keyword cobol400ExtKeyword ATTRIBUTE COMMITMENT CONTROL ACQUIRE DROP

" ============================================================================
" 5. PIC Clauses, Literals, Numbers & Operators
" ============================================================================
syn match cobol400PicClause /\<\(PIC\|PICTURE\)\(\s\+IS\)\?\s\+[ABEGPSVXZ90\+\-\*\$.,\/()CRDB]\+/

syn region cobol400String start=/[XBGN]\?"/ skip=/""/ end=/"/
syn region cobol400String start=/[XBGN]\?'/ skip=/''/ end=/'/

syn match cobol400Number /\<[+-]\?\d\+\(\.\d\+\)\?\>/
syn match cobol400Operator /[=<>+\-\*\/]\|\*\*/

" =====================================================[118;1:3u=======================
" 6. Highlight Links
" ============================================================================
hi def link cobol400SeqNum       LineNr
hi def link cobol400Indicator    Normal
hi def link cobol400CommentLine  Comment
hi def link cobol400DebugLine    SpecialComment
hi def link cobol400Continuation Special
hi def link cobol400RightMargin  Comment

hi def link cobol400Division     Title
hi def link cobol400Section      Title
hi def link cobol400Header       PreProc
hi def link cobol400LevelNumber  Type

hi def link cobol400Directive    PreProc
hi def link cobol400CopyDDS      Include
hi def link cobol400ExecSQL      PreProc

hi def link cobol400Statement    Statement
hi def link cobol400ScopeEnd     Statement
hi def link cobol400Conditional  Conditional
hi def link cobol400DataClause   Keyword
hi def link cobol400ExtKeyword   Special

hi def link cobol400PicClause    Type
hi def link cobol400String       String
hi def link cobol400Number       Number
hi def link cobol400Operator     Operator

let b:current_syntax = "cobol400"

let &cpo = s:cpo_save
unlet s:cpo_save


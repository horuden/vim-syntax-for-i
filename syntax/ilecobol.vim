" Vim / Neovim syntax file
" Language:     ILE COBOL (OS/400 V4R4)
" Maintainer:   Custom AS/400 Repository
" Last Change:  2026

if exists("b:current_syntax")
  finish
endif

let s:cpo_save = &cpo
set cpo&vim

" Case-insensitive matching (COBOL is case-insensitive)
syn case ignore

" ============================================================================
" 1. Fixed-Column Layout (Columns 1-6, 7, 8-72, 73+)
" ============================================================================
" Columns 1-6: Sequence number area
syn match cobolSeqNum /^.\{1,6}/ nextgroup=cobolIndicator,cobolCommentLine,cobolDebugLine,cobolContinuation

" Column 7 indicators:
" * or / = Comment line (rest of line is comment)
syn match cobolCommentLine /[\*\/].*$/ contained
" D = Debugging line (treated as comment unless WITH DEBUGGING MODE is active)
syn match cobolDebugLine /D.*$/ contained
" - = Continuation line
syn match cobolContinuation /-/ contained
" Normal space indicator
syn match cobolIndicator / / contained

" Columns 73-80+: Identification / comment area beyond column 72
syn match cobolRightMargin /\%>72v.*/

" ============================================================================
" 2. Divisions, Sections & Paragraphs (Area A: Columns 8-11)
" ============================================================================
syn match cobolDivision /^\s*\%8v\s*\(IDENTIFICATION\|ID\|ENVIRONMENT\|DATA\|PROCEDURE\)\s\+DIVISION\>/
syn match cobolSection  /^\s*\%8v\s*[A-Z0-9-]\+\s\+SECTION\s*\./
syn match cobolHeader   /^\s*\%8v\s*\(PROGRAM-ID\|AUTHOR\|INSTALLATION\|DATE-WRITTEN\|DATE-COMPILED\|SECURITY\|SOURCE-COMPUTER\|OBJECT-COMPUTER\|SPECIAL-NAMES\|FILE-CONTROL\|I-O-CONTROL\)\s*\./

" Level numbers in Data Division (01, 77 in Area A; 02-49, 66, 88 in Area A/B)
syn match cobolLevelNumber /^\s*\%8v\s*\(01\|77\)\>/
syn match cobolLevelNumber /^\s*\%>7v\s*\(0[2-9]\|[1-4][0-9]\|66\|88\)\>/

" ============================================================================
" 3. Compiler Directives & Copybooks
" ============================================================================
syn keyword cobolDirective PROCESS CBL COPY REPLACE EJECT SKIP1 SKIP2 SKIP3 TITLE
syn match   cobolCopyDDS   /\<COPY\s\+DD\(R\|S\)\?-[A-Z0-9_-]\+\>/

" Embedded SQL (SQLCBLLE)
syn region cobolExecSQL start=/\<EXEC\s\+SQL\>/ end=/\<END-EXEC\>/ contains=ALLBUT,cobolSeqNum,cobolRightMargin

" ============================================================================
" 4. ILE COBOL & OS/400 V4R4 Keywords
" ============================================================================
" Verbs / Statements
syn keyword cobolStatement ACCEPT ADD ALTER CALL CANCEL CLOSE COMPUTE CONTINUE
syn keyword cobolStatement DELETE DISPLAY DIVIDE ENABLE ENTER EVALUATE EXIT
syn keyword cobolStatement GENERATE GO GOBACK IF INITIALIZE INITIATE INSPECT
syn keyword cobolStatement MERGE MOVE MULTIPLY OPEN PERFORM READ RELEASE
syn keyword cobolStatement RETURN REWRITE SEARCH SEND SET SORT START STOP
syn keyword cobolStatement STRING SUBTRACT SUPPRESS TERMINATE UNSTRING USE WRITE
syn keyword cobolStatement ACQUIRE DROP

" Scope Terminators
syn keyword cobolScopeEnd END-ACCEPT END-ADD END-CALL END-COMPUTE END-DELETE
syn keyword cobolScopeEnd END-DIVIDE END-EVALUATE END-IF END-MULTIPLY
syn keyword cobolScopeEnd END-PERFORM END-READ END-RETURN END-REWRITE
syn keyword cobolScopeEnd END-SEARCH END-START END-STRING END-SUBTRACT
syn keyword cobolScopeEnd END-UNSTRING END-WRITE

" Conditionals & Control Flow
syn keyword cobolConditional ALSO AND AT BEFORE AFTER BY ELSE END EOP
syn keyword cobolConditional EXCEPTION FALSE FOR FROM GIVING IN INTO INVALID
syn keyword cobolConditional IS KEY NOT OF OFF ON OR OTHER OVERFLOW
syn keyword cobolConditional REMAINDER ROUNDED SIZE THAN THEN THROUGH THRU
syn keyword cobolConditional TIMES TO TRUE UNTIL UPON VARYING WHEN WITH

" Data Division & File Description Clauses
syn keyword cobolDataClause ACCESS ADDRESS ADVANCING ALPHABET ALPHABETIC
syn keyword cobolDataClause ALPHABETIC-LOWER ALPHABETIC-UPPER ALPHANUMERIC
syn keyword cobolDataClause ALPHANUMERIC-EDITED ARE AREA AREAS ASSIGN
syn keyword cobolDataClause AUTHOR BINARY BLANK BLOCK BOTTOM CHARACTER
syn keyword cobolDataClause CHARACTERS CLASS CLOCK-UNITS CODE CODE-SET
syn keyword cobolDataClause COLLATING COLUMN COMMA COMMON COMMUNICATION
syn keyword cobolDataClause COMP COMP-1 COMP-2 COMP-3 COMP-4 COMP-5
syn keyword cobolDataClause COMPUTATIONAL COMPUTATIONAL-1 COMPUTATIONAL-2
syn keyword cobolDataClause COMPUTATIONAL-3 COMPUTATIONAL-4 COMPUTATIONAL-5
syn keyword cobolDataClause CONFIGURATION CONTENT CONTROL CONTROLS
syn keyword cobolDataClause CONVERTING CORR CORRESPONDING COUNT CURRENCY
syn keyword cobolDataClause DATA DATE DATE-COMPILED DATE-WRITTEN DAY
syn keyword cobolDataClause DAY-OF-WEEK DBCS DE DEBUGGING DECIMAL-POINT
syn keyword cobolDataClause DECLARATIVES DEFAULT DELIMITED DELIMITER
syn keyword cobolDataClause DEPENDING DESCENDING DESTINATION DETAIL
syn keyword cobolDataClause DISABLE DOWN DUPLICATES DYNAMIC EGCS END-OF-PAGE
syn keyword cobolDataClause ENVIRONMENT EQUAL ERROR EVERY EXTEND EXTERNAL
syn keyword cobolDataClause FD FILE FILE-LIMIT FILE-LIMITS FILLER FINAL
syn keyword cobolDataClause FIRST FOOTING GLOBAL GROUP HEADING HIGH-VALUE
syn keyword cobolDataClause HIGH-VALUES I-O INDEX INDEXED INDICATE
syn keyword cobolDataClause INITIAL INPUT INPUT-OUTPUT JUST JUSTIFIED
syn keyword cobolDataClause KANJI LABEL LAST LEADING LEFT LENGTH LESS
syn keyword cobolDataClause LIMIT LIMITS LINAGE LINAGE-COUNTER LINE
syn keyword cobolDataClause LINE-COUNTER LINES LINKAGE LOCAL-STORAGE LOCK
syn keyword cobolDataClause LOW-VALUE LOW-VALUES MEMORY MODE MODULES
syn keyword cobolDataClause MULTIPLE NATIVE NEGATIVE NEXT NO NUMERIC
syn keyword cobolDataClause NUMERIC-EDITED OCCURS OMITTED OPTIONAL ORDER
syn keyword cobolDataClause ORGANIZATION OUTPUT PACKED-DECIMAL PADDING PAGE
syn keyword cobolDataClause PAGE-COUNTER PASSWORD POINTER POSITION POSITIVE
syn keyword cobolDataClause PRINTING PROCEDURE PROCEDURES PROCEED PROGRAM
syn keyword cobolDataClause PURGE QUEUE QUOTE QUOTES RANDOM RD RECORD
syn keyword cobolDataClause RECORDING RECORDS REDEFINES REEL REFERENCE
syn keyword cobolDataClause REFERENCES RELATIVE REMOVAL RENAMES REPLACING
syn keyword cobolDataClause REPORT REPORTING REPORTS RERUN RESERVE RESET
syn keyword cobolDataClause REVERSED REWIND RIGHT RUN SAME SD SECURITY
syn keyword cobolDataClause SEGMENT SEGMENT-LIMIT SELECT SEPARATE SEQUENCE
syn keyword cobolDataClause SEQUENTIAL SIGN SORT-MERGE SOURCE SPACE SPACES
syn keyword cobolDataClause STANDARD STANDARD-1 STANDARD-2 STATUS SUB-QUEUE-1
syn keyword cobolDataClause SUB-QUEUE-2 SUB-QUEUE-3 SUM SYMBOLIC SYNC
syn keyword cobolDataClause SYNCHRONIZED TABLE TALLYING TAPE TERMINAL
syn keyword cobolDataClause TEST TEXT TOP TRAILING TYPE UNIT UNLOCK UP
syn keyword cobolDataClause UPDATE USAGE VALUE VALUES WHEN-COMPILED WORDS
syn keyword cobolDataClause WORKING-STORAGE ZERO ZEROES ZEROS

" AS/400 & ILE COBOL Specific Extensions
syn keyword cobolAS400Keyword DATABASE WORKSTATION TRANSACTION SUBFILE
syn keyword cobolAS400Keyword EXTERNALLY-DESCRIBED-KEY FORMAT INDICATOR
syn keyword cobolAS400Keyword INDICATORS ROLLUP ROLLDOWN PRIOR FIRST LAST
syn keyword cobolAS400Keyword ATTRIBUTE COMMITMENT CONTROL LIKE
syn keyword cobolAS400Keyword PROCEDURE-POINTER LINKAGE PROCEDURE PROGRAM
syn keyword cobolAS400Keyword RETURNING OMITTED BY REFERENCE CONTENT VALUE
syn keyword cobolAS400Keyword PARAGRAPH-NAME-1

" Intrinsic Functions (ILE COBOL V4R4)
syn keyword cobolFunction FUNCTION ACOS ANNUITY ASIN ATAN CHAR COS
syn keyword cobolFunction CURRENT-DATE DATE-OF-INTEGER DAY-OF-INTEGER
syn keyword cobolFunction FACTORIAL INTEGER INTEGER-OF-DATE INTEGER-OF-DAY
syn keyword cobolFunction INTEGER-PART LENGTH LOG LOG10 LOWER-CASE MAX
syn keyword cobolFunction MEAN MEDIAN MIDRANGE MIN MOD NUMVAL NUMVAL-C
syn keyword cobolFunction ORD ORD-MAX ORD-MIN PRESENT-VALUE RANDOM RANGE
syn keyword cobolFunction REM REVERSE SIN SQRT STANDARD-DEVIATION SUM
syn keyword cobolFunction TAN UPPER-CASE VARIANCE WHEN-COMPILED

" ============================================================================
" 5. PIC Clauses, Literals, Numbers & Operators
" ============================================================================
" PICTURE / PIC clause and format string
syn match ilecobolPicClause #\<\(PIC\|PICTURE\)\(\s\+IS\)\?\s\+[ABEGPSVXZ90+\-*$.,/()CRDB]\+\c#

" Strings (single and double quoted, including hex/boolean/DBCS prefixes X"...", B"...", G"...", N"...")
syn region cobolString start=/[XBGN]\?"/ skip=/""/ end=/"/
syn region cobolString start=/[XBGN]\?'/ skip=/''/ end=/'/

" Numeric literals
syn match cobolNumber /\<[+-]\?\d\+\(\.\d\+\)\?\>/

" Operators & Punctuation
syn match cobolOperator /[=<>+\-\*\/]\|\*\*/

" ============================================================================
" 6. Highlight Links
" ============================================================================
hi def link cobolSeqNum         LineNr
hi def link cobolIndicator      Normal
hi def link cobolCommentLine    Comment
hi def link cobolDebugLine      SpecialComment
hi def link cobolContinuation   Special
hi def link cobolRightMargin    Comment

hi def link cobolDivision       Title
hi def link cobolSection        Title
hi def link cobolHeader         PreProc
hi def link cobolLevelNumber    Type

hi def link cobolDirective      PreProc
hi def link cobolCopyDDS        Include
hi def link cobolExecSQL        PreProc

hi def link cobolStatement      Statement
hi def link cobolScopeEnd       Statement
hi def link cobolConditional    Conditional
hi def link cobolDataClause     Keyword
hi def link cobolAS400Keyword   Special
hi def link cobolFunction       Function

hi def link cobolPicClause      Type
hi def link cobolString         String
hi def link cobolNumber         Number
hi def link cobolOperator       Operator

let b:current_syntax = "cobol"

let &cpo = s:cpo_save
unlet s:cpo_save


## Instruction to Run YACC Programs

### These set of codes use a combination of LEX and YACC to perform lexical analysis and parsing.

Both LEX and YACC are tools used in compiler construction to generate lexical analyzers and parsers, respectively. So both files are required to run the program successfully.

To run YACC programs, follow these steps:

- yacc -d <filename>.y
- lex <filename>.l
- gcc y.tab.c lex.yy.c
- ./a.out
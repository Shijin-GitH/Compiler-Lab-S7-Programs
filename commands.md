## YACC Programs

- yacc -d filename.y
- lex filename.l
- gcc y.tab.c lex.yy.c
- ./a.out

## Lex Programs

### Input from file

- lex filename.l
- gcc lex.yy.c
- ./a.out < input.txt

### Input from terminal

- lex filename.l
- gcc lex.yy.c
- ./a.out 

## C Programs

- gcc filename.c
- ./a.out
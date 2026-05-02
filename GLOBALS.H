#ifndef _GLOBALS_H_
#define _GLOBALS_H_

#include <stdio.h>
#include <stdlib.h>
#include <string.h>

extern int lineno;

typedef enum {
    ENDFILE, ERROR,
    INT, VOID, IF, ELSE, WHILE, RETURN,
    ASSIGN, EQ, NEQ, LT, LE, GT, GE, PLUS, MINUS, TIMES, OVER,
    SEMI, COMMA, LPAREN, RPAREN, LBRACKET, RBRACKET, LBRACE, RBRACE,
    ID, NUM
} TokenType;

extern FILE* yyin;

#endif
%{
#include "GLOBALS.H"
#include "UTIL.H"
#include "SCAN.H"

int lineno = 1;
%}

digit       [0-9]
number      {digit}+
letter      [a-zA-Z]
identifier  {letter}({letter}|{digit})*
whitespace  [ \t\r]+
newline     \n

%%
"/*"([^*]|(\*+[^*/]))*\*+"/" { /* skip comments */ }
{newline}       { lineno++; }
{whitespace}    { /* skip whitespace */ }

"int"           { return INT; }
"void"          { return VOID; }
"if"            { return IF; }
"else"          { return ELSE; }
"while"         { return WHILE; }
"return"        { return RETURN; }

"=="            { return EQ; }
"!="            { return NEQ; }
"<="            { return LE; }
">="            { return GE; }
"<"             { return LT; }
">"             { return GT; }
"="             { return ASSIGN; }
"+"             { return PLUS; }
"-"             { return MINUS; }
"*"             { return TIMES; }
"/"             { return OVER; }

";"             { return SEMI; }
","             { return COMMA; }
"("             { return LPAREN; }
")"             { return RPAREN; }
"["             { return LBRACKET; }
"]"             { return RBRACKET; }
"{"             { return LBRACE; }
"}"             { return RBRACE; }

{identifier}    { return ID; }
{number}        { return NUM; }
.               { return ERROR; }
%%

int yywrap() { return 1; }

TokenType getToken(void) {
    return yylex();
}

int main(int argc, char *argv[]) {
    if (argc > 1) {
        FILE *file = fopen(argv[1], "r");
        if (!file) {
            fprintf(stderr, "Could not open %s\n", argv[1]);
            exit(1);
        }
        yyin = file;
    } else {
        printf("Please provide an input file.\n");
        return 1;
    }
    
    TokenType token;
    while ((token = getToken()) != 0) {
        printToken(token, yytext);
    }
    return 0;
}
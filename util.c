#include "UTIL.H"

void printToken(TokenType token, const char* lexeme) {
    switch (token) {
        case INT: case VOID: case IF: case ELSE: case WHILE: case RETURN:
            printf("Keyword: %s\n", lexeme); break;
        case ASSIGN: printf("Assign: %s\n", lexeme); break;
        case EQ: case NEQ: case LT: case LE: case GT: case GE:
            printf("Comparison Operator: %s\n", lexeme); break;
        case PLUS: case MINUS: case TIMES: case OVER:
            printf("Arithmetic Operator: %s\n", lexeme); break;
        case SEMI: case COMMA: case LPAREN: case RPAREN: 
        case LBRACKET: case RBRACKET: case LBRACE: case RBRACE:
            printf("Delimiter: %s\n", lexeme); break;
        case ID: printf("ID: %s\n", lexeme); break;
        case NUM: printf("NUM: %s\n", lexeme); break;
        case ERROR: printf("ERROR: Unrecognized character '%s' at line %d\n", lexeme, lineno); break;
        default: printf("Unknown token\n");
    }
}
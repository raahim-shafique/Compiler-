%{
#include <stdio.h>
FILE *outFile;
%}
%option yylineno
%%
"+="|"=="|"+"|"="|"%"|"*"|"/"|"<"|">"		{fprintf(outFile,"Line %d: operator-> %s\n",yylineno,yytext);printf("Line %d: operator-> %s\n",yylineno,yytext);}
[0-9]+(.[0-9]+)?([eE][+-]?[0-9]+)?		{fprintf(outFile,"Line %d: Number-> %s\n",yylineno,yytext);printf("Line %d: Number-> %s\n",yylineno,yytext);}
ginti|isharia|lafz|jay|nahito|jadontak|roko|agaychalo|moro|sach|jhoot|wikhao|mukh|khali|chakkar|jhanda {fprintf(outFile,"Line %d:Keywords->%s\n",yylineno,yytext);printf("Line %d: Keywords-> %s\n",yylineno,yytext);}
[a-z]+[a-zA-Z0-9_]*		{fprintf(outFile,"Line %d: Identifier-> %s\n",yylineno,yytext);printf("Line %d: Identifier-> %s\n",yylineno,yytext);}
##[^\n]*|"/-"(.|\n)*?"-/"	{/*ignore comments*/}
\"([^"\\]|\\.)*\"|\'([^'\\]|\\.)*\'               {fprintf(outFile,"Line %d: string-> %s\n",yylineno,yytext);printf("Line %d: string-> %s\n",yylineno,yytext);}
[(),;[\]{}]                     {fprintf(outFile,"Line %d: punctuation-> %s\n",yylineno,yytext);printf("Line %d: punctuation-> %s\n",yylineno,yytext);}
[ \t]+				{/* ignore */}
\n				{/*ignore line increment*/}
.				{fprintf(outFile,"Line %d: Error-> %s\n",yylineno,yytext);printf("Line %d: Error-> %s\n",yylineno,yytext);}

%%


int main(int argc,char **argv){
if (argc<3){
fprintf(stderr,"Usage: %s <input_file> <output_file>\n",argv[0]);
return 1;}

FILE *inFile =fopen(argv[1],"r");
outFile = fopen(argv[2],"w");
if(!outFile){
printf("erroe");
fclose(yyin);
return 1;}
printf ("Reading from: %s\n",argv[1]);
printf ("writing to: %s\n",argv[2]);
yyin=inFile;
yylex();
fclose(inFile);
fclose(outFile);
return 0;
}

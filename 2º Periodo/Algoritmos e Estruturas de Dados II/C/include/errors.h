#ifndef ERRORS_H
#define ERRORS_H

// -- Invalid <param> errors
void mallocErr(char* s);
void nullErr(char* s);

// -- Overflow & Underflow
void overflow(char* s);
void underflow(char* s);

// -- Trees: Dupe invalid insertion
void duplicateErr(char* s);

#endif

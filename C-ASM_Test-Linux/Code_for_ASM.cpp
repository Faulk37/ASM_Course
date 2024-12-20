// Test code in C++ to be converted into asm //

#include <stdio.h>

char* msg = "Enter a number: ";             // create user input messages and store to variable
char* msg2 = "Looping %d of %d\n";
char* format="%d";                          // set out variables here and then format to integers with %d
int num = 0;                                // set the default valuve of of the integer to 0

int main()
{
    int i;
    
    printf(msg);                           // char == character and can only hold 1 character by default
    scanf(format, &num);

    i=0;
    do                                      // Start our do loop to pint the msg var, the int var and numb var and then increase its value on each pass i++
    {
        printf(msg2, i, num);
        i++;
    } while (i < num);                      // We use the while loop to break the do loop with the condition i var is less than the num var, if false break/stop
    return 0;                               // reture 0 or stop the porgramm and reset
    
}
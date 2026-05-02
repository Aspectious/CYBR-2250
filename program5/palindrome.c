// ============================================================
//
// palindrome.c
//
// Written by Griffin Siebert
// Class - CYBR 2250
//
// ============================================================

#define IN_SIZE     100
#define TRUE        1
#define FALSE       0
#define READ        0
#define STDOUT      1

// ============================================================
//
// Tie in functions for the simulator.
//
// ============================================================

int swi_open( const char *name, int mode );
void swi_close( int );
int swi_read( int fd, char *dest, int max_bytes );
void swi_write( int fd, char *str );

__asm( "\n\n\n"
     "@ ============================\n"
     "@ Some glue logic for ARMsim\n"
     "@ ============================\n"
     "swi_open:        swi   0x66\n"
     "                 mov   pc, lr\n\n"
     "swi_close:       swi   68\n"
     "                 mov   pc, lr\n\n"
     "swi_read:        swi   0x6a\n"
     "                 mov   pc, lr\n\n"
     "swi_write:       swi   0x69\n"
     "                 mov   pc, lr\n\n"
     );

// ============================================================
//
// Start here... Variables are global to make it easier on folks.
//
// ============================================================

char buffer[ IN_SIZE ];

int main( int ac, char *av[] )
{
    int bytes_read;
    // I'm a bit crazier about my armsim location, sadly.
    //int fd = swi_open( "Z:\\home\\aspectious\\dev\\CYBR2250\\program5\\pal.txt", READ );

    // I had AI generate a gigantic file full of possible palindromes for me. This is just a commented out
    // reference to that file.
    int fd = swi_open( "Z:\\home\\aspectious\\dev\\CYBR2250\\program5\\palindrome_test_input.txt", READ );

    if ( fd < 0 )
    {
        swi_write( STDOUT, "I could not open the file...\n" );
        return( 1 ); // Error
    }

    // Read each line and decide if it is a palindrome...
    // The ARMsim call will take a newline off the end of the string. 
    while ( ( bytes_read = swi_read( fd, buffer, IN_SIZE - 1 ) ) > 0 )
    {
        // A flag to set to false if it is not a palindrome.
        int pal = TRUE;
        
        // Make sure there is a null at the end
        buffer[ bytes_read ] = '\0';
        
        swi_write( STDOUT, "Testing: " );
        swi_write( STDOUT, buffer );
        swi_write( STDOUT, "\n" );

        // Take out the spaces

        // Initially I wanted to iterate several times through the data with several arrays to remove all the non-letters,
        // but settled on just using one.
        // If the letter falls within the lowercase category (0x61-0x7A) we subtract 0x20 from the byte.
        char trimmed[IN_SIZE]; // In case of oops, all letters
        int trimmed_size = 0;
        for (int i = 0; i < IN_SIZE; i++) {
            char ch = buffer[i];
            if (ch == '\0') {
                // If we hit the null terminator we can just forget about it
                trimmed[trimmed_size] = '\0';
                break;
            }
            if ((ch >= 'a' && ch <= 'z')) {
                // If it is a lowercase letter, uppercase it and add it to the trimmed buffer. Then increment by one.
                trimmed[trimmed_size] = (ch - 0x20);
                trimmed_size++;
            }
            if (ch >= 'A' && ch <= 'Z') { // Same as before but without the extra step.
                trimmed[trimmed_size] = (ch);
                trimmed_size++;
            }
        }
        trimmed[trimmed_size] = '\0'; // Makes sure there is an end terminator
        swi_write( STDOUT, "Trimmed Buffer: ");
        swi_write( STDOUT, trimmed );
        swi_write( STDOUT, "\n" );

        // Checking string
        // For this, I went with a meet-in-the-middle type of strategy.
        // We use the length of the array minus one, and index 0, and then go through
        // each letter to see if they match in a mirrored fashion.
        // If one doesn't, it's immediately discareded and marked as false.

        // Luckily, we can determine when to stop by cutting the trimmed_size in two.
        // C truncates integer division so it automatically floors the number for us.
        int stop_index = trimmed_size / 2;
        for (int i=0; i<stop_index + 1; i++) {
            int mirrored_index = trimmed_size-1-i;
            char chleft = trimmed[i];
            char chright = trimmed[mirrored_index];
            if (chleft == chright) continue; // Keep going if its equal
            else {
                pal = FALSE; // Mark as trash if it is not so great of a string
            }
        }

        // And?
        swi_write( STDOUT, pal ? "It IS!!!\n\n" : "Alas, no...\n\n" );
    }
    
    swi_close( fd );
    return( 0 );
}


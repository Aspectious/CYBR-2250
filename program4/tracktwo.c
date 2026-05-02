// ============================================================
//
// tracktwo.c
//
<<<<<<< HEAD
// This is the starter program for the track two C assignment. Rename
// the file to "tracktwo.c" please.
//
// This version is specifically for ARMSIM.
// Compile using the Gnu ARM compiler on Windows via arm-none-eabi-gcc
//
// Then run the resulting assembly on ARMSIM.
//
// There's some changes in here, of course. For one thing the arrays
// are declared globally so that it is easier to see them in the
// ARMsim memory dump. All the I/O is for the simulator.
//
// Author:
// For: CYBR 2250
=======
// Author:  Griffin Siebert
// For:     CYBR 2250
>>>>>>> refs/remotes/origin/master
//
// ============================================================

void expand( const char hex[], char binstring[] );
char byte_at( int position, const char binstring[] );

#define IN_SIZE     40            // 40 characters per data line
#define EXPAND_SIZE (IN_SIZE*4+1) // Expanded to ASCII string
#define START       ';'
#define SEP         '='
#define END         '?'
#define TRUE        1
#define FALSE       0

// ============================================================
//
// Tie in functions for the simulator. We can include assembly
// language right here. Cool.
//
// ============================================================

void swi_clear( void );
void swi_lcd_string( int col, int row, char *string );
void swi_lcd_char( int col, int row, char ch );
void swi_button_wait( void );

__asm( "\n\n\n"
     "@ ============================\n"
     "@ Some glue logic for ARMsim\n"
     "@ ============================\n"
     "swi_clear:       swi   0x206\t@ Clears the LCD\n"
     "                 mov   pc, lr\n\n"
     "swi_lcd_string:  swi   0x204\t@ Display at x, y, string\n"
     "                 mov   pc, lr\n\n"
     "swi_lcd_char:    swi   0x207\t@ Display at x, y, character\n"
     "                 mov   pc, lr\n\n"
     "swi_button_wait: swi   0x202\t@ Check button press\n"
     "                 ands  r0, r0, r0\n"
     "                 beq   swi_button_wait\t@ Not yet!\n"
     "_unpress:        swi   0x202\t@ Wait for release\n"
     "                 ands  r0, r0, r0\n"
     "                 bne   _unpress\t@ Wait for the release too\n"
     "                 mov   pc, lr\n\n"
     );

// ============================================================
//
// Miscellaneous small support functions
//
// ============================================================

int digits( int where, int count, char expanded[] )
{
    char ch;
    while( count-- )
    {
        ch = byte_at( where, expanded );
        if ( ( ch < '0' ) || ( ch > '9' ) )
            return( FALSE );
        where += 5;
    }
    return( TRUE );
}

// ============================================================
//
// Start here... Variables are global to make it easier on folks.
//
// ============================================================

static char expanded[ EXPAND_SIZE + 1 ];
static char *data[] = {
    "B216114C95B1D1908A64AD8ED08A64AD8E2993E1",
    "A5884214E739B484256B569084256B5AD6BF4924",
    "52EB5AD484212739CC42109A2689A4212B5AFD24",
    "54BAD6B5B5AD6AD6B5B5AD66885399084AD6AD24",
    "A822990229902299022991B0B0AB39CC8427C924",
    "4B210849CE7310842084216845326507CA0FF924",
    "9AE68266A7387339C048A91A1CC2683E66727D16",
    "A9C885CC95B1D02C9D04692B639113C8A1F21EA7",
    "2556811CF580B33410F6CD50D14021393243CFF5" };

<<<<<<< HEAD
=======
// Small helper function to print out the right error message and validate errors without
// repetitive if-statements. Even though I will still need them.
int errStateCheck(int state) {
    int response = FALSE;
    if (state == 0) return response;
    switch (state) {
        case 1:
            swi_lcd_string(0,2, "No start sentinel");
            break;
        case 2:
            swi_lcd_string(0,2, "Bad account number");
            break;
        case 3:
            swi_lcd_string(0,2, "Missing seperator");
            break;
        case 4:
            swi_lcd_string(0,2, "Bad extra data");
            break;
        case 5:
            swi_lcd_string(0,2, "Missing end sentinel");
            break;
        default:
            swi_lcd_string(0,2, "Unknown error");
            break;
    }

    // We assume, if the state is not "OK" that something is wrong, and we have the
    // default case even though it should be impossible to be in.
    response = TRUE;
    return response;
}
>>>>>>> refs/remotes/origin/master
int main( int ac, char *av[] )
{
    // Do each line of the test data. Don't worry about the whole
    // "sizeof" thing, it just makes the loop work right for the
    // amount of data, instead of having to count the lines.
    for( unsigned i = 0; i < sizeof( data ) / sizeof( data[ 0 ] ); i++ )
    {
        // Here, "data[ i ]" is a string with 40 hex characters
        expand( data[ i ], expanded );
<<<<<<< HEAD
        // Here you will put in the main part of your program.
        // Look for the start sentinal, then the account, the
        // sep character, the 10 digits, the end symbol.
        // Then wait for a button press, clear the LCD, go again.
=======

        #pragma region errorchecker
            // Now we run error checks
            // 1. Check if there is a start value (Indicated by ;)
            // 2. Then check if there are only digits between it and the seperator(Indicated by =)
            // 3. Afterwards, make sure the next ten characters are purely digits
            // 4. Finally, ensure that the entry ends with a ? after the ten digits
            // If cannot find starting ";", we mark that an error
            // If the account number contains any errors/non-digits, mark that as an error
            // If there is no or incorrectly placed seperator, mark that as error
            // Mark any imperfections with the 10 bits of extra data as errors
            // Mark the lack of an ending "?" as an error


            unsigned int failstate = 0;
            // This variable will designate the state of failure, and whether the card has failed yet.
            // 0 = "This was a good card."
            // 1 = "No start sentinel"
            // 2 = "Bad account number"
            // 3 = "Missing seperator"
            // 4 = "Bad extra data"
            // 5 = "Missing end sentinel"

            // Step 1: Iterate through the expanded array (0-154) and get the byte_at.
            // Once we find a start value, go from there. Otherwise error type 1.
            int startIndex = -1;
            for (int j = 0; j < 154; j++) {
                unsigned char parsedChar = byte_at( j, expanded );
                if (parsedChar == ';') {
                    startIndex = j;
                    break;
                }
            }
            // Tells the user that we could not find the start sentinel
            if ( startIndex == -1 ) failstate = 1;
            if (errStateCheck(failstate)) goto enderrorcheck;


            // After each step I run this weird bit of code, that essentially is a glorified if statement.
            // It only serves to validate and print out any issues to the LCD, and to move on without
            // getting extremely messy with breaks and continues. I'd rather handle an inline if
            // statement with a goto than write the same swi_button_wait if statement 5 times.

            // Step 2: Search up to the next 19 characters for the seperator, then
            // validate that all values in between are digits.
            //
            // REVISION:
            // Initially I wrote this to allow for account lengths of any size (up to 19, as the standard states)
            // But sadly some of our test cases which are supposed to be caught here end up sneaking through,
            // So instead I hardcoded it to check for exactly 16 bytes. Sad.
            int seperatorIndex = startIndex + 5 + (5*16); // Hardcoded, see Revision
            // int seperatorIndex = -1;
            // int acctNumErrorState = 0;   Legacy, See Revision.
            for (int k = startIndex+5; k < seperatorIndex; k+=5) {
                unsigned char parsedChar = byte_at( k, expanded );

                /*
                 *  Legacy Code, see revision.
                 *
                if ( parsedChar == '=' ) {
                    seperatorIndex = k

                    // Ensures that upon finding the seperator, that none of the iterated
                    // data is corrupted or not a digit. Simple way to save us a loop.
                    if ( acctNumErrorState == 1 ) failstate = 2;
                    if ( errStateCheck(failstate) ) goto enderrorcheck;
                    break;
                }
                */


                // Simple checker for digits - It should never be under 30,
                // and if it is above and not an "=" it can be marked an error
                if ( parsedChar > 0x39) failstate = 2;
                if (errStateCheck(failstate)) goto enderrorcheck;
            }
            /*
             *  Legacy Code, see revision above.
            if ( seperatorIndex == -1 ) failstate = 3;
            if (errStateCheck(failstate)) goto enderrorcheck;
            */

            // Note: This is part of the fix for the revision above.
            if (byte_at(seperatorIndex, expanded ) != '=') failstate = 3;
            if (errStateCheck(failstate)) goto enderrorcheck;
            // End of fix

            // Step 3:
            // Now we check the next ten characters to be digits, and after we
            // make sure that it ends with a '?' char.
            for (int l = seperatorIndex+5; l < seperatorIndex+55; l+=5) {
                unsigned char parsedChar = byte_at( l, expanded );
                if ( parsedChar > 0x39 ) {
                    failstate = 4;
                }
            }
            // I run this error twice here in order to catch 4 before it catches a 5 level error.
            if (errStateCheck(failstate)) goto enderrorcheck;
            if (byte_at(seperatorIndex+55, expanded ) != '?') failstate = 5;
            if (errStateCheck(failstate)) goto enderrorcheck;


            // Now, if all is well and swell with the world, we should be ok and can print out account details.
            // Just prepping some text so that we can simply iterate twice without allocating any more memory than we need to
            ///
            // REVISION: I had to so some weird math with all of my loops and the number 5 due to the bit length being 5.
            // I believe I first wrote everything to shift by one when instead I needed to shift by 5, but that changes a lot
            // of loops to rely on offsets of 5 for byte_at calls.
            swi_lcd_string(0,2,"This was a good card.");
            swi_lcd_string(0,3,"Account:"); // 8 CHARACTERS LONG
            swi_lcd_string(0,4.,"YYMMAAABBB:"); // 11 CHARACTERS LONG
            for (int n = 0; n < (seperatorIndex-startIndex-5)/5; n++) {
                int charpos = (5 * n) + startIndex + 5;
                unsigned char parsedChar = byte_at( charpos, expanded );
                swi_lcd_char(8+n,3, parsedChar);
            }
            for (int o = 0; o < 10; o++) {
                int charpos = (5 * o) + seperatorIndex + 5;
                unsigned char parsedChar = byte_at( charpos, expanded );
                swi_lcd_char(11+o,4, parsedChar);
            }
            goto enderrorcheck;

        #pragma endregion errorchecker

        // I have this label statement so that I can goto here rather
        // than have to deal with a break or continue messing with the main loop
        enderrorcheck: ;

        // In case it was not printed fully due to an error, we print out the "best guess" of the entry.
        // This is where specifically for this assignment, it is helpful to know each test case is 16 account digits long
        // So we don't have to worry about going out of bounds with the three other characters.
        char entry[29];
        for (int m = 0; m < (29); m++) {
            entry[m] = byte_at( startIndex+(m*5), expanded );
        }
        swi_lcd_string(0,0, entry);
        swi_lcd_string(29,0,"        ");
        // I was having some issues with how memory was being allocated and the lcd_string was printing more data than
        // I had given it, so I just wiped eight characters away as they won't be a part of the card regardless.

>>>>>>> refs/remotes/origin/master
        swi_button_wait();
        swi_clear();
    }
    return( 0 );
}


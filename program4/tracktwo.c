// ============================================================
//
// tracktwo.c
//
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

int main( int ac, char *av[] )
{
    // Do each line of the test data. Don't worry about the whole
    // "sizeof" thing, it just makes the loop work right for the
    // amount of data, instead of having to count the lines.
    for( unsigned i = 0; i < sizeof( data ) / sizeof( data[ 0 ] ); i++ )
    {
        // Here, "data[ i ]" is a string with 40 hex characters
        expand( data[ i ], expanded );
        // Here you will put in the main part of your program.
        // Look for the start sentinal, then the account, the
        // sep character, the 10 digits, the end symbol.
        // Then wait for a button press, clear the LCD, go again.
        swi_button_wait();
        swi_clear();
    }
    return( 0 );
}


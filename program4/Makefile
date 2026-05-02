############################################################
# Quick Makefile for assignment 4, the track two combined.
############################################################

# Sometimes there's an issue wher you need a leading underscore
# on a function name. The option is -fleading-underscore

CC=arm-none-eabi-gcc
COPT=-Wall -std=c1x -pedantic

tracktwo.s :	tracktwo.c support.s
	$(CC) $(COPT) -S tracktwo.c

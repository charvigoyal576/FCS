CC = gcc
CFLAGS = -Wall
OBJ = main.o greet.o

app: $(OBJ)
	$(CC) $(CFLAGS) -o app $(OBJ)

main.o: main.c greet.h
	$(CC) $(CFLAGS) -c main.c

greet.o: greet.c greet.h
	$(CC) $(CFLAGS) -c greet.c

clean:
	rm -f *.o app

# Usage: make file=Fork
run:
	gcc $(file).c -o $(file)
	./$(file)
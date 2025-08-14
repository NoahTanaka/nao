CFLAGS=-std=c11 -g -static

nao: nao.c

test: nao
	./test.sh

clean:
	rm -f nao *.o *~ tmp*

.PHONY: test clean
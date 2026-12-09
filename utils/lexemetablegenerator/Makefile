SRCS = $(patsubst %.s,%.o,$(shell find ./*.s))

%.o: %.s
	nasm -felf64 $< -o $@ -g

default: hashtable clean

debug: hashtable clean
	gdb -ex "layout asm" -ex "layout r" -ex "set disassembly-flavor intel" -ex "b _start" -ex "run" --args ./$< 

hashtable: $(SRCS)
	ld $^ -o $@

clean: 
	rm ./*.o



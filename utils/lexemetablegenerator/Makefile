SRCS = $(patsubst %.s,%.o,$(shell find ./*.s))

%.o: %.s
	nasm -felf64 $< -o $@ -g

default: hash clean

debug: hash clean
	gdb -ex "layout asm" -ex "layout r" -ex "set disassembly-flavor intel" -ex "b _start" -ex "run" --args ./$< lexemetable

hash: $(SRCS)
	ld $^ -o $@

clean: 
	rm ./*.o



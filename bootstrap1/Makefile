SRCS = $(patsubst %,./build/%,$(patsubst %.s,%.o,$(shell find *.s)))
TESTSRCS = $(subst ./test/,./build/,$(patsubst %.s,%.o,$(shell find ./test/*.s)))

build/%.o: %.s
	nasm $< -o $@ -felf64 -g

build/%.o: test/%.s
	nasm $< -o $@ -felf64 -g

default: $(SRCS) plang clean
test: plang-test clean 

debug: plang-test clean
	gdb -ex "layout asm" -ex "layout r" -ex "set disassembly-flavor intel" -ex "b _start" -ex "run" --args ./build/$<

plang: $(SRCS) 
	ld $^ -o ./build/$@

plang-test: $(SRCS) $(TESTSRCS)
	ld $^ -o ./build/$@
clean: 
	rm ./build/*.o



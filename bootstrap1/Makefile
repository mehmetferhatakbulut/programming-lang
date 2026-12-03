SRCS = $(patsubst %,./build/%,$(patsubst %.s,%.o,$(shell find *.s)))

build/%.o: %.s
	nasm $< -o ./$@ -felf64

default: plang clean

plang: $(SRCS)
	ld $^ -o ./build/$@
clean:
	rm ./build/*.o
test:

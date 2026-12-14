CXX      ?= g++
CXXFLAGS ?= -Wall -Werror -std=c++17 -g -O
LDLIBS   := -lmcpp

SRCS := Maze.cpp Agent.cpp Menu.cpp Vect2D.cpp mazeRunner.cpp
OBJS := $(SRCS:.cpp=.o)
DEPS := $(OBJS:.o=.d)

.PHONY: all clean test

all: mazeRunner

mazeRunner: $(OBJS)
	$(CXX) $(CXXFLAGS) -o $@ $^ $(LDLIBS)

# -MMD -MP writes a .d file per object so header changes trigger rebuilds
%.o: %.cpp
	$(CXX) $(CXXFLAGS) -MMD -MP -c $< -o $@

# Needs a running Spigot server with the ELCI plugin (see README)
test: mazeRunner
	./run_tests.sh

clean:
	rm -f mazeRunner $(OBJS) $(DEPS)
	rm -rf Tests/out

-include $(DEPS)

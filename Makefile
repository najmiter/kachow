CXX = g++
CXXFLAGS = -std=c++23 -Wall -Wextra

TARGET = main
SOURCES = main.cpp

RAYLIB_PATH = ./raylib
RAYLIB_SRC = $(RAYLIB_PATH)/src
RAYLIB_LIB = $(RAYLIB_SRC)/libraylib.a

INCLUDES = -I$(RAYLIB_PATH)/src -I./raylib-cpp/src
LIBS = -L$(RAYLIB_SRC) -lraylib

ifeq ($(shell uname), Darwin)
    LIBS += -framework OpenGL -framework IOKit -framework Cocoa -framework CoreVideo
endif

ifeq ($(shell uname), Linux)
    LIBS += -lGL -lm -lpthread -ldl -lrt -lX11
endif

all: $(TARGET)

$(TARGET): $(RAYLIB_LIB) $(SOURCES)
	$(CXX) $(CXXFLAGS) $(INCLUDES) $(SOURCES) $(LIBS) -o $(TARGET)

$(RAYLIB_LIB):
	@echo "Building raylib library..."
	$(MAKE) -C $(RAYLIB_SRC)

clean:
	rm -f $(TARGET)

clean-raylib:
	$(MAKE) -C $(RAYLIB_SRC) clean

clean-all: clean clean-raylib

run: $(TARGET)
	./$(TARGET)

rebuild: clean-all all

help:
	@echo "Available targets:"
	@echo "  all         - Build the project (default)"
	@echo "  $(TARGET)   - Build the main executable"
	@echo "  clean       - Remove executable"
	@echo "  clean-raylib- Clean raylib build files"
	@echo "  clean-all   - Clean everything"
	@echo "  run         - Build and run the executable"
	@echo "  rebuild     - Clean and rebuild everything"
	@echo "  help        - Show this help message"

.PHONY: all clean clean-raylib clean-all run rebuild help

CXX = g++
CXXFLAGS = -Wall -Wextra -std=c++17
AR = ar
ARFLAGS = rcs

all: libcalculator.a

libcalculator.a: calculator.o
	$(AR) $(ARFLAGS) libcalculator.a calculator.o

calculator.o: calculator.cpp calculator.h
	$(CXX) $(CXXFLAGS) -c calculator.cpp

clean:
	rm -f *.o *.a

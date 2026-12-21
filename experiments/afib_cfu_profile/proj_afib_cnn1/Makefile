# Proyecto CFU Playground (VexRiscv + TFLM C++) para perfilar AFib CNN1 INT8 operador por operador.
# Uso en Docker cfu-playground:latest:
#   make TARGET=digilent_arty RUN_MENU_ITEMS="3 1" run-renode

export DEFINES :=

# Optimizacion de rendimiento (mismo modo que benchmarks oficiales de CFU Playground)
DEFINES += NDEBUG

# Modelo XLR8ML AFib CNN1 INT8 (prior-calibrado, arena 128 KB en src/tflite.cc)
DEFINES += INCLUDE_MODEL_AFIB_CNN1

# Ocultar puntos de progreso durante Invoke() para salida CSV limpia de MicroProfiler
DEFINES += HIDE_PROGRESS_DOTS

# NO definir NPROFILE: necesitamos la tabla Event,Tag,Ticks de MicroProfiler

RUN_MENU_ITEMS ?= 3 1

include ../proj.mk

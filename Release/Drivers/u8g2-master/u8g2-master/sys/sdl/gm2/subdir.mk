################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (10.3-2021.10)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../Drivers/u8g2-master/u8g2-master/sys/sdl/gm2/item.c \
../Drivers/u8g2-master/u8g2-master/sys/sdl/gm2/main.c \
../Drivers/u8g2-master/u8g2-master/sys/sdl/gm2/mapgen.c \
../Drivers/u8g2-master/u8g2-master/sys/sdl/gm2/u8g2_d_tga.c \
../Drivers/u8g2-master/u8g2-master/sys/sdl/gm2/ugl_arrays.c \
../Drivers/u8g2-master/u8g2-master/sys/sdl/gm2/ugl_bc.c \
../Drivers/u8g2-master/u8g2-master/sys/sdl/gm2/ugl_error.c \
../Drivers/u8g2-master/u8g2-master/sys/sdl/gm2/ugl_main.c \
../Drivers/u8g2-master/u8g2-master/sys/sdl/gm2/ugl_parse.c 

OBJS += \
./Drivers/u8g2-master/u8g2-master/sys/sdl/gm2/item.o \
./Drivers/u8g2-master/u8g2-master/sys/sdl/gm2/main.o \
./Drivers/u8g2-master/u8g2-master/sys/sdl/gm2/mapgen.o \
./Drivers/u8g2-master/u8g2-master/sys/sdl/gm2/u8g2_d_tga.o \
./Drivers/u8g2-master/u8g2-master/sys/sdl/gm2/ugl_arrays.o \
./Drivers/u8g2-master/u8g2-master/sys/sdl/gm2/ugl_bc.o \
./Drivers/u8g2-master/u8g2-master/sys/sdl/gm2/ugl_error.o \
./Drivers/u8g2-master/u8g2-master/sys/sdl/gm2/ugl_main.o \
./Drivers/u8g2-master/u8g2-master/sys/sdl/gm2/ugl_parse.o 

C_DEPS += \
./Drivers/u8g2-master/u8g2-master/sys/sdl/gm2/item.d \
./Drivers/u8g2-master/u8g2-master/sys/sdl/gm2/main.d \
./Drivers/u8g2-master/u8g2-master/sys/sdl/gm2/mapgen.d \
./Drivers/u8g2-master/u8g2-master/sys/sdl/gm2/u8g2_d_tga.d \
./Drivers/u8g2-master/u8g2-master/sys/sdl/gm2/ugl_arrays.d \
./Drivers/u8g2-master/u8g2-master/sys/sdl/gm2/ugl_bc.d \
./Drivers/u8g2-master/u8g2-master/sys/sdl/gm2/ugl_error.d \
./Drivers/u8g2-master/u8g2-master/sys/sdl/gm2/ugl_main.d \
./Drivers/u8g2-master/u8g2-master/sys/sdl/gm2/ugl_parse.d 


# Each subdirectory must supply rules for building sources it contributes
Drivers/u8g2-master/u8g2-master/sys/sdl/gm2/%.o Drivers/u8g2-master/u8g2-master/sys/sdl/gm2/%.su Drivers/u8g2-master/u8g2-master/sys/sdl/gm2/%.cyclo: ../Drivers/u8g2-master/u8g2-master/sys/sdl/gm2/%.c Drivers/u8g2-master/u8g2-master/sys/sdl/gm2/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m4 -std=gnu11 -DUSE_HAL_DRIVER -DSTM32F429xx -c -I../Core/Inc -I../Drivers/STM32F4xx_HAL_Driver/Inc -I../Drivers/STM32F4xx_HAL_Driver/Inc/Legacy -I../Drivers/CMSIS/Device/ST/STM32F4xx/Include -I../Drivers/CMSIS/Include -I"C:/AVSS/Tape Jig/Drivers/u8g2-master/u8g2-master/csrc" -Os -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -o "$@"

clean: clean-Drivers-2f-u8g2-2d-master-2f-u8g2-2d-master-2f-sys-2f-sdl-2f-gm2

clean-Drivers-2f-u8g2-2d-master-2f-u8g2-2d-master-2f-sys-2f-sdl-2f-gm2:
	-$(RM) ./Drivers/u8g2-master/u8g2-master/sys/sdl/gm2/item.cyclo ./Drivers/u8g2-master/u8g2-master/sys/sdl/gm2/item.d ./Drivers/u8g2-master/u8g2-master/sys/sdl/gm2/item.o ./Drivers/u8g2-master/u8g2-master/sys/sdl/gm2/item.su ./Drivers/u8g2-master/u8g2-master/sys/sdl/gm2/main.cyclo ./Drivers/u8g2-master/u8g2-master/sys/sdl/gm2/main.d ./Drivers/u8g2-master/u8g2-master/sys/sdl/gm2/main.o ./Drivers/u8g2-master/u8g2-master/sys/sdl/gm2/main.su ./Drivers/u8g2-master/u8g2-master/sys/sdl/gm2/mapgen.cyclo ./Drivers/u8g2-master/u8g2-master/sys/sdl/gm2/mapgen.d ./Drivers/u8g2-master/u8g2-master/sys/sdl/gm2/mapgen.o ./Drivers/u8g2-master/u8g2-master/sys/sdl/gm2/mapgen.su ./Drivers/u8g2-master/u8g2-master/sys/sdl/gm2/u8g2_d_tga.cyclo ./Drivers/u8g2-master/u8g2-master/sys/sdl/gm2/u8g2_d_tga.d ./Drivers/u8g2-master/u8g2-master/sys/sdl/gm2/u8g2_d_tga.o ./Drivers/u8g2-master/u8g2-master/sys/sdl/gm2/u8g2_d_tga.su ./Drivers/u8g2-master/u8g2-master/sys/sdl/gm2/ugl_arrays.cyclo ./Drivers/u8g2-master/u8g2-master/sys/sdl/gm2/ugl_arrays.d ./Drivers/u8g2-master/u8g2-master/sys/sdl/gm2/ugl_arrays.o ./Drivers/u8g2-master/u8g2-master/sys/sdl/gm2/ugl_arrays.su ./Drivers/u8g2-master/u8g2-master/sys/sdl/gm2/ugl_bc.cyclo ./Drivers/u8g2-master/u8g2-master/sys/sdl/gm2/ugl_bc.d ./Drivers/u8g2-master/u8g2-master/sys/sdl/gm2/ugl_bc.o ./Drivers/u8g2-master/u8g2-master/sys/sdl/gm2/ugl_bc.su ./Drivers/u8g2-master/u8g2-master/sys/sdl/gm2/ugl_error.cyclo ./Drivers/u8g2-master/u8g2-master/sys/sdl/gm2/ugl_error.d ./Drivers/u8g2-master/u8g2-master/sys/sdl/gm2/ugl_error.o ./Drivers/u8g2-master/u8g2-master/sys/sdl/gm2/ugl_error.su ./Drivers/u8g2-master/u8g2-master/sys/sdl/gm2/ugl_main.cyclo ./Drivers/u8g2-master/u8g2-master/sys/sdl/gm2/ugl_main.d ./Drivers/u8g2-master/u8g2-master/sys/sdl/gm2/ugl_main.o ./Drivers/u8g2-master/u8g2-master/sys/sdl/gm2/ugl_main.su ./Drivers/u8g2-master/u8g2-master/sys/sdl/gm2/ugl_parse.cyclo ./Drivers/u8g2-master/u8g2-master/sys/sdl/gm2/ugl_parse.d ./Drivers/u8g2-master/u8g2-master/sys/sdl/gm2/ugl_parse.o ./Drivers/u8g2-master/u8g2-master/sys/sdl/gm2/ugl_parse.su

.PHONY: clean-Drivers-2f-u8g2-2d-master-2f-u8g2-2d-master-2f-sys-2f-sdl-2f-gm2


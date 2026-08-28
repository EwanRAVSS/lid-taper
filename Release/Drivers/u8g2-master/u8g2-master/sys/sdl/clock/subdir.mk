################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (10.3-2021.10)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../Drivers/u8g2-master/u8g2-master/sys/sdl/clock/datecalc.c \
../Drivers/u8g2-master/u8g2-master/sys/sdl/clock/guifn.c \
../Drivers/u8g2-master/u8g2-master/sys/sdl/clock/guihal.c \
../Drivers/u8g2-master/u8g2-master/sys/sdl/clock/guimenu.c \
../Drivers/u8g2-master/u8g2-master/sys/sdl/clock/main.c \
../Drivers/u8g2-master/u8g2-master/sys/sdl/clock/menu.c 

OBJS += \
./Drivers/u8g2-master/u8g2-master/sys/sdl/clock/datecalc.o \
./Drivers/u8g2-master/u8g2-master/sys/sdl/clock/guifn.o \
./Drivers/u8g2-master/u8g2-master/sys/sdl/clock/guihal.o \
./Drivers/u8g2-master/u8g2-master/sys/sdl/clock/guimenu.o \
./Drivers/u8g2-master/u8g2-master/sys/sdl/clock/main.o \
./Drivers/u8g2-master/u8g2-master/sys/sdl/clock/menu.o 

C_DEPS += \
./Drivers/u8g2-master/u8g2-master/sys/sdl/clock/datecalc.d \
./Drivers/u8g2-master/u8g2-master/sys/sdl/clock/guifn.d \
./Drivers/u8g2-master/u8g2-master/sys/sdl/clock/guihal.d \
./Drivers/u8g2-master/u8g2-master/sys/sdl/clock/guimenu.d \
./Drivers/u8g2-master/u8g2-master/sys/sdl/clock/main.d \
./Drivers/u8g2-master/u8g2-master/sys/sdl/clock/menu.d 


# Each subdirectory must supply rules for building sources it contributes
Drivers/u8g2-master/u8g2-master/sys/sdl/clock/%.o Drivers/u8g2-master/u8g2-master/sys/sdl/clock/%.su Drivers/u8g2-master/u8g2-master/sys/sdl/clock/%.cyclo: ../Drivers/u8g2-master/u8g2-master/sys/sdl/clock/%.c Drivers/u8g2-master/u8g2-master/sys/sdl/clock/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m4 -std=gnu11 -DUSE_HAL_DRIVER -DSTM32F429xx -c -I../Core/Inc -I../Drivers/STM32F4xx_HAL_Driver/Inc -I../Drivers/STM32F4xx_HAL_Driver/Inc/Legacy -I../Drivers/CMSIS/Device/ST/STM32F4xx/Include -I../Drivers/CMSIS/Include -I"C:/AVSS/Tape Jig/Drivers/u8g2-master/u8g2-master/csrc" -Os -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -o "$@"

clean: clean-Drivers-2f-u8g2-2d-master-2f-u8g2-2d-master-2f-sys-2f-sdl-2f-clock

clean-Drivers-2f-u8g2-2d-master-2f-u8g2-2d-master-2f-sys-2f-sdl-2f-clock:
	-$(RM) ./Drivers/u8g2-master/u8g2-master/sys/sdl/clock/datecalc.cyclo ./Drivers/u8g2-master/u8g2-master/sys/sdl/clock/datecalc.d ./Drivers/u8g2-master/u8g2-master/sys/sdl/clock/datecalc.o ./Drivers/u8g2-master/u8g2-master/sys/sdl/clock/datecalc.su ./Drivers/u8g2-master/u8g2-master/sys/sdl/clock/guifn.cyclo ./Drivers/u8g2-master/u8g2-master/sys/sdl/clock/guifn.d ./Drivers/u8g2-master/u8g2-master/sys/sdl/clock/guifn.o ./Drivers/u8g2-master/u8g2-master/sys/sdl/clock/guifn.su ./Drivers/u8g2-master/u8g2-master/sys/sdl/clock/guihal.cyclo ./Drivers/u8g2-master/u8g2-master/sys/sdl/clock/guihal.d ./Drivers/u8g2-master/u8g2-master/sys/sdl/clock/guihal.o ./Drivers/u8g2-master/u8g2-master/sys/sdl/clock/guihal.su ./Drivers/u8g2-master/u8g2-master/sys/sdl/clock/guimenu.cyclo ./Drivers/u8g2-master/u8g2-master/sys/sdl/clock/guimenu.d ./Drivers/u8g2-master/u8g2-master/sys/sdl/clock/guimenu.o ./Drivers/u8g2-master/u8g2-master/sys/sdl/clock/guimenu.su ./Drivers/u8g2-master/u8g2-master/sys/sdl/clock/main.cyclo ./Drivers/u8g2-master/u8g2-master/sys/sdl/clock/main.d ./Drivers/u8g2-master/u8g2-master/sys/sdl/clock/main.o ./Drivers/u8g2-master/u8g2-master/sys/sdl/clock/main.su ./Drivers/u8g2-master/u8g2-master/sys/sdl/clock/menu.cyclo ./Drivers/u8g2-master/u8g2-master/sys/sdl/clock/menu.d ./Drivers/u8g2-master/u8g2-master/sys/sdl/clock/menu.o ./Drivers/u8g2-master/u8g2-master/sys/sdl/clock/menu.su

.PHONY: clean-Drivers-2f-u8g2-2d-master-2f-u8g2-2d-master-2f-sys-2f-sdl-2f-clock


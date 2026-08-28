################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (10.3-2021.10)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../Drivers/u8g2-master/u8g2-master/sys/sdl/menu/datecalc.c \
../Drivers/u8g2-master/u8g2-master/sys/sdl/menu/gui.c \
../Drivers/u8g2-master/u8g2-master/sys/sdl/menu/main.c \
../Drivers/u8g2-master/u8g2-master/sys/sdl/menu/menu.c 

OBJS += \
./Drivers/u8g2-master/u8g2-master/sys/sdl/menu/datecalc.o \
./Drivers/u8g2-master/u8g2-master/sys/sdl/menu/gui.o \
./Drivers/u8g2-master/u8g2-master/sys/sdl/menu/main.o \
./Drivers/u8g2-master/u8g2-master/sys/sdl/menu/menu.o 

C_DEPS += \
./Drivers/u8g2-master/u8g2-master/sys/sdl/menu/datecalc.d \
./Drivers/u8g2-master/u8g2-master/sys/sdl/menu/gui.d \
./Drivers/u8g2-master/u8g2-master/sys/sdl/menu/main.d \
./Drivers/u8g2-master/u8g2-master/sys/sdl/menu/menu.d 


# Each subdirectory must supply rules for building sources it contributes
Drivers/u8g2-master/u8g2-master/sys/sdl/menu/%.o Drivers/u8g2-master/u8g2-master/sys/sdl/menu/%.su Drivers/u8g2-master/u8g2-master/sys/sdl/menu/%.cyclo: ../Drivers/u8g2-master/u8g2-master/sys/sdl/menu/%.c Drivers/u8g2-master/u8g2-master/sys/sdl/menu/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m4 -std=gnu11 -DUSE_HAL_DRIVER -DSTM32F429xx -c -I../Core/Inc -I../Drivers/STM32F4xx_HAL_Driver/Inc -I../Drivers/STM32F4xx_HAL_Driver/Inc/Legacy -I../Drivers/CMSIS/Device/ST/STM32F4xx/Include -I../Drivers/CMSIS/Include -I"C:/AVSS/Tape Jig/Drivers/u8g2-master/u8g2-master/csrc" -Os -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -o "$@"

clean: clean-Drivers-2f-u8g2-2d-master-2f-u8g2-2d-master-2f-sys-2f-sdl-2f-menu

clean-Drivers-2f-u8g2-2d-master-2f-u8g2-2d-master-2f-sys-2f-sdl-2f-menu:
	-$(RM) ./Drivers/u8g2-master/u8g2-master/sys/sdl/menu/datecalc.cyclo ./Drivers/u8g2-master/u8g2-master/sys/sdl/menu/datecalc.d ./Drivers/u8g2-master/u8g2-master/sys/sdl/menu/datecalc.o ./Drivers/u8g2-master/u8g2-master/sys/sdl/menu/datecalc.su ./Drivers/u8g2-master/u8g2-master/sys/sdl/menu/gui.cyclo ./Drivers/u8g2-master/u8g2-master/sys/sdl/menu/gui.d ./Drivers/u8g2-master/u8g2-master/sys/sdl/menu/gui.o ./Drivers/u8g2-master/u8g2-master/sys/sdl/menu/gui.su ./Drivers/u8g2-master/u8g2-master/sys/sdl/menu/main.cyclo ./Drivers/u8g2-master/u8g2-master/sys/sdl/menu/main.d ./Drivers/u8g2-master/u8g2-master/sys/sdl/menu/main.o ./Drivers/u8g2-master/u8g2-master/sys/sdl/menu/main.su ./Drivers/u8g2-master/u8g2-master/sys/sdl/menu/menu.cyclo ./Drivers/u8g2-master/u8g2-master/sys/sdl/menu/menu.d ./Drivers/u8g2-master/u8g2-master/sys/sdl/menu/menu.o ./Drivers/u8g2-master/u8g2-master/sys/sdl/menu/menu.su

.PHONY: clean-Drivers-2f-u8g2-2d-master-2f-u8g2-2d-master-2f-sys-2f-sdl-2f-menu


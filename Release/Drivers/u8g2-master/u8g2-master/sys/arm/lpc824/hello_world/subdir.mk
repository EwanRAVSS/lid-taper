################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (10.3-2021.10)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/hello_world/delay.c \
../Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/hello_world/main.c \
../Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/hello_world/startup.c \
../Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/hello_world/sysclk.c \
../Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/hello_world/u8x8cb.c 

OBJS += \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/hello_world/delay.o \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/hello_world/main.o \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/hello_world/startup.o \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/hello_world/sysclk.o \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/hello_world/u8x8cb.o 

C_DEPS += \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/hello_world/delay.d \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/hello_world/main.d \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/hello_world/startup.d \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/hello_world/sysclk.d \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/hello_world/u8x8cb.d 


# Each subdirectory must supply rules for building sources it contributes
Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/hello_world/%.o Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/hello_world/%.su Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/hello_world/%.cyclo: ../Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/hello_world/%.c Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/hello_world/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m4 -std=gnu11 -DUSE_HAL_DRIVER -DSTM32F429xx -c -I../Core/Inc -I../Drivers/STM32F4xx_HAL_Driver/Inc -I../Drivers/STM32F4xx_HAL_Driver/Inc/Legacy -I../Drivers/CMSIS/Device/ST/STM32F4xx/Include -I../Drivers/CMSIS/Include -I"C:/AVSS/Tape Jig/Drivers/u8g2-master/u8g2-master/csrc" -Os -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -o "$@"

clean: clean-Drivers-2f-u8g2-2d-master-2f-u8g2-2d-master-2f-sys-2f-arm-2f-lpc824-2f-hello_world

clean-Drivers-2f-u8g2-2d-master-2f-u8g2-2d-master-2f-sys-2f-arm-2f-lpc824-2f-hello_world:
	-$(RM) ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/hello_world/delay.cyclo ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/hello_world/delay.d ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/hello_world/delay.o ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/hello_world/delay.su ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/hello_world/main.cyclo ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/hello_world/main.d ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/hello_world/main.o ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/hello_world/main.su ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/hello_world/startup.cyclo ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/hello_world/startup.d ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/hello_world/startup.o ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/hello_world/startup.su ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/hello_world/sysclk.cyclo ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/hello_world/sysclk.d ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/hello_world/sysclk.o ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/hello_world/sysclk.su ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/hello_world/u8x8cb.cyclo ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/hello_world/u8x8cb.d ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/hello_world/u8x8cb.o ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/hello_world/u8x8cb.su

.PHONY: clean-Drivers-2f-u8g2-2d-master-2f-u8g2-2d-master-2f-sys-2f-arm-2f-lpc824-2f-hello_world


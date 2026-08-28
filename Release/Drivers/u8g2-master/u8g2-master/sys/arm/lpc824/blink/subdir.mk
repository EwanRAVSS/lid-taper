################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (10.3-2021.10)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/blink/delay.c \
../Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/blink/main.c \
../Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/blink/startup.c \
../Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/blink/sysclk.c 

OBJS += \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/blink/delay.o \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/blink/main.o \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/blink/startup.o \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/blink/sysclk.o 

C_DEPS += \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/blink/delay.d \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/blink/main.d \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/blink/startup.d \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/blink/sysclk.d 


# Each subdirectory must supply rules for building sources it contributes
Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/blink/%.o Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/blink/%.su Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/blink/%.cyclo: ../Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/blink/%.c Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/blink/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m4 -std=gnu11 -DUSE_HAL_DRIVER -DSTM32F429xx -c -I../Core/Inc -I../Drivers/STM32F4xx_HAL_Driver/Inc -I../Drivers/STM32F4xx_HAL_Driver/Inc/Legacy -I../Drivers/CMSIS/Device/ST/STM32F4xx/Include -I../Drivers/CMSIS/Include -I"C:/AVSS/Tape Jig/Drivers/u8g2-master/u8g2-master/csrc" -Os -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -o "$@"

clean: clean-Drivers-2f-u8g2-2d-master-2f-u8g2-2d-master-2f-sys-2f-arm-2f-lpc824-2f-blink

clean-Drivers-2f-u8g2-2d-master-2f-u8g2-2d-master-2f-sys-2f-arm-2f-lpc824-2f-blink:
	-$(RM) ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/blink/delay.cyclo ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/blink/delay.d ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/blink/delay.o ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/blink/delay.su ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/blink/main.cyclo ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/blink/main.d ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/blink/main.o ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/blink/main.su ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/blink/startup.cyclo ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/blink/startup.d ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/blink/startup.o ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/blink/startup.su ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/blink/sysclk.cyclo ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/blink/sysclk.d ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/blink/sysclk.o ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/blink/sysclk.su

.PHONY: clean-Drivers-2f-u8g2-2d-master-2f-u8g2-2d-master-2f-sys-2f-arm-2f-lpc824-2f-blink


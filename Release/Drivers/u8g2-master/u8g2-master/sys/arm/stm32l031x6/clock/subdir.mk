################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (10.3-2021.10)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/clock/delay.c \
../Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/clock/guihal.c \
../Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/clock/key.c \
../Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/clock/main.c \
../Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/clock/rtc.c \
../Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/clock/summer.c \
../Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/clock/u8x8cb.c 

OBJS += \
./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/clock/delay.o \
./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/clock/guihal.o \
./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/clock/key.o \
./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/clock/main.o \
./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/clock/rtc.o \
./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/clock/summer.o \
./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/clock/u8x8cb.o 

C_DEPS += \
./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/clock/delay.d \
./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/clock/guihal.d \
./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/clock/key.d \
./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/clock/main.d \
./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/clock/rtc.d \
./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/clock/summer.d \
./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/clock/u8x8cb.d 


# Each subdirectory must supply rules for building sources it contributes
Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/clock/%.o Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/clock/%.su Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/clock/%.cyclo: ../Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/clock/%.c Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/clock/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m4 -std=gnu11 -DUSE_HAL_DRIVER -DSTM32F429xx -c -I../Core/Inc -I../Drivers/STM32F4xx_HAL_Driver/Inc -I../Drivers/STM32F4xx_HAL_Driver/Inc/Legacy -I../Drivers/CMSIS/Device/ST/STM32F4xx/Include -I../Drivers/CMSIS/Include -I"C:/AVSS/Tape Jig/Drivers/u8g2-master/u8g2-master/csrc" -Os -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -o "$@"

clean: clean-Drivers-2f-u8g2-2d-master-2f-u8g2-2d-master-2f-sys-2f-arm-2f-stm32l031x6-2f-clock

clean-Drivers-2f-u8g2-2d-master-2f-u8g2-2d-master-2f-sys-2f-arm-2f-stm32l031x6-2f-clock:
	-$(RM) ./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/clock/delay.cyclo ./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/clock/delay.d ./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/clock/delay.o ./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/clock/delay.su ./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/clock/guihal.cyclo ./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/clock/guihal.d ./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/clock/guihal.o ./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/clock/guihal.su ./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/clock/key.cyclo ./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/clock/key.d ./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/clock/key.o ./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/clock/key.su ./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/clock/main.cyclo ./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/clock/main.d ./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/clock/main.o ./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/clock/main.su ./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/clock/rtc.cyclo ./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/clock/rtc.d ./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/clock/rtc.o ./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/clock/rtc.su ./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/clock/summer.cyclo ./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/clock/summer.d ./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/clock/summer.o ./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/clock/summer.su ./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/clock/u8x8cb.cyclo ./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/clock/u8x8cb.d ./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/clock/u8x8cb.o ./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/clock/u8x8cb.su

.PHONY: clean-Drivers-2f-u8g2-2d-master-2f-u8g2-2d-master-2f-sys-2f-arm-2f-stm32l031x6-2f-clock


################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (10.3-2021.10)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/rtc_test/delay.c \
../Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/rtc_test/display.c \
../Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/rtc_test/main.c \
../Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/rtc_test/term.c \
../Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/rtc_test/u8x8cb.c 

OBJS += \
./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/rtc_test/delay.o \
./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/rtc_test/display.o \
./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/rtc_test/main.o \
./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/rtc_test/term.o \
./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/rtc_test/u8x8cb.o 

C_DEPS += \
./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/rtc_test/delay.d \
./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/rtc_test/display.d \
./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/rtc_test/main.d \
./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/rtc_test/term.d \
./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/rtc_test/u8x8cb.d 


# Each subdirectory must supply rules for building sources it contributes
Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/rtc_test/%.o Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/rtc_test/%.su Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/rtc_test/%.cyclo: ../Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/rtc_test/%.c Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/rtc_test/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m4 -std=gnu11 -DUSE_HAL_DRIVER -DSTM32F429xx -c -I../Core/Inc -I../Drivers/STM32F4xx_HAL_Driver/Inc -I../Drivers/STM32F4xx_HAL_Driver/Inc/Legacy -I../Drivers/CMSIS/Device/ST/STM32F4xx/Include -I../Drivers/CMSIS/Include -I"C:/AVSS/Tape Jig/Drivers/u8g2-master/u8g2-master/csrc" -Os -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -o "$@"

clean: clean-Drivers-2f-u8g2-2d-master-2f-u8g2-2d-master-2f-sys-2f-arm-2f-stm32l031x6-2f-rtc_test

clean-Drivers-2f-u8g2-2d-master-2f-u8g2-2d-master-2f-sys-2f-arm-2f-stm32l031x6-2f-rtc_test:
	-$(RM) ./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/rtc_test/delay.cyclo ./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/rtc_test/delay.d ./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/rtc_test/delay.o ./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/rtc_test/delay.su ./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/rtc_test/display.cyclo ./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/rtc_test/display.d ./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/rtc_test/display.o ./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/rtc_test/display.su ./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/rtc_test/main.cyclo ./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/rtc_test/main.d ./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/rtc_test/main.o ./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/rtc_test/main.su ./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/rtc_test/term.cyclo ./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/rtc_test/term.d ./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/rtc_test/term.o ./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/rtc_test/term.su ./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/rtc_test/u8x8cb.cyclo ./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/rtc_test/u8x8cb.d ./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/rtc_test/u8x8cb.o ./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x6/rtc_test/u8x8cb.su

.PHONY: clean-Drivers-2f-u8g2-2d-master-2f-u8g2-2d-master-2f-sys-2f-arm-2f-stm32l031x6-2f-rtc_test


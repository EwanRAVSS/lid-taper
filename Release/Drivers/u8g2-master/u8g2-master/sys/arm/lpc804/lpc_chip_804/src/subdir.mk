################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (10.3-2021.10)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../Drivers/u8g2-master/u8g2-master/sys/arm/lpc804/lpc_chip_804/src/gpio.c \
../Drivers/u8g2-master/u8g2-master/sys/arm/lpc804/lpc_chip_804/src/i2c.c \
../Drivers/u8g2-master/u8g2-master/sys/arm/lpc804/lpc_chip_804/src/plu.c \
../Drivers/u8g2-master/u8g2-master/sys/arm/lpc804/lpc_chip_804/src/spi.c \
../Drivers/u8g2-master/u8g2-master/sys/arm/lpc804/lpc_chip_804/src/swm.c \
../Drivers/u8g2-master/u8g2-master/sys/arm/lpc804/lpc_chip_804/src/syscon.c \
../Drivers/u8g2-master/u8g2-master/sys/arm/lpc804/lpc_chip_804/src/system.c 

OBJS += \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc804/lpc_chip_804/src/gpio.o \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc804/lpc_chip_804/src/i2c.o \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc804/lpc_chip_804/src/plu.o \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc804/lpc_chip_804/src/spi.o \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc804/lpc_chip_804/src/swm.o \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc804/lpc_chip_804/src/syscon.o \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc804/lpc_chip_804/src/system.o 

C_DEPS += \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc804/lpc_chip_804/src/gpio.d \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc804/lpc_chip_804/src/i2c.d \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc804/lpc_chip_804/src/plu.d \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc804/lpc_chip_804/src/spi.d \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc804/lpc_chip_804/src/swm.d \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc804/lpc_chip_804/src/syscon.d \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc804/lpc_chip_804/src/system.d 


# Each subdirectory must supply rules for building sources it contributes
Drivers/u8g2-master/u8g2-master/sys/arm/lpc804/lpc_chip_804/src/%.o Drivers/u8g2-master/u8g2-master/sys/arm/lpc804/lpc_chip_804/src/%.su Drivers/u8g2-master/u8g2-master/sys/arm/lpc804/lpc_chip_804/src/%.cyclo: ../Drivers/u8g2-master/u8g2-master/sys/arm/lpc804/lpc_chip_804/src/%.c Drivers/u8g2-master/u8g2-master/sys/arm/lpc804/lpc_chip_804/src/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m4 -std=gnu11 -DUSE_HAL_DRIVER -DSTM32F429xx -c -I../Core/Inc -I../Drivers/STM32F4xx_HAL_Driver/Inc -I../Drivers/STM32F4xx_HAL_Driver/Inc/Legacy -I../Drivers/CMSIS/Device/ST/STM32F4xx/Include -I../Drivers/CMSIS/Include -I"C:/AVSS/Tape Jig/Drivers/u8g2-master/u8g2-master/csrc" -Os -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -o "$@"

clean: clean-Drivers-2f-u8g2-2d-master-2f-u8g2-2d-master-2f-sys-2f-arm-2f-lpc804-2f-lpc_chip_804-2f-src

clean-Drivers-2f-u8g2-2d-master-2f-u8g2-2d-master-2f-sys-2f-arm-2f-lpc804-2f-lpc_chip_804-2f-src:
	-$(RM) ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc804/lpc_chip_804/src/gpio.cyclo ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc804/lpc_chip_804/src/gpio.d ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc804/lpc_chip_804/src/gpio.o ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc804/lpc_chip_804/src/gpio.su ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc804/lpc_chip_804/src/i2c.cyclo ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc804/lpc_chip_804/src/i2c.d ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc804/lpc_chip_804/src/i2c.o ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc804/lpc_chip_804/src/i2c.su ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc804/lpc_chip_804/src/plu.cyclo ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc804/lpc_chip_804/src/plu.d ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc804/lpc_chip_804/src/plu.o ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc804/lpc_chip_804/src/plu.su ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc804/lpc_chip_804/src/spi.cyclo ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc804/lpc_chip_804/src/spi.d ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc804/lpc_chip_804/src/spi.o ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc804/lpc_chip_804/src/spi.su ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc804/lpc_chip_804/src/swm.cyclo ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc804/lpc_chip_804/src/swm.d ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc804/lpc_chip_804/src/swm.o ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc804/lpc_chip_804/src/swm.su ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc804/lpc_chip_804/src/syscon.cyclo ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc804/lpc_chip_804/src/syscon.d ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc804/lpc_chip_804/src/syscon.o ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc804/lpc_chip_804/src/syscon.su ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc804/lpc_chip_804/src/system.cyclo ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc804/lpc_chip_804/src/system.d ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc804/lpc_chip_804/src/system.o ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc804/lpc_chip_804/src/system.su

.PHONY: clean-Drivers-2f-u8g2-2d-master-2f-u8g2-2d-master-2f-sys-2f-arm-2f-lpc804-2f-lpc_chip_804-2f-src


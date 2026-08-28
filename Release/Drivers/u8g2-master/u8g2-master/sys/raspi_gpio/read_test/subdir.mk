################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (10.3-2021.10)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../Drivers/u8g2-master/u8g2-master/sys/raspi_gpio/read_test/main.c 

OBJS += \
./Drivers/u8g2-master/u8g2-master/sys/raspi_gpio/read_test/main.o 

C_DEPS += \
./Drivers/u8g2-master/u8g2-master/sys/raspi_gpio/read_test/main.d 


# Each subdirectory must supply rules for building sources it contributes
Drivers/u8g2-master/u8g2-master/sys/raspi_gpio/read_test/%.o Drivers/u8g2-master/u8g2-master/sys/raspi_gpio/read_test/%.su Drivers/u8g2-master/u8g2-master/sys/raspi_gpio/read_test/%.cyclo: ../Drivers/u8g2-master/u8g2-master/sys/raspi_gpio/read_test/%.c Drivers/u8g2-master/u8g2-master/sys/raspi_gpio/read_test/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m4 -std=gnu11 -DUSE_HAL_DRIVER -DSTM32F429xx -c -I../Core/Inc -I../Drivers/STM32F4xx_HAL_Driver/Inc -I../Drivers/STM32F4xx_HAL_Driver/Inc/Legacy -I../Drivers/CMSIS/Device/ST/STM32F4xx/Include -I../Drivers/CMSIS/Include -I"C:/AVSS/Tape Jig/Drivers/u8g2-master/u8g2-master/csrc" -Os -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -o "$@"

clean: clean-Drivers-2f-u8g2-2d-master-2f-u8g2-2d-master-2f-sys-2f-raspi_gpio-2f-read_test

clean-Drivers-2f-u8g2-2d-master-2f-u8g2-2d-master-2f-sys-2f-raspi_gpio-2f-read_test:
	-$(RM) ./Drivers/u8g2-master/u8g2-master/sys/raspi_gpio/read_test/main.cyclo ./Drivers/u8g2-master/u8g2-master/sys/raspi_gpio/read_test/main.d ./Drivers/u8g2-master/u8g2-master/sys/raspi_gpio/read_test/main.o ./Drivers/u8g2-master/u8g2-master/sys/raspi_gpio/read_test/main.su

.PHONY: clean-Drivers-2f-u8g2-2d-master-2f-u8g2-2d-master-2f-sys-2f-raspi_gpio-2f-read_test


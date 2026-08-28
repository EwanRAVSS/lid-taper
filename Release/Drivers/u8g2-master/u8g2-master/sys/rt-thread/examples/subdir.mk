################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (10.3-2021.10)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../Drivers/u8g2-master/u8g2-master/sys/rt-thread/examples/ssd1306_12864_4wire_hw_spi_example.c \
../Drivers/u8g2-master/u8g2-master/sys/rt-thread/examples/ssd1306_12864_4wire_sw_spi_example.c \
../Drivers/u8g2-master/u8g2-master/sys/rt-thread/examples/ssd1306_12864_hw_i2c_example.c \
../Drivers/u8g2-master/u8g2-master/sys/rt-thread/examples/ssd1306_12864_sw_i2c_example.c \
../Drivers/u8g2-master/u8g2-master/sys/rt-thread/examples/st7920_12864_8080_example.c \
../Drivers/u8g2-master/u8g2-master/sys/rt-thread/examples/uc1604_12864_4wire_hw_spi_example.c \
../Drivers/u8g2-master/u8g2-master/sys/rt-thread/examples/uc1604_12864_4wire_sw_spi_example.c 

OBJS += \
./Drivers/u8g2-master/u8g2-master/sys/rt-thread/examples/ssd1306_12864_4wire_hw_spi_example.o \
./Drivers/u8g2-master/u8g2-master/sys/rt-thread/examples/ssd1306_12864_4wire_sw_spi_example.o \
./Drivers/u8g2-master/u8g2-master/sys/rt-thread/examples/ssd1306_12864_hw_i2c_example.o \
./Drivers/u8g2-master/u8g2-master/sys/rt-thread/examples/ssd1306_12864_sw_i2c_example.o \
./Drivers/u8g2-master/u8g2-master/sys/rt-thread/examples/st7920_12864_8080_example.o \
./Drivers/u8g2-master/u8g2-master/sys/rt-thread/examples/uc1604_12864_4wire_hw_spi_example.o \
./Drivers/u8g2-master/u8g2-master/sys/rt-thread/examples/uc1604_12864_4wire_sw_spi_example.o 

C_DEPS += \
./Drivers/u8g2-master/u8g2-master/sys/rt-thread/examples/ssd1306_12864_4wire_hw_spi_example.d \
./Drivers/u8g2-master/u8g2-master/sys/rt-thread/examples/ssd1306_12864_4wire_sw_spi_example.d \
./Drivers/u8g2-master/u8g2-master/sys/rt-thread/examples/ssd1306_12864_hw_i2c_example.d \
./Drivers/u8g2-master/u8g2-master/sys/rt-thread/examples/ssd1306_12864_sw_i2c_example.d \
./Drivers/u8g2-master/u8g2-master/sys/rt-thread/examples/st7920_12864_8080_example.d \
./Drivers/u8g2-master/u8g2-master/sys/rt-thread/examples/uc1604_12864_4wire_hw_spi_example.d \
./Drivers/u8g2-master/u8g2-master/sys/rt-thread/examples/uc1604_12864_4wire_sw_spi_example.d 


# Each subdirectory must supply rules for building sources it contributes
Drivers/u8g2-master/u8g2-master/sys/rt-thread/examples/%.o Drivers/u8g2-master/u8g2-master/sys/rt-thread/examples/%.su Drivers/u8g2-master/u8g2-master/sys/rt-thread/examples/%.cyclo: ../Drivers/u8g2-master/u8g2-master/sys/rt-thread/examples/%.c Drivers/u8g2-master/u8g2-master/sys/rt-thread/examples/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m4 -std=gnu11 -DUSE_HAL_DRIVER -DSTM32F429xx -c -I../Core/Inc -I../Drivers/STM32F4xx_HAL_Driver/Inc -I../Drivers/STM32F4xx_HAL_Driver/Inc/Legacy -I../Drivers/CMSIS/Device/ST/STM32F4xx/Include -I../Drivers/CMSIS/Include -I"C:/AVSS/Tape Jig/Drivers/u8g2-master/u8g2-master/csrc" -Os -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -o "$@"

clean: clean-Drivers-2f-u8g2-2d-master-2f-u8g2-2d-master-2f-sys-2f-rt-2d-thread-2f-examples

clean-Drivers-2f-u8g2-2d-master-2f-u8g2-2d-master-2f-sys-2f-rt-2d-thread-2f-examples:
	-$(RM) ./Drivers/u8g2-master/u8g2-master/sys/rt-thread/examples/ssd1306_12864_4wire_hw_spi_example.cyclo ./Drivers/u8g2-master/u8g2-master/sys/rt-thread/examples/ssd1306_12864_4wire_hw_spi_example.d ./Drivers/u8g2-master/u8g2-master/sys/rt-thread/examples/ssd1306_12864_4wire_hw_spi_example.o ./Drivers/u8g2-master/u8g2-master/sys/rt-thread/examples/ssd1306_12864_4wire_hw_spi_example.su ./Drivers/u8g2-master/u8g2-master/sys/rt-thread/examples/ssd1306_12864_4wire_sw_spi_example.cyclo ./Drivers/u8g2-master/u8g2-master/sys/rt-thread/examples/ssd1306_12864_4wire_sw_spi_example.d ./Drivers/u8g2-master/u8g2-master/sys/rt-thread/examples/ssd1306_12864_4wire_sw_spi_example.o ./Drivers/u8g2-master/u8g2-master/sys/rt-thread/examples/ssd1306_12864_4wire_sw_spi_example.su ./Drivers/u8g2-master/u8g2-master/sys/rt-thread/examples/ssd1306_12864_hw_i2c_example.cyclo ./Drivers/u8g2-master/u8g2-master/sys/rt-thread/examples/ssd1306_12864_hw_i2c_example.d ./Drivers/u8g2-master/u8g2-master/sys/rt-thread/examples/ssd1306_12864_hw_i2c_example.o ./Drivers/u8g2-master/u8g2-master/sys/rt-thread/examples/ssd1306_12864_hw_i2c_example.su ./Drivers/u8g2-master/u8g2-master/sys/rt-thread/examples/ssd1306_12864_sw_i2c_example.cyclo ./Drivers/u8g2-master/u8g2-master/sys/rt-thread/examples/ssd1306_12864_sw_i2c_example.d ./Drivers/u8g2-master/u8g2-master/sys/rt-thread/examples/ssd1306_12864_sw_i2c_example.o ./Drivers/u8g2-master/u8g2-master/sys/rt-thread/examples/ssd1306_12864_sw_i2c_example.su ./Drivers/u8g2-master/u8g2-master/sys/rt-thread/examples/st7920_12864_8080_example.cyclo ./Drivers/u8g2-master/u8g2-master/sys/rt-thread/examples/st7920_12864_8080_example.d ./Drivers/u8g2-master/u8g2-master/sys/rt-thread/examples/st7920_12864_8080_example.o ./Drivers/u8g2-master/u8g2-master/sys/rt-thread/examples/st7920_12864_8080_example.su ./Drivers/u8g2-master/u8g2-master/sys/rt-thread/examples/uc1604_12864_4wire_hw_spi_example.cyclo ./Drivers/u8g2-master/u8g2-master/sys/rt-thread/examples/uc1604_12864_4wire_hw_spi_example.d ./Drivers/u8g2-master/u8g2-master/sys/rt-thread/examples/uc1604_12864_4wire_hw_spi_example.o ./Drivers/u8g2-master/u8g2-master/sys/rt-thread/examples/uc1604_12864_4wire_hw_spi_example.su ./Drivers/u8g2-master/u8g2-master/sys/rt-thread/examples/uc1604_12864_4wire_sw_spi_example.cyclo ./Drivers/u8g2-master/u8g2-master/sys/rt-thread/examples/uc1604_12864_4wire_sw_spi_example.d ./Drivers/u8g2-master/u8g2-master/sys/rt-thread/examples/uc1604_12864_4wire_sw_spi_example.o ./Drivers/u8g2-master/u8g2-master/sys/rt-thread/examples/uc1604_12864_4wire_sw_spi_example.su

.PHONY: clean-Drivers-2f-u8g2-2d-master-2f-u8g2-2d-master-2f-sys-2f-rt-2d-thread-2f-examples


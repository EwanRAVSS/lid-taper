################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (10.3-2021.10)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x4/u8g2_dma_spi_2mhz/delay.c \
../Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x4/u8g2_dma_spi_2mhz/main.c \
../Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x4/u8g2_dma_spi_2mhz/u8x8cb.c 

OBJS += \
./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x4/u8g2_dma_spi_2mhz/delay.o \
./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x4/u8g2_dma_spi_2mhz/main.o \
./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x4/u8g2_dma_spi_2mhz/u8x8cb.o 

C_DEPS += \
./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x4/u8g2_dma_spi_2mhz/delay.d \
./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x4/u8g2_dma_spi_2mhz/main.d \
./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x4/u8g2_dma_spi_2mhz/u8x8cb.d 


# Each subdirectory must supply rules for building sources it contributes
Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x4/u8g2_dma_spi_2mhz/%.o Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x4/u8g2_dma_spi_2mhz/%.su Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x4/u8g2_dma_spi_2mhz/%.cyclo: ../Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x4/u8g2_dma_spi_2mhz/%.c Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x4/u8g2_dma_spi_2mhz/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m4 -std=gnu11 -DUSE_HAL_DRIVER -DSTM32F429xx -c -I../Core/Inc -I../Drivers/STM32F4xx_HAL_Driver/Inc -I../Drivers/STM32F4xx_HAL_Driver/Inc/Legacy -I../Drivers/CMSIS/Device/ST/STM32F4xx/Include -I../Drivers/CMSIS/Include -I"C:/AVSS/Tape Jig/Drivers/u8g2-master/u8g2-master/csrc" -Os -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -o "$@"

clean: clean-Drivers-2f-u8g2-2d-master-2f-u8g2-2d-master-2f-sys-2f-arm-2f-stm32l031x4-2f-u8g2_dma_spi_2mhz

clean-Drivers-2f-u8g2-2d-master-2f-u8g2-2d-master-2f-sys-2f-arm-2f-stm32l031x4-2f-u8g2_dma_spi_2mhz:
	-$(RM) ./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x4/u8g2_dma_spi_2mhz/delay.cyclo ./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x4/u8g2_dma_spi_2mhz/delay.d ./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x4/u8g2_dma_spi_2mhz/delay.o ./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x4/u8g2_dma_spi_2mhz/delay.su ./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x4/u8g2_dma_spi_2mhz/main.cyclo ./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x4/u8g2_dma_spi_2mhz/main.d ./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x4/u8g2_dma_spi_2mhz/main.o ./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x4/u8g2_dma_spi_2mhz/main.su ./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x4/u8g2_dma_spi_2mhz/u8x8cb.cyclo ./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x4/u8g2_dma_spi_2mhz/u8x8cb.d ./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x4/u8g2_dma_spi_2mhz/u8x8cb.o ./Drivers/u8g2-master/u8g2-master/sys/arm/stm32l031x4/u8g2_dma_spi_2mhz/u8x8cb.su

.PHONY: clean-Drivers-2f-u8g2-2d-master-2f-u8g2-2d-master-2f-sys-2f-arm-2f-stm32l031x4-2f-u8g2_dma_spi_2mhz


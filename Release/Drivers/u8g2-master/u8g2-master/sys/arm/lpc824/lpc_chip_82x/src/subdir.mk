################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (10.3-2021.10)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/acmp_8xx.c \
../Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/adc_8xx.c \
../Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/chip_8xx.c \
../Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/clock_8xx.c \
../Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/crc_8xx.c \
../Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/dma_8xx.c \
../Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/gpio_8xx.c \
../Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/i2c_common_8xx.c \
../Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/i2cm_8xx.c \
../Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/i2cs_8xx.c \
../Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/iap.c \
../Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/iocon_8xx.c \
../Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/pinint_8xx.c \
../Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/pmu_8xx.c \
../Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/ring_buffer.c \
../Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/sct_8xx.c \
../Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/sct_pwm_8xx.c \
../Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/spi_8xx.c \
../Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/spim_8xx.c \
../Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/spis_8xx.c \
../Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/stopwatch_8xx.c \
../Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/swm_8xx.c \
../Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/syscon_8xx.c \
../Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/sysinit_8xx.c \
../Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/uart_8xx.c \
../Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/wkt_8xx.c \
../Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/wwdt_8xx.c 

OBJS += \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/acmp_8xx.o \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/adc_8xx.o \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/chip_8xx.o \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/clock_8xx.o \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/crc_8xx.o \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/dma_8xx.o \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/gpio_8xx.o \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/i2c_common_8xx.o \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/i2cm_8xx.o \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/i2cs_8xx.o \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/iap.o \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/iocon_8xx.o \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/pinint_8xx.o \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/pmu_8xx.o \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/ring_buffer.o \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/sct_8xx.o \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/sct_pwm_8xx.o \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/spi_8xx.o \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/spim_8xx.o \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/spis_8xx.o \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/stopwatch_8xx.o \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/swm_8xx.o \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/syscon_8xx.o \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/sysinit_8xx.o \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/uart_8xx.o \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/wkt_8xx.o \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/wwdt_8xx.o 

C_DEPS += \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/acmp_8xx.d \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/adc_8xx.d \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/chip_8xx.d \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/clock_8xx.d \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/crc_8xx.d \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/dma_8xx.d \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/gpio_8xx.d \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/i2c_common_8xx.d \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/i2cm_8xx.d \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/i2cs_8xx.d \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/iap.d \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/iocon_8xx.d \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/pinint_8xx.d \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/pmu_8xx.d \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/ring_buffer.d \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/sct_8xx.d \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/sct_pwm_8xx.d \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/spi_8xx.d \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/spim_8xx.d \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/spis_8xx.d \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/stopwatch_8xx.d \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/swm_8xx.d \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/syscon_8xx.d \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/sysinit_8xx.d \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/uart_8xx.d \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/wkt_8xx.d \
./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/wwdt_8xx.d 


# Each subdirectory must supply rules for building sources it contributes
Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/%.o Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/%.su Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/%.cyclo: ../Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/%.c Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m4 -std=gnu11 -DUSE_HAL_DRIVER -DSTM32F429xx -c -I../Core/Inc -I../Drivers/STM32F4xx_HAL_Driver/Inc -I../Drivers/STM32F4xx_HAL_Driver/Inc/Legacy -I../Drivers/CMSIS/Device/ST/STM32F4xx/Include -I../Drivers/CMSIS/Include -I"C:/AVSS/Tape Jig/Drivers/u8g2-master/u8g2-master/csrc" -Os -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -o "$@"

clean: clean-Drivers-2f-u8g2-2d-master-2f-u8g2-2d-master-2f-sys-2f-arm-2f-lpc824-2f-lpc_chip_82x-2f-src

clean-Drivers-2f-u8g2-2d-master-2f-u8g2-2d-master-2f-sys-2f-arm-2f-lpc824-2f-lpc_chip_82x-2f-src:
	-$(RM) ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/acmp_8xx.cyclo ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/acmp_8xx.d ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/acmp_8xx.o ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/acmp_8xx.su ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/adc_8xx.cyclo ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/adc_8xx.d ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/adc_8xx.o ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/adc_8xx.su ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/chip_8xx.cyclo ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/chip_8xx.d ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/chip_8xx.o ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/chip_8xx.su ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/clock_8xx.cyclo ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/clock_8xx.d ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/clock_8xx.o ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/clock_8xx.su ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/crc_8xx.cyclo ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/crc_8xx.d ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/crc_8xx.o ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/crc_8xx.su ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/dma_8xx.cyclo ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/dma_8xx.d ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/dma_8xx.o ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/dma_8xx.su ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/gpio_8xx.cyclo ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/gpio_8xx.d ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/gpio_8xx.o ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/gpio_8xx.su ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/i2c_common_8xx.cyclo ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/i2c_common_8xx.d ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/i2c_common_8xx.o ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/i2c_common_8xx.su ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/i2cm_8xx.cyclo ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/i2cm_8xx.d ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/i2cm_8xx.o ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/i2cm_8xx.su ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/i2cs_8xx.cyclo ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/i2cs_8xx.d ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/i2cs_8xx.o ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/i2cs_8xx.su ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/iap.cyclo ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/iap.d ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/iap.o ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/iap.su ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/iocon_8xx.cyclo ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/iocon_8xx.d ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/iocon_8xx.o ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/iocon_8xx.su ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/pinint_8xx.cyclo ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/pinint_8xx.d ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/pinint_8xx.o ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/pinint_8xx.su ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/pmu_8xx.cyclo ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/pmu_8xx.d ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/pmu_8xx.o ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/pmu_8xx.su ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/ring_buffer.cyclo ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/ring_buffer.d ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/ring_buffer.o ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/ring_buffer.su ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/sct_8xx.cyclo ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/sct_8xx.d ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/sct_8xx.o ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/sct_8xx.su ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/sct_pwm_8xx.cyclo ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/sct_pwm_8xx.d ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/sct_pwm_8xx.o ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/sct_pwm_8xx.su ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/spi_8xx.cyclo ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/spi_8xx.d ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/spi_8xx.o ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/spi_8xx.su ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/spim_8xx.cyclo ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/spim_8xx.d ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/spim_8xx.o ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/spim_8xx.su
	-$(RM) ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/spis_8xx.cyclo ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/spis_8xx.d ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/spis_8xx.o ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/spis_8xx.su ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/stopwatch_8xx.cyclo ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/stopwatch_8xx.d ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/stopwatch_8xx.o ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/stopwatch_8xx.su ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/swm_8xx.cyclo ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/swm_8xx.d ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/swm_8xx.o ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/swm_8xx.su ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/syscon_8xx.cyclo ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/syscon_8xx.d ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/syscon_8xx.o ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/syscon_8xx.su ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/sysinit_8xx.cyclo ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/sysinit_8xx.d ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/sysinit_8xx.o ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/sysinit_8xx.su ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/uart_8xx.cyclo ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/uart_8xx.d ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/uart_8xx.o ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/uart_8xx.su ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/wkt_8xx.cyclo ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/wkt_8xx.d ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/wkt_8xx.o ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/wkt_8xx.su ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/wwdt_8xx.cyclo ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/wwdt_8xx.d ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/wwdt_8xx.o ./Drivers/u8g2-master/u8g2-master/sys/arm/lpc824/lpc_chip_82x/src/wwdt_8xx.su

.PHONY: clean-Drivers-2f-u8g2-2d-master-2f-u8g2-2d-master-2f-sys-2f-arm-2f-lpc824-2f-lpc_chip_82x-2f-src


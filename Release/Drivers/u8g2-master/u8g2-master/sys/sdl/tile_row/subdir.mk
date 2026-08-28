################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (10.3-2021.10)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../Drivers/u8g2-master/u8g2-master/sys/sdl/tile_row/main.c 

OBJS += \
./Drivers/u8g2-master/u8g2-master/sys/sdl/tile_row/main.o 

C_DEPS += \
./Drivers/u8g2-master/u8g2-master/sys/sdl/tile_row/main.d 


# Each subdirectory must supply rules for building sources it contributes
Drivers/u8g2-master/u8g2-master/sys/sdl/tile_row/%.o Drivers/u8g2-master/u8g2-master/sys/sdl/tile_row/%.su Drivers/u8g2-master/u8g2-master/sys/sdl/tile_row/%.cyclo: ../Drivers/u8g2-master/u8g2-master/sys/sdl/tile_row/%.c Drivers/u8g2-master/u8g2-master/sys/sdl/tile_row/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m4 -std=gnu11 -DUSE_HAL_DRIVER -DSTM32F429xx -c -I../Core/Inc -I../Drivers/STM32F4xx_HAL_Driver/Inc -I../Drivers/STM32F4xx_HAL_Driver/Inc/Legacy -I../Drivers/CMSIS/Device/ST/STM32F4xx/Include -I../Drivers/CMSIS/Include -I"C:/AVSS/Tape Jig/Drivers/u8g2-master/u8g2-master/csrc" -Os -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -o "$@"

clean: clean-Drivers-2f-u8g2-2d-master-2f-u8g2-2d-master-2f-sys-2f-sdl-2f-tile_row

clean-Drivers-2f-u8g2-2d-master-2f-u8g2-2d-master-2f-sys-2f-sdl-2f-tile_row:
	-$(RM) ./Drivers/u8g2-master/u8g2-master/sys/sdl/tile_row/main.cyclo ./Drivers/u8g2-master/u8g2-master/sys/sdl/tile_row/main.d ./Drivers/u8g2-master/u8g2-master/sys/sdl/tile_row/main.o ./Drivers/u8g2-master/u8g2-master/sys/sdl/tile_row/main.su

.PHONY: clean-Drivers-2f-u8g2-2d-master-2f-u8g2-2d-master-2f-sys-2f-sdl-2f-tile_row


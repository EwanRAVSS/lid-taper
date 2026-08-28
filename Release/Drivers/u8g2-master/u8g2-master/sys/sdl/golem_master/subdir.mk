################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (10.3-2021.10)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../Drivers/u8g2-master/u8g2-master/sys/sdl/golem_master/main.c \
../Drivers/u8g2-master/u8g2-master/sys/sdl/golem_master/mapgen.c 

OBJS += \
./Drivers/u8g2-master/u8g2-master/sys/sdl/golem_master/main.o \
./Drivers/u8g2-master/u8g2-master/sys/sdl/golem_master/mapgen.o 

C_DEPS += \
./Drivers/u8g2-master/u8g2-master/sys/sdl/golem_master/main.d \
./Drivers/u8g2-master/u8g2-master/sys/sdl/golem_master/mapgen.d 


# Each subdirectory must supply rules for building sources it contributes
Drivers/u8g2-master/u8g2-master/sys/sdl/golem_master/%.o Drivers/u8g2-master/u8g2-master/sys/sdl/golem_master/%.su Drivers/u8g2-master/u8g2-master/sys/sdl/golem_master/%.cyclo: ../Drivers/u8g2-master/u8g2-master/sys/sdl/golem_master/%.c Drivers/u8g2-master/u8g2-master/sys/sdl/golem_master/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m4 -std=gnu11 -DUSE_HAL_DRIVER -DSTM32F429xx -c -I../Core/Inc -I../Drivers/STM32F4xx_HAL_Driver/Inc -I../Drivers/STM32F4xx_HAL_Driver/Inc/Legacy -I../Drivers/CMSIS/Device/ST/STM32F4xx/Include -I../Drivers/CMSIS/Include -I"C:/AVSS/Tape Jig/Drivers/u8g2-master/u8g2-master/csrc" -Os -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -o "$@"

clean: clean-Drivers-2f-u8g2-2d-master-2f-u8g2-2d-master-2f-sys-2f-sdl-2f-golem_master

clean-Drivers-2f-u8g2-2d-master-2f-u8g2-2d-master-2f-sys-2f-sdl-2f-golem_master:
	-$(RM) ./Drivers/u8g2-master/u8g2-master/sys/sdl/golem_master/main.cyclo ./Drivers/u8g2-master/u8g2-master/sys/sdl/golem_master/main.d ./Drivers/u8g2-master/u8g2-master/sys/sdl/golem_master/main.o ./Drivers/u8g2-master/u8g2-master/sys/sdl/golem_master/main.su ./Drivers/u8g2-master/u8g2-master/sys/sdl/golem_master/mapgen.cyclo ./Drivers/u8g2-master/u8g2-master/sys/sdl/golem_master/mapgen.d ./Drivers/u8g2-master/u8g2-master/sys/sdl/golem_master/mapgen.o ./Drivers/u8g2-master/u8g2-master/sys/sdl/golem_master/mapgen.su

.PHONY: clean-Drivers-2f-u8g2-2d-master-2f-u8g2-2d-master-2f-sys-2f-sdl-2f-golem_master


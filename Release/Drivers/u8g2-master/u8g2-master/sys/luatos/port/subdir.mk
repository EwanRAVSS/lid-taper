################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (10.3-2021.10)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../Drivers/u8g2-master/u8g2-master/sys/luatos/port/luat_lib_u8g2.c \
../Drivers/u8g2-master/u8g2-master/sys/luatos/port/u8g2_font_opposansm.c 

OBJS += \
./Drivers/u8g2-master/u8g2-master/sys/luatos/port/luat_lib_u8g2.o \
./Drivers/u8g2-master/u8g2-master/sys/luatos/port/u8g2_font_opposansm.o 

C_DEPS += \
./Drivers/u8g2-master/u8g2-master/sys/luatos/port/luat_lib_u8g2.d \
./Drivers/u8g2-master/u8g2-master/sys/luatos/port/u8g2_font_opposansm.d 


# Each subdirectory must supply rules for building sources it contributes
Drivers/u8g2-master/u8g2-master/sys/luatos/port/%.o Drivers/u8g2-master/u8g2-master/sys/luatos/port/%.su Drivers/u8g2-master/u8g2-master/sys/luatos/port/%.cyclo: ../Drivers/u8g2-master/u8g2-master/sys/luatos/port/%.c Drivers/u8g2-master/u8g2-master/sys/luatos/port/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m4 -std=gnu11 -DUSE_HAL_DRIVER -DSTM32F429xx -c -I../Core/Inc -I../Drivers/STM32F4xx_HAL_Driver/Inc -I../Drivers/STM32F4xx_HAL_Driver/Inc/Legacy -I../Drivers/CMSIS/Device/ST/STM32F4xx/Include -I../Drivers/CMSIS/Include -I"C:/AVSS/Tape Jig/Drivers/u8g2-master/u8g2-master/csrc" -Os -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -o "$@"

clean: clean-Drivers-2f-u8g2-2d-master-2f-u8g2-2d-master-2f-sys-2f-luatos-2f-port

clean-Drivers-2f-u8g2-2d-master-2f-u8g2-2d-master-2f-sys-2f-luatos-2f-port:
	-$(RM) ./Drivers/u8g2-master/u8g2-master/sys/luatos/port/luat_lib_u8g2.cyclo ./Drivers/u8g2-master/u8g2-master/sys/luatos/port/luat_lib_u8g2.d ./Drivers/u8g2-master/u8g2-master/sys/luatos/port/luat_lib_u8g2.o ./Drivers/u8g2-master/u8g2-master/sys/luatos/port/luat_lib_u8g2.su ./Drivers/u8g2-master/u8g2-master/sys/luatos/port/u8g2_font_opposansm.cyclo ./Drivers/u8g2-master/u8g2-master/sys/luatos/port/u8g2_font_opposansm.d ./Drivers/u8g2-master/u8g2-master/sys/luatos/port/u8g2_font_opposansm.o ./Drivers/u8g2-master/u8g2-master/sys/luatos/port/u8g2_font_opposansm.su

.PHONY: clean-Drivers-2f-u8g2-2d-master-2f-u8g2-2d-master-2f-sys-2f-luatos-2f-port


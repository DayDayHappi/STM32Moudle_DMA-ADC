################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (13.3.rel1)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../Drivers/BSP/common/DataTypeConversion/conversion.c 

OBJS += \
./Drivers/BSP/common/DataTypeConversion/conversion.o 

C_DEPS += \
./Drivers/BSP/common/DataTypeConversion/conversion.d 


# Each subdirectory must supply rules for building sources it contributes
Drivers/BSP/common/DataTypeConversion/%.o Drivers/BSP/common/DataTypeConversion/%.su Drivers/BSP/common/DataTypeConversion/%.cyclo: ../Drivers/BSP/common/DataTypeConversion/%.c Drivers/BSP/common/DataTypeConversion/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m3 -std=gnu11 -g3 -DDEBUG -DUSE_HAL_DRIVER -DSTM32F103xB -c -I../Core/Inc -I../Drivers/STM32F1xx_HAL_Driver/Inc/Legacy -I../Drivers/STM32F1xx_HAL_Driver/Inc -I../Drivers/CMSIS/Device/ST/STM32F1xx/Include -I../Drivers/CMSIS/Include -I"G:/STM32OnlyREAD_WS/VoltageTest/Drivers/BSP" -O0 -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfloat-abi=soft -mthumb -o "$@"

clean: clean-Drivers-2f-BSP-2f-common-2f-DataTypeConversion

clean-Drivers-2f-BSP-2f-common-2f-DataTypeConversion:
	-$(RM) ./Drivers/BSP/common/DataTypeConversion/conversion.cyclo ./Drivers/BSP/common/DataTypeConversion/conversion.d ./Drivers/BSP/common/DataTypeConversion/conversion.o ./Drivers/BSP/common/DataTypeConversion/conversion.su

.PHONY: clean-Drivers-2f-BSP-2f-common-2f-DataTypeConversion


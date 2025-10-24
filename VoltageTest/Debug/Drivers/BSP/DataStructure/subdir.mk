################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (13.3.rel1)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../Drivers/BSP/DataStructure/vol&cur.c 

OBJS += \
./Drivers/BSP/DataStructure/vol&cur.o 

C_DEPS += \
./Drivers/BSP/DataStructure/vol&cur.d 


# Each subdirectory must supply rules for building sources it contributes
Drivers/BSP/DataStructure/%.o Drivers/BSP/DataStructure/%.su Drivers/BSP/DataStructure/%.cyclo: ../Drivers/BSP/DataStructure/%.c Drivers/BSP/DataStructure/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m3 -std=gnu11 -g3 -DDEBUG -DUSE_HAL_DRIVER -DSTM32F103xB -c -I../Core/Inc -I../Drivers/STM32F1xx_HAL_Driver/Inc/Legacy -I../Drivers/STM32F1xx_HAL_Driver/Inc -I../Drivers/CMSIS/Device/ST/STM32F1xx/Include -I../Drivers/CMSIS/Include -I"G:/STM32OnlyREAD_WS/VoltageTest/Drivers/BSP" -O0 -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfloat-abi=soft -mthumb -o "$@"

clean: clean-Drivers-2f-BSP-2f-DataStructure

clean-Drivers-2f-BSP-2f-DataStructure:
	-$(RM) ./Drivers/BSP/DataStructure/vol&cur.cyclo ./Drivers/BSP/DataStructure/vol&cur.d ./Drivers/BSP/DataStructure/vol&cur.o ./Drivers/BSP/DataStructure/vol&cur.su

.PHONY: clean-Drivers-2f-BSP-2f-DataStructure


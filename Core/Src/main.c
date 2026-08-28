/* USER CODE BEGIN Header */
/**
  ******************************************************************************
  * @file           : main.c
  * @brief          : Main program body
  ******************************************************************************
  * @attention
  *
  * Copyright (c) 2026 STMicroelectronics.
  * All rights reserved.
  *
  * This software is licensed under terms that can be found in the LICENSE file
  * in the root directory of this software component.
  * If no LICENSE file comes with this software, it is provided AS-IS.
  *
  ******************************************************************************
  */
/* USER CODE END Header */
/* Includes ------------------------------------------------------------------*/
#include "main.h"
#include "string.h"

/* Private includes ----------------------------------------------------------*/
/* USER CODE BEGIN Includes */
#include "u8g2.h"
#include <stdio.h>
#include <stdlib.h>

/* USER CODE END Includes */

/* Private typedef -----------------------------------------------------------*/
/* USER CODE BEGIN PTD */

/* USER CODE END PTD */

/* Private define ------------------------------------------------------------*/
/* USER CODE BEGIN PD */
#define steps_per_rev 200
#define steps_per_deg_M1 0.45f //1.8f quarter step
#define steps_per_deg_M2 1.8f
#define ratio 3
#define DEBOUNCE_DELAY_MS 1000
volatile uint32_t last_time_btn = 0;
volatile uint32_t last_time_dial1 = 0;
volatile uint32_t last_time_dial2 = 0;

volatile int32_t rotation_angle_M1 = 400;
volatile int32_t rotation_angle_M2 = 90;

typedef enum {
		SELECTING,
		M1_HOVER,
		M2_HOVER,
		START_HOVER,
		M1_SELECT,
		M2_SELECT,
		RUNNING
} State_t;


/* USER CODE END PD */

/* Private macro -------------------------------------------------------------*/
/* USER CODE BEGIN PM */

/* USER CODE END PM */

/* Private variables ---------------------------------------------------------*/

ETH_TxPacketConfig TxConfig;
ETH_DMADescTypeDef  DMARxDscrTab[ETH_RX_DESC_CNT]; /* Ethernet Rx DMA Descriptors */
ETH_DMADescTypeDef  DMATxDscrTab[ETH_TX_DESC_CNT]; /* Ethernet Tx DMA Descriptors */

ETH_HandleTypeDef heth;

SPI_HandleTypeDef hspi1;

TIM_HandleTypeDef htim1;

UART_HandleTypeDef huart3;

PCD_HandleTypeDef hpcd_USB_OTG_FS;

/* USER CODE BEGIN PV */

/* USER CODE END PV */

/* Private function prototypes -----------------------------------------------*/
void SystemClock_Config(void);
static void MX_GPIO_Init(void);
static void MX_ETH_Init(void);
static void MX_USART3_UART_Init(void);
static void MX_USB_OTG_FS_PCD_Init(void);
static void MX_TIM1_Init(void);
static void MX_SPI1_Init(void);
/* USER CODE BEGIN PFP */
void step_deg(int32_t deg, uint16_t delay, uint16_t pin);
void delay_us(uint16_t us);
const char* int_to_button_str(int32_t rotation_angle);
void update_display(State_t state);
/* USER CODE END PFP */

/* Private user code ---------------------------------------------------------*/
/* USER CODE BEGIN 0 */
uint8_t u8x8_gpio_and_delay(u8x8_t *u8x8, uint8_t msg, uint8_t arg_int, void *arg_ptr)
{
  switch(msg)
  {
  	case U8X8_MSG_DELAY_MILLI:			// delay arg_int * 1 milli second
  		HAL_Delay(arg_int);
  		break;
  	case U8X8_MSG_GPIO_CS:
  		HAL_GPIO_WritePin(CS_Output_GPIO_Port, CS_Output_Pin, arg_int);
  		break;
  	case U8X8_MSG_GPIO_RESET:
  		HAL_GPIO_WritePin(LCDRST_Output_GPIO_Port, LCDRST_Output_Pin, arg_int);
  		break;
  }
  return 1;
}

uint8_t u8x8_spi(u8x8_t *u8x8, uint8_t msg, uint8_t arg_int, void *arg_ptr)
{
  switch(msg)
  {
  	case U8X8_MSG_BYTE_SEND:
  		HAL_SPI_Transmit(&hspi1, (uint8_t *)arg_ptr, arg_int, 1000);
  		break;
  	case U8X8_MSG_BYTE_START_TRANSFER:
  		HAL_GPIO_WritePin(CS_Output_GPIO_Port, CS_Output_Pin, GPIO_PIN_SET);
  		break;
  	case U8X8_MSG_BYTE_END_TRANSFER:
  		HAL_GPIO_WritePin(CS_Output_GPIO_Port, CS_Output_Pin, GPIO_PIN_RESET);
  		break;
  }
  return 1;
}

u8g2_t myDisplay;
State_t state = SELECTING;
/* USER CODE END 0 */

/**
  * @brief  The application entry point.
  * @retval int
  */
int main(void)
{
  /* USER CODE BEGIN 1 */

  /* USER CODE END 1 */

  /* MCU Configuration--------------------------------------------------------*/

  /* Reset of all peripherals, Initializes the Flash interface and the Systick. */
  HAL_Init();

  /* USER CODE BEGIN Init */

  /* USER CODE END Init */

  /* Configure the system clock */
  SystemClock_Config();

  /* USER CODE BEGIN SysInit */

  /* USER CODE END SysInit */

  /* Initialize all configured peripherals */
  MX_GPIO_Init();
  MX_ETH_Init();
  MX_USART3_UART_Init();
  MX_USB_OTG_FS_PCD_Init();
  MX_TIM1_Init();
  MX_SPI1_Init();
  /* USER CODE BEGIN 2 */
  u8g2_Setup_st7920_s_128x64_f(&myDisplay, U8G2_R0, u8x8_spi, u8x8_gpio_and_delay);  // init u8g2 structure
  u8g2_InitDisplay(&myDisplay); // send init sequence to the display, display is in sleep mode after this,
  u8g2_SetPowerSave(&myDisplay, 0); // wake up display

  u8g2_ClearDisplay(&myDisplay);
  u8g2_SetFont(&myDisplay, u8g2_font_helvR08_tf);
  u8g2_DrawButtonUTF8(&myDisplay, 25, 15, U8G2_BTN_HCENTER|U8G2_BTN_BW2, 34, 2, 2, "400°");
  u8g2_DrawButtonUTF8(&myDisplay, 71, 15, U8G2_BTN_HCENTER|U8G2_BTN_BW2, 34, 2, 2, "90°");
  u8g2_SetFont(&myDisplay, u8g2_font_unifont_t_symbols);
  u8g2_DrawButtonUTF8(&myDisplay, 105, 16, U8G2_BTN_HCENTER|U8G2_BTN_BW2, 10, 2, 1, "▶");
  u8g2_SendBuffer(&myDisplay);

  /* USER CODE END 2 */

  /* Infinite loop */
  /* USER CODE BEGIN WHILE */
  while (1)
  {
	  if (HAL_GPIO_ReadPin(USER_Btn_GPIO_Port, USER_Btn_Pin) == GPIO_PIN_RESET) {
	  		  uint32_t current_time = HAL_GetTick();

	  		  if ((current_time - last_time_btn) > DEBOUNCE_DELAY_MS) {

	  			  switch (state) {
					  case M1_SELECT:
					  case M2_SELECT:
						  state = SELECTING;
						  break;
	  			  	  case M1_HOVER:
	  			  		  state = M1_SELECT;
	  			  		  break;
	  			  	  case M2_HOVER:
	  			  		state = M2_SELECT;
	  			  		break;
	  			  	  case START_HOVER:
	  			  		  update_display(state);

	  		  			  step_deg((rotation_angle_M2 * 3), 10000, M2_STEP_Output_Pin);
	  		  			  HAL_GPIO_TogglePin(LD2_GPIO_Port, LD2_Pin);
	  		  			  step_deg((rotation_angle_M1 * 5), 2000, STEP_Pin); //
	  		  			  HAL_GPIO_TogglePin(LD2_GPIO_Port, LD2_Pin);
	  		  			  step_deg((-rotation_angle_M2 * 3), 10000, M2_STEP_Output_Pin);

	  		  			  update_display(state);

	  		  			  state = SELECTING;
	  		  			  break;

	  			    default:
	  			        break;
	  			  }
	  			  update_display(state);

	  			last_time_btn = current_time;
	  		  }
	  	  }

	  if (HAL_GPIO_ReadPin(DIAL1_Input_GPIO_Port, DIAL1_Input_Pin) == GPIO_PIN_RESET) {

		  if (state == M1_SELECT) {
			  rotation_angle_M1 += 5;
		  }
		  else if (state == M2_SELECT) {
			  rotation_angle_M2 += 5;
		  }
		  else if ((state == M1_HOVER) || (state == M2_HOVER) || (state == START_HOVER)){
			  state -= 1;
		  }

		  update_display(state);

			  //HAL_GPIO_TogglePin(LD2_GPIO_Port, LD2_Pin);
			  //step_deg((360 * 5) + (45 * 5), 2000); //1500

	  }
	  if (HAL_GPIO_ReadPin(DIAL2_Input_GPIO_Port, DIAL2_Input_Pin) == GPIO_PIN_RESET) {

		  if (state == M1_SELECT && rotation_angle_M1 >= 5) {
			  rotation_angle_M1 -= 5;
		  }
		  else if (state == M2_SELECT) {
			  rotation_angle_M2 -= 5;
		  }
		  else if ((state == SELECTING) || (state == M1_HOVER) || (state == M2_HOVER)) {
			  state += 1;
		  }
		update_display(state);
	  }
  }

	  /* USER CODE END WHILE */
    /* USER CODE BEGIN 3 */
  /* USER CODE END 3 */
}

/**
  * @brief System Clock Configuration
  * @retval None
  */
void SystemClock_Config(void)
{
  RCC_OscInitTypeDef RCC_OscInitStruct = {0};
  RCC_ClkInitTypeDef RCC_ClkInitStruct = {0};

  /** Configure the main internal regulator output voltage
  */
  __HAL_RCC_PWR_CLK_ENABLE();
  __HAL_PWR_VOLTAGESCALING_CONFIG(PWR_REGULATOR_VOLTAGE_SCALE1);

  /** Initializes the RCC Oscillators according to the specified parameters
  * in the RCC_OscInitTypeDef structure.
  */
  RCC_OscInitStruct.OscillatorType = RCC_OSCILLATORTYPE_HSE;
  RCC_OscInitStruct.HSEState = RCC_HSE_BYPASS;
  RCC_OscInitStruct.PLL.PLLState = RCC_PLL_ON;
  RCC_OscInitStruct.PLL.PLLSource = RCC_PLLSOURCE_HSE;
  RCC_OscInitStruct.PLL.PLLM = 4;
  RCC_OscInitStruct.PLL.PLLN = 168;
  RCC_OscInitStruct.PLL.PLLP = RCC_PLLP_DIV2;
  RCC_OscInitStruct.PLL.PLLQ = 7;
  if (HAL_RCC_OscConfig(&RCC_OscInitStruct) != HAL_OK)
  {
    Error_Handler();
  }

  /** Initializes the CPU, AHB and APB buses clocks
  */
  RCC_ClkInitStruct.ClockType = RCC_CLOCKTYPE_HCLK|RCC_CLOCKTYPE_SYSCLK
                              |RCC_CLOCKTYPE_PCLK1|RCC_CLOCKTYPE_PCLK2;
  RCC_ClkInitStruct.SYSCLKSource = RCC_SYSCLKSOURCE_PLLCLK;
  RCC_ClkInitStruct.AHBCLKDivider = RCC_SYSCLK_DIV1;
  RCC_ClkInitStruct.APB1CLKDivider = RCC_HCLK_DIV4;
  RCC_ClkInitStruct.APB2CLKDivider = RCC_HCLK_DIV2;

  if (HAL_RCC_ClockConfig(&RCC_ClkInitStruct, FLASH_LATENCY_5) != HAL_OK)
  {
    Error_Handler();
  }
}

/**
  * @brief ETH Initialization Function
  * @param None
  * @retval None
  */
static void MX_ETH_Init(void)
{

  /* USER CODE BEGIN ETH_Init 0 */

  /* USER CODE END ETH_Init 0 */

   static uint8_t MACAddr[6];

  /* USER CODE BEGIN ETH_Init 1 */

  /* USER CODE END ETH_Init 1 */
  heth.Instance = ETH;
  MACAddr[0] = 0x00;
  MACAddr[1] = 0x80;
  MACAddr[2] = 0xE1;
  MACAddr[3] = 0x00;
  MACAddr[4] = 0x00;
  MACAddr[5] = 0x00;
  heth.Init.MACAddr = &MACAddr[0];
  heth.Init.MediaInterface = HAL_ETH_RMII_MODE;
  heth.Init.TxDesc = DMATxDscrTab;
  heth.Init.RxDesc = DMARxDscrTab;
  heth.Init.RxBuffLen = 1524;

  /* USER CODE BEGIN MACADDRESS */

  /* USER CODE END MACADDRESS */

  if (HAL_ETH_Init(&heth) != HAL_OK)
  {
    Error_Handler();
  }

  memset(&TxConfig, 0 , sizeof(ETH_TxPacketConfig));
  TxConfig.Attributes = ETH_TX_PACKETS_FEATURES_CSUM | ETH_TX_PACKETS_FEATURES_CRCPAD;
  TxConfig.ChecksumCtrl = ETH_CHECKSUM_IPHDR_PAYLOAD_INSERT_PHDR_CALC;
  TxConfig.CRCPadCtrl = ETH_CRC_PAD_INSERT;
  /* USER CODE BEGIN ETH_Init 2 */

  /* USER CODE END ETH_Init 2 */

}

/**
  * @brief SPI1 Initialization Function
  * @param None
  * @retval None
  */
static void MX_SPI1_Init(void)
{

  /* USER CODE BEGIN SPI1_Init 0 */

  /* USER CODE END SPI1_Init 0 */

  /* USER CODE BEGIN SPI1_Init 1 */

  /* USER CODE END SPI1_Init 1 */
  /* SPI1 parameter configuration*/
  hspi1.Instance = SPI1;
  hspi1.Init.Mode = SPI_MODE_MASTER;
  hspi1.Init.Direction = SPI_DIRECTION_2LINES;
  hspi1.Init.DataSize = SPI_DATASIZE_8BIT;
  hspi1.Init.CLKPolarity = SPI_POLARITY_LOW;
  hspi1.Init.CLKPhase = SPI_PHASE_1EDGE;
  hspi1.Init.NSS = SPI_NSS_SOFT;
  hspi1.Init.BaudRatePrescaler = SPI_BAUDRATEPRESCALER_128;
  hspi1.Init.FirstBit = SPI_FIRSTBIT_MSB;
  hspi1.Init.TIMode = SPI_TIMODE_DISABLE;
  hspi1.Init.CRCCalculation = SPI_CRCCALCULATION_DISABLE;
  hspi1.Init.CRCPolynomial = 10;
  if (HAL_SPI_Init(&hspi1) != HAL_OK)
  {
    Error_Handler();
  }
  /* USER CODE BEGIN SPI1_Init 2 */

  /* USER CODE END SPI1_Init 2 */

}

/**
  * @brief TIM1 Initialization Function
  * @param None
  * @retval None
  */
static void MX_TIM1_Init(void)
{

  /* USER CODE BEGIN TIM1_Init 0 */

  /* USER CODE END TIM1_Init 0 */

  TIM_ClockConfigTypeDef sClockSourceConfig = {0};
  TIM_MasterConfigTypeDef sMasterConfig = {0};

  /* USER CODE BEGIN TIM1_Init 1 */

  /* USER CODE END TIM1_Init 1 */
  htim1.Instance = TIM1;
  htim1.Init.Prescaler = 167;
  htim1.Init.CounterMode = TIM_COUNTERMODE_UP;
  htim1.Init.Period = 65535;
  htim1.Init.ClockDivision = TIM_CLOCKDIVISION_DIV1;
  htim1.Init.RepetitionCounter = 0;
  htim1.Init.AutoReloadPreload = TIM_AUTORELOAD_PRELOAD_DISABLE;
  if (HAL_TIM_Base_Init(&htim1) != HAL_OK)
  {
    Error_Handler();
  }
  sClockSourceConfig.ClockSource = TIM_CLOCKSOURCE_INTERNAL;
  if (HAL_TIM_ConfigClockSource(&htim1, &sClockSourceConfig) != HAL_OK)
  {
    Error_Handler();
  }
  sMasterConfig.MasterOutputTrigger = TIM_TRGO_RESET;
  sMasterConfig.MasterSlaveMode = TIM_MASTERSLAVEMODE_DISABLE;
  if (HAL_TIMEx_MasterConfigSynchronization(&htim1, &sMasterConfig) != HAL_OK)
  {
    Error_Handler();
  }
  /* USER CODE BEGIN TIM1_Init 2 */

  /* USER CODE END TIM1_Init 2 */

}

/**
  * @brief USART3 Initialization Function
  * @param None
  * @retval None
  */
static void MX_USART3_UART_Init(void)
{

  /* USER CODE BEGIN USART3_Init 0 */

  /* USER CODE END USART3_Init 0 */

  /* USER CODE BEGIN USART3_Init 1 */

  /* USER CODE END USART3_Init 1 */
  huart3.Instance = USART3;
  huart3.Init.BaudRate = 115200;
  huart3.Init.WordLength = UART_WORDLENGTH_8B;
  huart3.Init.StopBits = UART_STOPBITS_1;
  huart3.Init.Parity = UART_PARITY_NONE;
  huart3.Init.Mode = UART_MODE_TX_RX;
  huart3.Init.HwFlowCtl = UART_HWCONTROL_NONE;
  huart3.Init.OverSampling = UART_OVERSAMPLING_16;
  if (HAL_UART_Init(&huart3) != HAL_OK)
  {
    Error_Handler();
  }
  /* USER CODE BEGIN USART3_Init 2 */

  /* USER CODE END USART3_Init 2 */

}

/**
  * @brief USB_OTG_FS Initialization Function
  * @param None
  * @retval None
  */
static void MX_USB_OTG_FS_PCD_Init(void)
{

  /* USER CODE BEGIN USB_OTG_FS_Init 0 */

  /* USER CODE END USB_OTG_FS_Init 0 */

  /* USER CODE BEGIN USB_OTG_FS_Init 1 */

  /* USER CODE END USB_OTG_FS_Init 1 */
  hpcd_USB_OTG_FS.Instance = USB_OTG_FS;
  hpcd_USB_OTG_FS.Init.dev_endpoints = 4;
  hpcd_USB_OTG_FS.Init.speed = PCD_SPEED_FULL;
  hpcd_USB_OTG_FS.Init.dma_enable = DISABLE;
  hpcd_USB_OTG_FS.Init.phy_itface = PCD_PHY_EMBEDDED;
  hpcd_USB_OTG_FS.Init.Sof_enable = ENABLE;
  hpcd_USB_OTG_FS.Init.low_power_enable = DISABLE;
  hpcd_USB_OTG_FS.Init.lpm_enable = DISABLE;
  hpcd_USB_OTG_FS.Init.vbus_sensing_enable = ENABLE;
  hpcd_USB_OTG_FS.Init.use_dedicated_ep1 = DISABLE;
  if (HAL_PCD_Init(&hpcd_USB_OTG_FS) != HAL_OK)
  {
    Error_Handler();
  }
  /* USER CODE BEGIN USB_OTG_FS_Init 2 */

  /* USER CODE END USB_OTG_FS_Init 2 */

}

/**
  * @brief GPIO Initialization Function
  * @param None
  * @retval None
  */
static void MX_GPIO_Init(void)
{
  GPIO_InitTypeDef GPIO_InitStruct = {0};
/* USER CODE BEGIN MX_GPIO_Init_1 */
/* USER CODE END MX_GPIO_Init_1 */

  /* GPIO Ports Clock Enable */
  __HAL_RCC_GPIOC_CLK_ENABLE();
  __HAL_RCC_GPIOH_CLK_ENABLE();
  __HAL_RCC_GPIOA_CLK_ENABLE();
  __HAL_RCC_GPIOB_CLK_ENABLE();
  __HAL_RCC_GPIOD_CLK_ENABLE();
  __HAL_RCC_GPIOG_CLK_ENABLE();

  /*Configure GPIO pin Output Level */
  HAL_GPIO_WritePin(GPIOB, LD1_Pin|M2_STEP_Output_Pin|M2_DIR_Output_Pin|LD3_Pin
                          |LD2_Pin|DIR_Pin|STEP_Pin, GPIO_PIN_RESET);

  /*Configure GPIO pin Output Level */
  HAL_GPIO_WritePin(GPIOD, LCDRST_Output_Pin|CS_Output_Pin|IN1_Output_Pin|IN2_Output_Pin
                          |IN3_Output_Pin|IN4_Output_Pin, GPIO_PIN_RESET);

  /*Configure GPIO pin Output Level */
  HAL_GPIO_WritePin(USB_PowerSwitchOn_GPIO_Port, USB_PowerSwitchOn_Pin, GPIO_PIN_RESET);

  /*Configure GPIO pin : USER_Btn2_Pin */
  GPIO_InitStruct.Pin = USER_Btn2_Pin;
  GPIO_InitStruct.Mode = GPIO_MODE_IT_FALLING;
  GPIO_InitStruct.Pull = GPIO_NOPULL;
  HAL_GPIO_Init(USER_Btn2_GPIO_Port, &GPIO_InitStruct);

  /*Configure GPIO pin : USER_Btn_Pin */
  GPIO_InitStruct.Pin = USER_Btn_Pin;
  GPIO_InitStruct.Mode = GPIO_MODE_INPUT;
  GPIO_InitStruct.Pull = GPIO_PULLUP;
  HAL_GPIO_Init(USER_Btn_GPIO_Port, &GPIO_InitStruct);

  /*Configure GPIO pins : LD1_Pin M2_STEP_Output_Pin M2_DIR_Output_Pin LD3_Pin
                           LD2_Pin DIR_Pin STEP_Pin */
  GPIO_InitStruct.Pin = LD1_Pin|M2_STEP_Output_Pin|M2_DIR_Output_Pin|LD3_Pin
                          |LD2_Pin|DIR_Pin|STEP_Pin;
  GPIO_InitStruct.Mode = GPIO_MODE_OUTPUT_PP;
  GPIO_InitStruct.Pull = GPIO_NOPULL;
  GPIO_InitStruct.Speed = GPIO_SPEED_FREQ_LOW;
  HAL_GPIO_Init(GPIOB, &GPIO_InitStruct);

  /*Configure GPIO pin : DIAL2_Input_Pin */
  GPIO_InitStruct.Pin = DIAL2_Input_Pin;
  GPIO_InitStruct.Mode = GPIO_MODE_INPUT;
  GPIO_InitStruct.Pull = GPIO_PULLUP;
  HAL_GPIO_Init(DIAL2_Input_GPIO_Port, &GPIO_InitStruct);

  /*Configure GPIO pins : LCDRST_Output_Pin CS_Output_Pin IN1_Output_Pin IN2_Output_Pin
                           IN3_Output_Pin IN4_Output_Pin */
  GPIO_InitStruct.Pin = LCDRST_Output_Pin|CS_Output_Pin|IN1_Output_Pin|IN2_Output_Pin
                          |IN3_Output_Pin|IN4_Output_Pin;
  GPIO_InitStruct.Mode = GPIO_MODE_OUTPUT_PP;
  GPIO_InitStruct.Pull = GPIO_NOPULL;
  GPIO_InitStruct.Speed = GPIO_SPEED_FREQ_LOW;
  HAL_GPIO_Init(GPIOD, &GPIO_InitStruct);

  /*Configure GPIO pin : USB_PowerSwitchOn_Pin */
  GPIO_InitStruct.Pin = USB_PowerSwitchOn_Pin;
  GPIO_InitStruct.Mode = GPIO_MODE_OUTPUT_PP;
  GPIO_InitStruct.Pull = GPIO_NOPULL;
  GPIO_InitStruct.Speed = GPIO_SPEED_FREQ_LOW;
  HAL_GPIO_Init(USB_PowerSwitchOn_GPIO_Port, &GPIO_InitStruct);

  /*Configure GPIO pin : USB_OverCurrent_Pin */
  GPIO_InitStruct.Pin = USB_OverCurrent_Pin;
  GPIO_InitStruct.Mode = GPIO_MODE_INPUT;
  GPIO_InitStruct.Pull = GPIO_NOPULL;
  HAL_GPIO_Init(USB_OverCurrent_GPIO_Port, &GPIO_InitStruct);

  /*Configure GPIO pin : DIAL1_Input_Pin */
  GPIO_InitStruct.Pin = DIAL1_Input_Pin;
  GPIO_InitStruct.Mode = GPIO_MODE_INPUT;
  GPIO_InitStruct.Pull = GPIO_PULLUP;
  HAL_GPIO_Init(DIAL1_Input_GPIO_Port, &GPIO_InitStruct);

/* USER CODE BEGIN MX_GPIO_Init_2 */
/* USER CODE END MX_GPIO_Init_2 */
}

/* USER CODE BEGIN 4 */
void step_deg(int32_t deg, uint16_t delay, uint16_t pin) {
	uint32_t steps = 0;


	if (pin == STEP_Pin) {

		if (!(deg == 0)) {
			steps = (uint32_t)(abs(deg) / steps_per_deg_M1);
		}

		for (int i = 0; i < steps; i++) {
			HAL_GPIO_WritePin(STEP_GPIO_Port, STEP_Pin, GPIO_PIN_SET);

			delay_us(delay/2); //Delay time

			HAL_GPIO_WritePin(STEP_GPIO_Port, STEP_Pin, GPIO_PIN_RESET);

			delay_us(delay/2); //Delay time
		}
	}
	else {
		if (!(deg == 0)) {
			steps = (uint32_t)(abs(deg) / steps_per_deg_M2);
		}
		if (deg < 0) {
			HAL_GPIO_WritePin(M2_DIR_Output_GPIO_Port, M2_DIR_Output_Pin, GPIO_PIN_SET);
		}
		else {
			HAL_GPIO_WritePin(M2_DIR_Output_GPIO_Port, M2_DIR_Output_Pin, GPIO_PIN_RESET);
		}

		for (int i = 0; i < steps; i++) {
			HAL_GPIO_WritePin(M2_STEP_Output_GPIO_Port, M2_STEP_Output_Pin, GPIO_PIN_SET);

			delay_us(delay/2); //Delay time

			HAL_GPIO_WritePin(M2_STEP_Output_GPIO_Port, M2_STEP_Output_Pin, GPIO_PIN_RESET);

			delay_us(delay/2); //Delay time
		}
	}
}



void delay_us(uint16_t us)
{
    __HAL_TIM_SET_COUNTER(&htim1, 0);
    HAL_TIM_Base_Start(&htim1);

    // Wait until the timer counts up to the requested number of microseconds
    while (__HAL_TIM_GET_COUNTER(&htim1) < us);

    HAL_TIM_Base_Stop(&htim1);
}

const char* int_to_button_str(int32_t rotation_angle) {
    // 'static' keeps this buffer alive in memory safely between function calls
    static char buffer[12];
    snprintf(buffer, sizeof(buffer), "%ld°", rotation_angle);
    return buffer;
}

void update_display(State_t state)
{
	u8g2_ClearDisplay(&myDisplay);
	u8g2_SetFont(&myDisplay, u8g2_font_helvR08_tf);

	switch (state) {
		default:
	    case SELECTING:
	        u8g2_DrawButtonUTF8(&myDisplay, 25, 15, U8G2_BTN_HCENTER|U8G2_BTN_BW2, 34, 2, 2, int_to_button_str(rotation_angle_M1));
	        u8g2_DrawButtonUTF8(&myDisplay, 71, 15, U8G2_BTN_HCENTER|U8G2_BTN_BW2, 34, 2, 2, int_to_button_str(rotation_angle_M2));
	        u8g2_SetFont(&myDisplay, u8g2_font_unifont_t_symbols);
	        u8g2_DrawButtonUTF8(&myDisplay, 105, 16, U8G2_BTN_HCENTER|U8G2_BTN_BW2, 10, 2, 1, "▶");
	        break;

	    case M1_HOVER:
	    case M1_SELECT:
	        u8g2_DrawButtonUTF8(&myDisplay, 25, 15, U8G2_BTN_INV|U8G2_BTN_HCENTER|U8G2_BTN_BW2, 34, 2, 2, int_to_button_str(rotation_angle_M1));
	        u8g2_DrawButtonUTF8(&myDisplay, 71, 15, U8G2_BTN_HCENTER|U8G2_BTN_BW2, 34, 2, 2, int_to_button_str(rotation_angle_M2));
	        u8g2_SetFont(&myDisplay, u8g2_font_unifont_t_symbols);
	        u8g2_DrawButtonUTF8(&myDisplay, 105, 16, U8G2_BTN_HCENTER|U8G2_BTN_BW2, 10, 2, 1, "▶");
	        break;

	    case M2_HOVER:
	    case M2_SELECT:
	        u8g2_DrawButtonUTF8(&myDisplay, 25, 15, U8G2_BTN_HCENTER|U8G2_BTN_BW2, 34, 2, 2, int_to_button_str(rotation_angle_M1));
	        u8g2_DrawButtonUTF8(&myDisplay, 71, 15, U8G2_BTN_INV|U8G2_BTN_HCENTER|U8G2_BTN_BW2, 34, 2, 2, int_to_button_str(rotation_angle_M2));
	        u8g2_SetFont(&myDisplay, u8g2_font_unifont_t_symbols);
	        u8g2_DrawButtonUTF8(&myDisplay, 105, 16, U8G2_BTN_HCENTER|U8G2_BTN_BW2, 10, 2, 1, "▶");
	        break;

	    case START_HOVER:
	    case RUNNING:
	        u8g2_DrawButtonUTF8(&myDisplay, 25, 15, U8G2_BTN_HCENTER|U8G2_BTN_BW2, 34, 2, 2, int_to_button_str(rotation_angle_M1));
	        u8g2_DrawButtonUTF8(&myDisplay, 71, 15, U8G2_BTN_HCENTER|U8G2_BTN_BW2, 34, 2, 2, int_to_button_str(rotation_angle_M2));
	        u8g2_SetFont(&myDisplay, u8g2_font_unifont_t_symbols);
	        u8g2_DrawButtonUTF8(&myDisplay, 105, 16, U8G2_BTN_INV|U8G2_BTN_HCENTER|U8G2_BTN_BW2, 10, 2, 1, "▶");
	        break;
	}

//	SELECTING,
//	M1_HOVER,
//	M2_HOVER,
//	START_HOVER,
//	M1_SELECT,
//	M2_SELECT,
//	RUNNING

	  u8g2_SendBuffer(&myDisplay);
}


void HAL_GPIO_EXTI_Callback(uint16_t GPIO_Pin)
{
  if (GPIO_Pin == USER_Btn_Pin)
    {
        uint32_t current_time = HAL_GetTick();

        if ((current_time - last_time_btn) > DEBOUNCE_DELAY_MS)
        {
        	HAL_GPIO_TogglePin(LD2_GPIO_Port, LD2_Pin);
        	///step_deg((360 * 5) + (45 * 5), 2000); //1500


        	last_time_btn = current_time;
        }
    }
}
/* USER CODE END 4 */

/**
  * @brief  This function is executed in case of error occurrence.
  * @retval None
  */
void Error_Handler(void)
{
  /* USER CODE BEGIN Error_Handler_Debug */
  /* User can add his own implementation to report the HAL error return state */
  __disable_irq();
  while (1)
  {
  }
  /* USER CODE END Error_Handler_Debug */
}

#ifdef  USE_FULL_ASSERT
/**
  * @brief  Reports the name of the source file and the source line number
  *         where the assert_param error has occurred.
  * @param  file: pointer to the source file name
  * @param  line: assert_param error line source number
  * @retval None
  */
void assert_failed(uint8_t *file, uint32_t line)
{
  /* USER CODE BEGIN 6 */
  /* User can add his own implementation to report the file name and line number,
     ex: printf("Wrong parameters value: file %s on line %d\r\n", file, line) */
  /* USER CODE END 6 */
}
#endif /* USE_FULL_ASSERT */

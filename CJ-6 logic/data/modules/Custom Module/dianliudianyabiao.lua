--dianliudianyabiao.lua
--功能：模拟电流电压表按钮控制指示电流/电压的逻辑关系
dLDYB_button_CMD=sasl.createCommand("CJ6-Com/cockpit/instrument/dLDYB/dLDYB_button","dianliudianyabiaoanniu") 	--创建切换按钮CMD（blender用）操作地址
dLDYB_button_press_DREF=createGlobalPropertyi("CJ6_Pro/cockpit/instrument/dLDYB/dLDYB_button_press",0) 			--创建按钮运动驱动DREF（blender用）操作地址
dLDYB_A_V_DREF=createGlobalPropertyi("CJ6_Pro/cockpit/instrument/dLDYB/dLDYB_A_V",0) 							--创建显示电流/电压显示/隐藏驱动DREF（blender用）操作地址。0:显示电流，1：显示电压

function dLDYB_button_U_D_FUNC(phase)
	if phase==SASL_COMMAND_BEGIN then									--当切换按钮CMD被触发时
		set(dLDYB_button_press_DREF,1)										--将按钮运动到按下位置
		set(dLDYB_A_V_DREF,1)												--显示电压
	elseif phase==SASL_COMMAND_END then									--当切换按钮CMD被释放时
		set(dLDYB_button_press_DREF,0)										--将按钮运动到释放位置
		set(dLDYB_A_V_DREF,0)												--显示电流
	end
end

sasl.registerCommandHandler(dLDYB_button_CMD,1,dLDYB_button_U_D_FUNC)	--当切换按钮CMD被触发时，执行对应函数


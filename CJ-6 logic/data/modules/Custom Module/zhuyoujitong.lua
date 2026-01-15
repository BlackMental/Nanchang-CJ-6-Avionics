--zhuyoujitong.lua
--功能：模拟注油三五下后接通油箱逻辑关系

zhuyou_handle_CMD=sasl.createCommand("CJ6-Com/cockpit/zhuyou_handle_CMD","zhuyou_handle_CMD")		--创建注油手柄CMD（blender用）操作地址
zhuyou_handle_U_D_DREF=createGlobalPropertyi("CJ6_Pro/cockpit/zhuyou_handle_U_D_DREF",0)			--创建注油手柄运动驱动DREF（blender用）操作地址。0：未按压位置，1：按压位置
fuel_tank_selector=globalPropertyi("sim/cockpit2/fuel/fuel_tank_selector")							--获取油箱连通DREF操作地址。0=none,1=left,2=center,3=right,4=all
set(fuel_tank_selector,0)																			--初始化油箱连通DREF为0，即断开油箱
press_num=0																							--创建局部变量，记录手柄按压次数，初始化为0

function zhuyou_handle_U_D_FUNC(phase)
	if phase==SASL_COMMAND_BEGIN then			--注油手柄CMD开始触发
		set(zhuyou_handle_U_D_DREF,1)				--将注油手柄放置在按压位置
		press_num=press_num+1						--按压次数加1
		if press_num >=3 then						--如果按压了3次
			press_num=0									--重置按压次数变量
			set(fuel_tank_selector,4)					--油箱连通到all
		else										--如果不到3次
														--什么都不做
		end
	elseif phase==SASL_COMMAND_END then			--注油手柄CMD结束触发
		set(zhuyou_handle_U_D_DREF,0)				--将注油手柄放置在未按压位置
	end
end

sasl.registerCommandHandler(zhuyou_handle_CMD,1,zhuyou_handle_U_D_FUNC)								--当注油手柄CMD被触发时，执行对应函数




--qiluojiaxinhaodengdianmen.lua
--功能：模拟起落架信号灯电门与舱内起落架信号灯是否指示的逻辑关系

dianmen_QLJXHD_ON=sasl.createCommand("CJ6-Com/cockpit/dianmen_QLJXHD_ON","dianmen_QLJXHD_ON") 			--创建起落架信号灯电门接通CMD（blender用）操作地址
dianmen_QLJXHD_OFF=sasl.createCommand("CJ6-Com/cockpit/dianmen_QLJXHD_OFF","dianmen_QLJXHD_ON") 		--创建起落架信号灯电门断开CMD（blender用）操作地址
dianmen_QLJXHD_U_D=createGlobalPropertyi("CJ6_Pro/cockpit/dianmen_QLJXHD_U_D",0) 						--创建起落架信号灯电门运动驱动DREF（blender用）操作地址
QLJXHD_show_DREF=createGlobalPropertyi("CJ6_Pro/cockpit/QLJXHD_show_DREF",0) 							--创建起落架信号灯是否指示显示/隐藏驱动DREF（blender用）操作地址。 0:不可点亮，1：可点亮

battery_on=globalPropertyia("sim/cockpit2/electrical/battery_on")									--获取蓄电池接通状态DREF操作地址
generator_on=globalPropertyia("sim/cockpit2/electrical/generator_on")								--获取发电机接通状态DREF操作地址
ENGN_running=globalPropertyia("sim/flightmodel/engine/ENGN_running")								--获取发动机运行状态DREF操作地址


function dianmen_QLJXHD_ON_FUNC(phase)
	if phase==SASL_COMMAND_BEGIN then		--如果起落架信号灯电门接通CMD触发
		set(dianmen_QLJXHD_U_D,1) 				--将起落架信号灯电门置于接通位置
		--set(QLJXHD_show_DREF,1)
	end
end

function dianmen_QLJXHD_OFF_FUNC(phase)
	if phase==SASL_COMMAND_BEGIN then 		--如果起落架信号灯电门断开CMD触发
		set(dianmen_QLJXHD_U_D,0)				--将起落架信号灯电门置于接通位置
		--set(QLJXHD_show_DREF,0)
	end
end

sasl.registerCommandHandler(dianmen_QLJXHD_ON,1,dianmen_QLJXHD_ON_FUNC)				--起落架信号灯电门接通CMD触发时，执行对应函数
sasl.registerCommandHandler(dianmen_QLJXHD_OFF,1,dianmen_QLJXHD_OFF_FUNC)			--起落架信号灯电门断开CMD触发时，执行对应函数

function update()

	if get(ENGN_running,1)==1 then												--发动机运行
		if get(generator_on,1)==1 or get(battery_on,1)==1 then						--发电机开关ON或者蓄电池开关ON
			if get(dianmen_QLJXHD_U_D)==1 then											--如果发电机电门处于接通位置
				set(QLJXHD_show_DREF,1)														--显示工作指针
			else																		--如果发电机电门处于断开位置
				set(QLJXHD_show_DREF,0)														--显示零位指针
			end
		else																		--发电机开关OFF、蓄电池开关OFF
			set(QLJXHD_show_DREF,0)															--显示零位指针
		end
	else																		--发动机关闭
		if get(battery_on,1)==1 then												--如果蓄电池开关ON
			if get(dianmen_QLJXHD_U_D)==1 then											--如果发电机电门处于接通位置
				set(QLJXHD_show_DREF,1)														--显示工作指针
			else																		--如果发电机电门处于断开位置
				set(QLJXHD_show_DREF,0)														--显示零位指针
			end
		else																		--如果蓄电池开关OFF
			set(QLJXHD_show_DREF,0)														--显示零位指针
		end
	end

end
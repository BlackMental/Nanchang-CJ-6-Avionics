--tiaozhengpianzhishideng.lua
--功能：模拟发动机运行、蓄电池开关、发电机开关状态和调整片位置与调整片指示灯的逻辑关系


TZPZSD_show=createGlobalPropertyi("CJ6_Pro/cockpit/TZPZSD_show",0)			--创建调整片指示灯燃亮控制DREF（blender用）操作地址
battery_on=globalPropertyia("sim/cockpit2/electrical/battery_on")			--获取蓄电池接通状态DREF操作地址
generator_on=globalPropertyia("sim/cockpit2/electrical/generator_on")		--获取发电机接通状态DREF操作地址
ENGN_running=globalPropertyia("sim/flightmodel/engine/ENGN_running")		--获取发动机工作状态DREF操作地址
elevator_trim=globalPropertyf("sim/flightmodel2/controls/elevator_trim")	--获取升降配平值DREF操作地址

function update()

	if get(ENGN_running,1)==1 then												--发动机运行
		if get(generator_on,1)==1 or get(battery_on,1)==1 then						--发电机开关ON或者蓄电池开关ON
			if get(elevator_trim)<=0.01 and get(elevator_trim)>=-0.01 then				--如果调整片中立
				set(TZPZSD_show,1)															--灯亮
			else																		--如果不中立
				set(TZPZSD_show,0)															--灯灭
			end
		else																		--发电机开关OFF、蓄电池开关OFF
			set(TZPZSD_show,0)															--灯灭
		end
	else																		--发动机关闭
		if get(battery_on,1)==1 then												--蓄电池开关ON
			if get(elevator_trim)<=0.01 and get(elevator_trim)>=-0.01 then				--如果调整片中立
				set(TZPZSD_show,1)															--灯亮
			else																		--如果不中立
				set(TZPZSD_show,0)															--灯灭
			end
		else																		--蓄电池开关OFF
			set(TZPZSD_show,0)															--灯灭
		end
	end
	
end

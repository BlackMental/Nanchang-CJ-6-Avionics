--fadongjiyibiaodianmen.lua
--功能：模拟发动机运行状态、蓄电池开关、发电机开关、发动机仪表开关与发动机仪表是否工作的逻辑关系
--发动机仪表：三用表、转速表、进气温度表、油量表

dianmen_FDJYB_ON=sasl.createCommand("CJ6-Com/cockpit/dianmen_FDJYB_ON","dianmen_FDJYB_ON") 			--创建发动机仪表电门接通CMD（blender用）操作地址
dianmen_FDJYB_OFF=sasl.createCommand("CJ6-Com/cockpit/dianmen_FDJYB_OFF","dianmen_FDJYB_OFF") 		--创建发动机仪表电门断开CMD（blender用）操作地址
dianmen_FDJYB_U_D=createGlobalPropertyi("CJ6_Pro/cockpit/dianmen_FDJYB_U_D",0) 						--创建发动机仪表电门运动驱动DREF（blender用）操作地址
FDJYB_show_DREF=createGlobalPropertyi("CJ6_Pro/cockpit/FDJYB_show_DREF",0) 							--创建发动机仪表是否指示显示/隐藏驱动DREF（blender用）操作地址。 0:显示零位指针，1：显示工作指针

battery_on=globalPropertyia("sim/cockpit2/electrical/battery_on")									--获取蓄电池接通状态DREF操作地址
generator_on=globalPropertyia("sim/cockpit2/electrical/generator_on")								--获取发电机接通状态DREF操作地址
ENGN_running=globalPropertyia("sim/flightmodel/engine/ENGN_running")								--获取发动机运行状态DREF操作地址


function dianmen_FDJYB_ON_FUNC(phase)
	if phase==SASL_COMMAND_BEGIN then		--如果发动机仪表电门接通CMD触发
		set(dianmen_FDJYB_U_D,1) 				--将发动机仪表电门置于接通位置
	end
end

function dianmen_FDJYB_OFF_FUNC(phase)
	if phase==SASL_COMMAND_BEGIN then 		--如果发动机仪表电门断开CMD触发
		set(dianmen_FDJYB_U_D,0)				--将发动机仪表电门置于接通位置
	end
end

sasl.registerCommandHandler(dianmen_FDJYB_ON,1,dianmen_FDJYB_ON_FUNC)			--发动机仪表电门接通CMD触发时，执行对应函数
sasl.registerCommandHandler(dianmen_FDJYB_OFF,1,dianmen_FDJYB_OFF_FUNC)			--发动机仪表电门断开CMD触发时，执行对应函数

function update()

	if get(ENGN_running,1)==1 then												--发动机运行
		if get(generator_on,1)==1 or get(battery_on,1)==1 then						--发电机开关ON或者蓄电池开关ON
			if get(dianmen_FDJYB_U_D)==1 then											--如果发电机电门处于接通位置
				set(FDJYB_show_DREF,1)														--显示工作指针
			else																		--如果发电机电门处于断开位置
				set(FDJYB_show_DREF,0)														--显示零位指针
			end
		else																		--发电机开关OFF、蓄电池开关OFF
			set(FDJYB_show_DREF,0)															--显示零位指针
		end
	else																		--发动机关闭
		if get(battery_on,1)==1 then												--如果蓄电池开关ON
			if get(dianmen_FDJYB_U_D)==1 then											--如果发电机电门处于接通位置
				set(FDJYB_show_DREF,1)														--显示工作指针
			else																		--如果发电机电门处于断开位置
				set(FDJYB_show_DREF,0)														--显示零位指针
			end
		else																		--如果蓄电池开关OFF
			set(FDJYB_show_DREF,0)														--显示零位指针
		end
	end

end

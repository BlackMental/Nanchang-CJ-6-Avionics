--hangkongshizhong.lua

hKSZ_R_button=sasl.findCommand("sim/instruments/timer_cycle")
hKSZ_R_button_press=createGlobalPropertyi("CJ6_Pro/cockpit/instrument/timer_CS/HKSZ_R_button_press",0) 
function hKSZ_R_button_U_D(phase)
	--logInfo(HKSZ_R_button)
	if phase==SASL_COMMAND_BEGIN then --开始执行该函数的操作
		set(hKSZ_R_button_press,1)
		--print(phase)
	elseif phase==SASL_COMMAND_END then--结束执行该函数的操作
		set(hKSZ_R_button_press,0)
		--print(phase)
	end
end
sasl.registerCommandHandler(hKSZ_R_button,1,hKSZ_R_button_U_D)

--由于XP内置一个计时器，左侧按钮没有对应计时器command，因此需要使用sasl创建一个定时器，以及自定义command和dataref
timer_HS=sasl.createTimer()--创建一个航时定时器
hKSZ_L_button=sasl.createCommand("CJ6-Com/cockpit/instrument/timer_HS/timer_cycle","timer_HS") --创建航时启动按钮command
hKSZ_L_button_press=createGlobalPropertyi("CJ6_Pro/cockpit/instrument/timer_HS/HKSZ_L_button_press",0) --创建航时启动按钮运动驱动dataref
timer_HS_zhishi=createGlobalPropertyi("CJ6_Pro/cockpit/instrument/timer_HS/timer_HS_zhishi",0) --创建航时指示运动驱动dataref
timer_elapsed_time_sec=createGlobalPropertyi("CJ6_Pro/cockpit/instrument/timer_HS/timer_elapsed_time_sec",0)--创建航时时间驱动dataref
current_state = 0 --按钮状态标志，0:重置或初始值；1：开始计时；2：停止计时

--按一下开始计时，按第二下停止计时，按第三下重置
--根据现在按钮状态设置下一步按钮状态，并对时间进行操作
--此函数执行，就说明按钮被按下
function hKSZ_L_button_U_D(phase)
	if phase==SASL_COMMAND_BEGIN then --开始执行该函数的操作
		set(hKSZ_L_button_press,1)
		if current_state==0 then
			current_state=1
			set(timer_HS_zhishi,1)--1：工作，小窗为红色
			--启动航时计时器
			sasl.startTimer(timer_HS)
		elseif current_state==1 then
			current_state=2
			set(timer_HS_zhishi,2)--2：暂停，小窗为红白相间
			--暂停航时计时器
			sasl.pauseTimer(timer_HS)
		elseif current_state==2 then
			current_state=0
			--重置航时计时器
			set(timer_HS_zhishi,0)
			sasl.resetTimer(timer_HS)
		else
			print("hKSZ_L_button_state is wrong")
		end

	elseif phase==SASL_COMMAND_END then--结束执行该函数的操作
		set(hKSZ_L_button_press,0)--归零，小窗为白色
		
	end

end
sasl.registerCommandHandler(hKSZ_L_button,1,hKSZ_L_button_U_D)

function update() --hKSZ_L_button_U_D(phase)只有对应command执行才被调用，因此按一次执行一次，时间不能更新，所以把时间更新放在updata()内，随着XP更新
	set(timer_elapsed_time_sec,sasl.getElapsedSeconds(timer_HS))
end


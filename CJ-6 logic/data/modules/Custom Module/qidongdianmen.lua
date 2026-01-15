--qidongdianmen.lua
--功能：模拟启动电门接通，启动按钮可以接通起动机；否则，不能接通起动机的逻辑关系

engage_starter=sasl.findCommand("sim/starters/engage_starter_1")									--获取起动机启动CMD操作地址
qiDong_button_press=createGlobalPropertyi("CJ6_Pro/cockpit/qiDong_button_press",0) 					--创建启动按钮运动驱动DREF（blender用）操作地址
qiDong_button=sasl.createCommand("CJ6-Com/cockpit/qiDong_button","qiDong_button") 					--创建启动按钮CMD（blender用）操作地址

dianmen_QiDong_ON=sasl.createCommand("CJ6-Com/cockpit/dianmen_QiDong_ON","dianmen_QiDong_ON") 		--创建启动电门接通CMD（blender用）操作地址
dianmen_QiDong_OFF=sasl.createCommand("CJ6-Com/cockpit/dianmen_QiDong_OFF","dianmen_QiDong_OFF") 	--创建启动电门断开CMD（blender用）操作地址
dianmen_QiDong_show=createGlobalPropertyi("CJ6_Pro/cockpit/dianmen_QiDong_show",0) 					--创建启动电门运动驱动DREF（blender用）操作地址

function qiDong_button_U_D(phase)
	if phase==SASL_COMMAND_BEGIN then 									--触发时执行
		set(qiDong_button_press,1)											--将启动按钮置于按下位置
		if get(dianmen_QiDong_show)==1 then 								--如果启动电门在接通位置
			sasl.commandBegin(engage_starter)									--开始执行内部起动机启动CMD：sim/starters/engage_starter_1
		end																	
	elseif phase==SASL_COMMAND_END then									--触发后执行
		set(qiDong_button_press,0)											--将启动按钮置于弹起位置
		sasl.commandEnd(engage_starter)										--结束执行内部起动机启动CMD：sim/starters/engage_starter_1
	end
end
sasl.registerCommandHandler(qiDong_button,1,qiDong_button_U_D)			--当启动按钮CMD（blender用）触发时，执行对应函数

function dianmen_QiDong_ON_FUNC(phase)
	if phase==SASL_COMMAND_BEGIN then 									--触发时执行
		set(dianmen_QiDong_show,1)											--将启动电门置于接通位置
	end
end
function dianmen_QiDong_OFF_FUNC(phase)
	if phase==SASL_COMMAND_BEGIN then 									--触发时执行
		set(dianmen_QiDong_show,0)											--将启动电门置于断开位置
	end
end
sasl.registerCommandHandler(dianmen_QiDong_ON,1,dianmen_QiDong_ON_FUNC)		--当启动电门接通CMD（blender用）触发时，执行对应函数
sasl.registerCommandHandler(dianmen_QiDong_OFF,1,dianmen_QiDong_OFF_FUNC)	--当启动电门断开CMD（blender用）触发时，执行对应函数


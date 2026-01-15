--reset.lua
--功能：创建重载脚本命令（该命令比较特殊，创建后使用registerCommandHandler注册即可，不用在执行函数内写任何语句即可重载脚本，当然也可以在执行函数中写其他命令）
--该脚本之所以能重置所有创建的dataref，是因为创建时的初值都是0，即代替了init.lua的作用
reset_flight=sasl.findCommand("sim/operation/reset_flight")						--获取重置飞行CMD操作地址
reload_current_project=sasl.createCommand("sasl/reload/test","reload_test")		--获取sasl中重载脚本CMD操作地址

function reload_current_project_FUNC(phase)
	if phase==SASL_COMMAND_BEGIN then 					--触发时执行
		sasl.commandOnce(reset_flight) 						--重置飞行
	end
end
sasl.registerCommandHandler(reload_current_project,1,reload_current_project_FUNC)  --当重载脚本CMD触发时，执行对应函数
--1：对应按键按下；function中SASL_COMMAND_BEGIN阶段语句运行；command对应的重载脚本运行；function中phase==SASL_COMMAND_END阶段语句运行
--0：对应按键按下；function中SASL_COMMAND_BEGIN阶段语句运行；command对应的重载脚本运行；function中SASL_COMMAND_BEGIN阶段语句运行；function中phase==SASL_COMMAND_END阶段语句运行


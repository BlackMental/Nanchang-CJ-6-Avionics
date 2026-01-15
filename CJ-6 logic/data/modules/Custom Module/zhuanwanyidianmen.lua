--zhuanwanyidianmen.lua
--功能：模拟转弯仪电门对转弯仪的控制逻辑关系
dianmen_ZWY_ON=sasl.createCommand("CJ6-Com/cockpit/dianmen_ZWY_ON","dianmen_ZWY_ON") 			--创建转弯仪电门接通CMD（blender用）操作地址
dianmen_ZWY_OFF=sasl.createCommand("CJ6-Com/cockpit/dianmen_ZWY_OFF","dianmen_ZWY_OFF")			--创建转弯仪电门断开CMD（blender用）操作地址
dianmen_ZWY_show=createGlobalPropertyi("CJ6_Pro/cockpit/dianmen_ZWY_show",0) 					--创建转弯仪正常工作指示部件显示/隐藏驱动DREF

function dianmen_ZWY_ON_FUNC(phase)
	if phase==SASL_COMMAND_BEGIN then 				--触发时执行
		set(dianmen_ZWY_show,1)							--将正常工作指示部件显示
	end
end

function dianmen_ZWY_OFF_FUNC(phase)
	if phase==SASL_COMMAND_BEGIN then				--触发时执行
		set(dianmen_ZWY_show,0)							--正常工作指示部件隐藏
	end
end

sasl.registerCommandHandler(dianmen_ZWY_ON,1,dianmen_ZWY_ON_FUNC)				--当电门接通CMD触发时，执行对应函数
sasl.registerCommandHandler(dianmen_ZWY_OFF,1,dianmen_ZWY_OFF_FUNC)				--当电门断开CMD触发时，执行对应函数

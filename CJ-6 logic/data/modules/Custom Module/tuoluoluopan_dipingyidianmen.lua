--tuoluoluopan_dipingyidianmen.lua
--功能：模拟陀螺罗盘地平仪电门对陀螺仪表的控制逻辑关系
dianmen_TLLPDPY_ON=sasl.createCommand("CJ6-Com/cockpit/dianmen_TLLPDPY_ON","dianmen_TLLPDPY_ON") 	--创建电门接通CMD（blender用）操作地址
dianmen_TLLPDPY_OFF=sasl.createCommand("CJ6-Com/cockpit/dianmen_TLLPDPY_OFF","dianmen_TLLPDPY_OFF") --创建电门断开CMD（blender用）操作地址
dianmen_TLLPDPY_show=createGlobalPropertyi("CJ6_Pro/cockpit/dianmen_TLLPDPY_show",0) 				--创建陀螺仪表正常工作指示部件显示/隐藏驱动DREF

function dianmen_TLLPDPY_ON_FUNC(phase)
	if phase==SASL_COMMAND_BEGIN then 				--触发时执行
		set(dianmen_TLLPDPY_show,1)						--将正常指示部件显示出来
	end
end

function dianmen_TLLPDPY_OFF_FUNC(phase)
	if phase==SASL_COMMAND_BEGIN then 				--触发时执行
		set(dianmen_TLLPDPY_show,0)						--将正常指示部件隐藏起来
	end
end

sasl.registerCommandHandler(dianmen_TLLPDPY_ON,1,dianmen_TLLPDPY_ON_FUNC)		--当电门接通CMD触发时，执行对应函数
sasl.registerCommandHandler(dianmen_TLLPDPY_OFF,1,dianmen_TLLPDPY_OFF_FUNC)		--当电门断开CMD触发时，执行对应函数

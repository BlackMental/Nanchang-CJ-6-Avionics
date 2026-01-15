--qitadianmen.lua
--功能：驱动其他电门运动，但暂时无对应功能

dianmen_DT_ON=sasl.createCommand("CJ6-Com/cockpit/dianmen_DT_ON","dianmen_DT_ON") 			--创建电台电门接通CMD（blender用）操作地址
dianmen_DT_OFF=sasl.createCommand("CJ6-Com/cockpit/dianmen_DT_OFF","dianmen_DT_OFF") 		--创建电台电门断开CMD（blender用）操作地址
dianmen_DT_U_D=createGlobalPropertyi("CJ6_Pro/cockpit/dianmen_DT_U_D",0) 				--创建电台电门运动驱动DREF（blender用）操作地址

function dianmen_DT_ON_FUNC(phase)
	if phase==SASL_COMMAND_BEGIN then		--如果电台电门接通CMD触发
		set(dianmen_DT_U_D,1) 				--将电台电门置于接通位置
	end
end

function dianmen_DT_OFF_FUNC(phase)
	if phase==SASL_COMMAND_BEGIN then 		--如果电台电门断开CMD触发
		set(dianmen_DT_U_D,0)				--将电台电门置于接通位置
	end
end

sasl.registerCommandHandler(dianmen_DT_ON,1,dianmen_DT_ON_FUNC)				--电台电门接通CMD触发时，执行对应函数
sasl.registerCommandHandler(dianmen_DT_OFF,1,dianmen_DT_OFF_FUNC)			--电台电门断开CMD触发时，执行对应函数

dianmen_JNTH_ON=sasl.createCommand("CJ6-Com/cockpit/dianmen_JNTH_ON","dianmen_JNTH_ON") 			--创建机内通话电门接通CMD（blender用）操作地址
dianmen_JNTH_OFF=sasl.createCommand("CJ6-Com/cockpit/dianmen_JNTH_OFF","dianmen_JNTH_OFF") 		--创建机内通话电门断开CMD（blender用）操作地址
dianmen_JNTH_U_D=createGlobalPropertyi("CJ6_Pro/cockpit/dianmen_JNTH_U_D",0) 						--创建机内通话电门运动驱动DREF（blender用）操作地址

function dianmen_JNTH_ON_FUNC(phase)
	if phase==SASL_COMMAND_BEGIN then		--如果机内通话电门接通CMD触发
		set(dianmen_JNTH_U_D,1) 				--将机内通话电门置于接通位置
	end
end

function dianmen_JNTH_OFF_FUNC(phase)
	if phase==SASL_COMMAND_BEGIN then 		--如果机内通话电门断开CMD触发
		set(dianmen_JNTH_U_D,0)				--将机内通话电门置于接通位置
	end
end

sasl.registerCommandHandler(dianmen_JNTH_ON,1,dianmen_JNTH_ON_FUNC)				--机内通话电门接通CMD触发时，执行对应函数
sasl.registerCommandHandler(dianmen_JNTH_OFF,1,dianmen_JNTH_OFF_FUNC)			--机内通话电门断开CMD触发时，执行对应函数

dianmen_ZM_ON=sasl.createCommand("CJ6-Com/cockpit/dianmen_ZM_ON","dianmen_ZM_ON") 			--创建照明电门接通CMD（blender用）操作地址
dianmen_ZM_OFF=sasl.createCommand("CJ6-Com/cockpit/dianmen_ZM_OFF","dianmen_ZM_OFF") 		--创建照明电门断开CMD（blender用）操作地址
dianmen_ZM_U_D=createGlobalPropertyi("CJ6_Pro/cockpit/dianmen_ZM_U_D",0) 						--创建照明电门运动驱动DREF（blender用）操作地址

function dianmen_ZM_ON_FUNC(phase)
	if phase==SASL_COMMAND_BEGIN then		--如果照明电门接通CMD触发
		set(dianmen_ZM_U_D,1) 				--将照明电门置于接通位置
	end
end

function dianmen_ZM_OFF_FUNC(phase)
	if phase==SASL_COMMAND_BEGIN then 		--如果照明电门断开CMD触发
		set(dianmen_ZM_U_D,0)				--将照明电门置于接通位置
	end
end

sasl.registerCommandHandler(dianmen_ZM_ON,1,dianmen_ZM_ON_FUNC)				--照明电门接通CMD触发时，执行对应函数
sasl.registerCommandHandler(dianmen_ZM_OFF,1,dianmen_ZM_OFF_FUNC)			--照明电门断开CMD触发时，执行对应函数

dianmen_JW_ON=sasl.createCommand("CJ6-Com/cockpit/dianmen_JW_ON","dianmen_JW_ON") 			--创建加温电门接通CMD（blender用）操作地址
dianmen_JW_OFF=sasl.createCommand("CJ6-Com/cockpit/dianmen_JW_OFF","dianmen_JW_OFF") 		--创建加温电门断开CMD（blender用）操作地址
dianmen_JW_U_D=createGlobalPropertyi("CJ6_Pro/cockpit/dianmen_JW_U_D",0) 						--创建加温电门运动驱动DREF（blender用）操作地址

function dianmen_JW_ON_FUNC(phase)
	if phase==SASL_COMMAND_BEGIN then		--如果加温电门接通CMD触发
		set(dianmen_JW_U_D,1) 				--将加温电门置于接通位置
	end
end

function dianmen_JW_OFF_FUNC(phase)
	if phase==SASL_COMMAND_BEGIN then 		--如果加温电门断开CMD触发
		set(dianmen_JW_U_D,0)				--将加温电门置于接通位置
	end
end

sasl.registerCommandHandler(dianmen_JW_ON,1,dianmen_JW_ON_FUNC)				--加温电门接通CMD触发时，执行对应函数
sasl.registerCommandHandler(dianmen_JW_OFF,1,dianmen_JW_OFF_FUNC)			--加温电门断开CMD触发时，执行对应函数

dianmen_HYCD_ON=sasl.createCommand("CJ6-Com/cockpit/dianmen_HYCD_ON","dianmen_HYCD_ON") 			--创建滑油冲淡电门接通CMD（blender用）操作地址
dianmen_HYCD_OFF=sasl.createCommand("CJ6-Com/cockpit/dianmen_HYCD_OFF","dianmen_HYCD_OFF") 		--创建滑油冲淡电门断开CMD（blender用）操作地址
dianmen_HYCD_U_D=createGlobalPropertyi("CJ6_Pro/cockpit/dianmen_HYCD_U_D",0) 						--创建滑油冲淡电门运动驱动DREF（blender用）操作地址

function dianmen_HYCD_ON_FUNC(phase)
	if phase==SASL_COMMAND_BEGIN then		--如果滑油冲淡电门接通CMD触发
		set(dianmen_HYCD_U_D,1) 				--将滑油冲淡电门置于接通位置
	elseif phase==SASL_COMMAND_END then		--点击动作后开关归位
		set(dianmen_HYCD_U_D,0)
	end
end

-- function dianmen_HYCD_OFF_FUNC(phase)
	-- if phase==SASL_COMMAND_BEGIN then 		--如果滑油冲淡电门断开CMD触发
		-- set(dianmen_HYCD_U_D,0)				--将滑油冲淡电门置于接通位置
	-- end
-- end

sasl.registerCommandHandler(dianmen_HYCD_ON,1,dianmen_HYCD_ON_FUNC)				--滑油冲淡电门接通CMD触发时，执行对应函数
-- sasl.registerCommandHandler(dianmen_HYCD_OFF,1,dianmen_HYCD_OFF_FUNC)			--滑油冲淡电门断开CMD触发时，执行对应函数

dianmen_HYWD_ON=sasl.createCommand("CJ6-Com/cockpit/dianmen_HYWD_ON","dianmen_HYWD_ON") 			--创建滑油温度电门接通CMD（blender用）操作地址
dianmen_HYWD_OFF=sasl.createCommand("CJ6-Com/cockpit/dianmen_HYWD_OFF","dianmen_HYWD_OFF") 		--创建滑油温度电门断开CMD（blender用）操作地址
dianmen_HYWD_U_D=createGlobalPropertyi("CJ6_Pro/cockpit/dianmen_HYWD_U_D",0) 						--创建滑油温度电门运动驱动DREF（blender用）操作地址

function dianmen_HYWD_ON_FUNC(phase)
	if phase==SASL_COMMAND_BEGIN then		--如果滑油温度电门接通CMD触发
		set(dianmen_HYWD_U_D,1) 				--将滑油温度电门置于接通位置
	end
end

function dianmen_HYWD_OFF_FUNC(phase)
	if phase==SASL_COMMAND_BEGIN then 		--如果滑油温度电门断开CMD触发
		set(dianmen_HYWD_U_D,0)				--将滑油温度电门置于接通位置
	end
end

sasl.registerCommandHandler(dianmen_HYWD_ON,1,dianmen_HYWD_ON_FUNC)				--滑油温度电门接通CMD触发时，执行对应函数
sasl.registerCommandHandler(dianmen_HYWD_OFF,1,dianmen_HYWD_OFF_FUNC)			--滑油温度电门断开CMD触发时，执行对应函数
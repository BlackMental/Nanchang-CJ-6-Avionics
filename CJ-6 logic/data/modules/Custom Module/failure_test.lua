--failure_test.lua
--功能：实现按键设置/接触故障功能

engine_failure_toggle_CMD=sasl.createCommand("CJ6-Com/failure/engine_failure_toggle_CMD","engine_failure_toggle_CMD")		--创建发动机故障/解除故障CMD操作地址
rel_engfai0=globalPropertyi("sim/operation/failures/rel_engfai0")															--获取发动机1故障DREF操作地址。0=无故障,6=故障
-- set(rel_engfai0,0)																											--初始化为无故障状态
state=0																														--当前状态，0：无故障，1：有故障
function engine_failure_toggle_FUNC(phase)
	if phase==SASL_COMMAND_BEGIN then			--当CMD开始触发时
		--state=1										--设置有故障标志
		if state==0 then						--如果当前状态为无故障
			state=1									--设置状态标志为有故障
			set(rel_engfai0,6)						--设置发动机故障
		elseif state==1 then					--如果当前状态为有故障
			state=0									--设置状态标志为无故障
			set(rel_engfai0,0)						--设置发动机无故障
		end
	end
end

sasl.registerCommandHandler(engine_failure_toggle_CMD,1,engine_failure_toggle_FUNC)								--当CMD被触发时，执行对应函数




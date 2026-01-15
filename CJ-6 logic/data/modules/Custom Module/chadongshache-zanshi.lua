--chadongshache.lua
--功能：模拟刹车、方向舵使用的逻辑关系


joystick_axis_DREF=globalPropertyfa("sim/joystick/joystick_axis_values") 							--获取XP识别到所有原始轴表的操作地址。原始轴量无映射、无校准、无灵敏度
brake_L_ratio_DREF=globalPropertyf("sim/cockpit2/controls/left_brake_ratio")						--获取左刹车比例DREF操作地址
brake_R_ratio_DREF=globalPropertyf("sim/cockpit2/controls/right_brake_ratio")						--获取左刹车比例DREF操作地址
override_brake_enable_DREF=globalPropertyi("sim/operation/override/override_toe_brakes")			--获取是否允许插件接管刹车数据DREF操作地址
set(override_brake_enable_DREF,1)																	--初始化插件接管刹车数据DREF为1，允许插件接管刹车数据
rudder_ratio_DREF=globalPropertyf("sim/joystick/yoke_heading_ratio")								--获取方向舵比例DREF操作地址。左满舵-1，右满舵+1；
brake_handle_animation_DREF=createGlobalPropertyf("CJ6_Pro/cockpit/brake_handle_animation_DREF",0)	--创建刹车手柄运动驱动DREF（blender用）操作地址

function update()
	brake_handle_ratio=get(joystick_axis_DREF,108)									--获取index为108的原始轴量。需要注意：该编号不固定，需要查插件确定，有待解决
	set(brake_handle_animation_DREF,brake_handle_ratio)								--为刹车手柄模型运动驱动DREF赋值
	rudder_ratio=get(rudder_ratio_DREF)												--获取方向舵偏转比例
	rudder_ratio_abs=math.abs(rudder_ratio)											--对方向舵偏转比例取绝对值 
	if rudder_ratio_abs>=0.6 then													--如果方向舵偏转超过15度（即大于等于0.6，满舵是25度，15/25=0.6）；使用刹车，即大于等于0.05
		if rudder_ratio>=0 then															--如果是右舵
			set(brake_R_ratio_DREF,brake_handle_ratio*rudder_ratio_abs)						--将刹车比例按照方向舵偏转比例分配至右刹车
			set(brake_L_ratio_DREF,brake_handle_ratio*(1-rudder_ratio_abs))					--将刹车比例按照剩余方向舵偏转比例分配至左刹车
		else																			--如果是左刹车
			set(brake_L_ratio_DREF,brake_handle_ratio*rudder_ratio_abs)						--将刹车比例按照方向舵偏转比例分配至左刹车
			set(brake_R_ratio_DREF,brake_handle_ratio*(1-rudder_ratio_abs))					--将刹车比例按照剩余方向舵偏转比例分配至右刹车
		end
	else 																			--如果方向舵偏转不超过15度
		set(brake_L_ratio_DREF,brake_handle_ratio)											--将刹车比例等比例分配至左右刹车
		set(brake_R_ratio_DREF,brake_handle_ratio)
	end	
end



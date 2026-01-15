--fuel_select.lua
--功能：模拟发动机仪表是否应该显示、油量指示切换开关位置与油量表工作的逻辑关系

fuel_select_SW_L_CMD=sasl.createCommand("CJ6-Com/cockpit/fuel_select_SW_L","fuel_select_SW_L_CMD") 	--创建指示左油箱油量CMD（blender用）操作地址
fuel_select_SW_R_CMD=sasl.createCommand("CJ6-Com/cockpit/fuel_select_SW_R","fuel_select_SW_R_CMD") 	--创建指示右油箱油量CMD（blender用）操作地址
fuel_select_SW_DREF=createGlobalPropertyi("CJ6_Pro/cockpit/fuel_select_SW_DREF",0)					--创建油量电门运动驱动DREF（blender用）操作地址。0:指示左油箱油量位置；1：指示右油箱油量位置
FDJYB_show_DREF=globalPropertyi("CJ6_Pro/cockpit/FDJYB_show_DREF")									--获取发动机仪表是否应该显示DREF（electric logic.lua中定义）操作地址。0:发动机仪表不应该指示，1：发动机仪表应该指示
fuel_show_L_R_DREF=createGlobalPropertyi("CJ6_Pro/cockpit/fuel_show_L_R_DREF",0) 					--创建油量表指示左/右油箱油量DREF（blender用）。0：指示左油箱油量，1：指示右油箱油量

function fuel_select_SW_L_CMD_FUNC(phase)															--指示左油箱油量CMD对应函数
	if phase==SASL_COMMAND_BEGIN then
		set(fuel_select_SW_DREF,0)																		--油量电门运动到指示左油箱油量
	end
end
function fuel_select_SW_R_CMD_FUNC(phase)															--指示右油箱油量CMD对应函数
	if phase==SASL_COMMAND_BEGIN then
		set(fuel_select_SW_DREF,1)																		--油量电门运动到指示右油箱油量
	end
end

sasl.registerCommandHandler(fuel_select_SW_L_CMD,1,fuel_select_SW_L_CMD_FUNC)						--当指示左油箱油量CMD被触发时，执行对应函数
sasl.registerCommandHandler(fuel_select_SW_R_CMD,1,fuel_select_SW_R_CMD_FUNC)						--当指示右油箱油量CMD被触发时，执行对应函数

function update()
	if get(FDJYB_show_DREF)==1 then 				--如果发动机仪表应该显示
		if  get(fuel_select_SW_DREF)==0 then			--如果油量电门运动到指示左油箱油量位置
			set(fuel_show_L_R_DREF,0)						--指示左油箱油量
		else											--如果油量电门运动到指示右油箱油量位置
			set(fuel_show_L_R_DREF,1)						--指示右油箱油量
		end
	else											--如果发动机仪表不应该显示
														--将零位指针显示，将工作指针隐藏（在blender中设定，不在脚本中操作）
														--此时一个物体既有运动属性fuel_select_SW_DREF、又有显示隐藏属性fuel_show_L_R_DREF，还有额外隐藏属性FDJYB_show_DREF，有无更好办法？
	end
end


# Definitional proc to organize widgets for parameters.
proc init_gui { IPINST } {
  ipgui::add_param $IPINST -name "Component_Name"
  #Adding Page
  set Page_0 [ipgui::add_page $IPINST -name "Page 0"]
  ipgui::add_param $IPINST -name "CONFIG_WIDTH" -parent ${Page_0}
  ipgui::add_param $IPINST -name "D_BRAM_DEPTH" -parent ${Page_0}
  ipgui::add_param $IPINST -name "D_BRAM_WIDTH" -parent ${Page_0}
  ipgui::add_param $IPINST -name "P_BRAM_DEPTH" -parent ${Page_0}
  ipgui::add_param $IPINST -name "P_BRAM_WIDTH" -parent ${Page_0}
  ipgui::add_param $IPINST -name "W_BRAM_DEPTH" -parent ${Page_0}
  ipgui::add_param $IPINST -name "W_BRAM_WIDTH" -parent ${Page_0}

  ipgui::add_param $IPINST -name "MEM_ADDR_WIDTH"
  ipgui::add_param $IPINST -name "MEM_BASE_ADDR"
  ipgui::add_param $IPINST -name "DATA_BASE_ADDR"
  ipgui::add_param $IPINST -name "WEIGHT_BASE_ADDR"

}

proc update_PARAM_VALUE.CONFIG_WIDTH { PARAM_VALUE.CONFIG_WIDTH } {
	# Procedure called to update CONFIG_WIDTH when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.CONFIG_WIDTH { PARAM_VALUE.CONFIG_WIDTH } {
	# Procedure called to validate CONFIG_WIDTH
	return true
}

proc update_PARAM_VALUE.DATA_BASE_ADDR { PARAM_VALUE.DATA_BASE_ADDR } {
	# Procedure called to update DATA_BASE_ADDR when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.DATA_BASE_ADDR { PARAM_VALUE.DATA_BASE_ADDR } {
	# Procedure called to validate DATA_BASE_ADDR
	return true
}

proc update_PARAM_VALUE.D_BRAM_DEPTH { PARAM_VALUE.D_BRAM_DEPTH } {
	# Procedure called to update D_BRAM_DEPTH when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.D_BRAM_DEPTH { PARAM_VALUE.D_BRAM_DEPTH } {
	# Procedure called to validate D_BRAM_DEPTH
	return true
}

proc update_PARAM_VALUE.D_BRAM_WIDTH { PARAM_VALUE.D_BRAM_WIDTH } {
	# Procedure called to update D_BRAM_WIDTH when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.D_BRAM_WIDTH { PARAM_VALUE.D_BRAM_WIDTH } {
	# Procedure called to validate D_BRAM_WIDTH
	return true
}

proc update_PARAM_VALUE.MEM_ADDR_WIDTH { PARAM_VALUE.MEM_ADDR_WIDTH } {
	# Procedure called to update MEM_ADDR_WIDTH when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.MEM_ADDR_WIDTH { PARAM_VALUE.MEM_ADDR_WIDTH } {
	# Procedure called to validate MEM_ADDR_WIDTH
	return true
}

proc update_PARAM_VALUE.MEM_BASE_ADDR { PARAM_VALUE.MEM_BASE_ADDR } {
	# Procedure called to update MEM_BASE_ADDR when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.MEM_BASE_ADDR { PARAM_VALUE.MEM_BASE_ADDR } {
	# Procedure called to validate MEM_BASE_ADDR
	return true
}

proc update_PARAM_VALUE.P_BRAM_DEPTH { PARAM_VALUE.P_BRAM_DEPTH } {
	# Procedure called to update P_BRAM_DEPTH when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.P_BRAM_DEPTH { PARAM_VALUE.P_BRAM_DEPTH } {
	# Procedure called to validate P_BRAM_DEPTH
	return true
}

proc update_PARAM_VALUE.P_BRAM_WIDTH { PARAM_VALUE.P_BRAM_WIDTH } {
	# Procedure called to update P_BRAM_WIDTH when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.P_BRAM_WIDTH { PARAM_VALUE.P_BRAM_WIDTH } {
	# Procedure called to validate P_BRAM_WIDTH
	return true
}

proc update_PARAM_VALUE.WEIGHT_BASE_ADDR { PARAM_VALUE.WEIGHT_BASE_ADDR } {
	# Procedure called to update WEIGHT_BASE_ADDR when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.WEIGHT_BASE_ADDR { PARAM_VALUE.WEIGHT_BASE_ADDR } {
	# Procedure called to validate WEIGHT_BASE_ADDR
	return true
}

proc update_PARAM_VALUE.W_BRAM_DEPTH { PARAM_VALUE.W_BRAM_DEPTH } {
	# Procedure called to update W_BRAM_DEPTH when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.W_BRAM_DEPTH { PARAM_VALUE.W_BRAM_DEPTH } {
	# Procedure called to validate W_BRAM_DEPTH
	return true
}

proc update_PARAM_VALUE.W_BRAM_WIDTH { PARAM_VALUE.W_BRAM_WIDTH } {
	# Procedure called to update W_BRAM_WIDTH when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.W_BRAM_WIDTH { PARAM_VALUE.W_BRAM_WIDTH } {
	# Procedure called to validate W_BRAM_WIDTH
	return true
}


proc update_MODELPARAM_VALUE.D_BRAM_WIDTH { MODELPARAM_VALUE.D_BRAM_WIDTH PARAM_VALUE.D_BRAM_WIDTH } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.D_BRAM_WIDTH}] ${MODELPARAM_VALUE.D_BRAM_WIDTH}
}

proc update_MODELPARAM_VALUE.D_BRAM_DEPTH { MODELPARAM_VALUE.D_BRAM_DEPTH PARAM_VALUE.D_BRAM_DEPTH } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.D_BRAM_DEPTH}] ${MODELPARAM_VALUE.D_BRAM_DEPTH}
}

proc update_MODELPARAM_VALUE.W_BRAM_WIDTH { MODELPARAM_VALUE.W_BRAM_WIDTH PARAM_VALUE.W_BRAM_WIDTH } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.W_BRAM_WIDTH}] ${MODELPARAM_VALUE.W_BRAM_WIDTH}
}

proc update_MODELPARAM_VALUE.W_BRAM_DEPTH { MODELPARAM_VALUE.W_BRAM_DEPTH PARAM_VALUE.W_BRAM_DEPTH } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.W_BRAM_DEPTH}] ${MODELPARAM_VALUE.W_BRAM_DEPTH}
}

proc update_MODELPARAM_VALUE.P_BRAM_WIDTH { MODELPARAM_VALUE.P_BRAM_WIDTH PARAM_VALUE.P_BRAM_WIDTH } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.P_BRAM_WIDTH}] ${MODELPARAM_VALUE.P_BRAM_WIDTH}
}

proc update_MODELPARAM_VALUE.P_BRAM_DEPTH { MODELPARAM_VALUE.P_BRAM_DEPTH PARAM_VALUE.P_BRAM_DEPTH } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.P_BRAM_DEPTH}] ${MODELPARAM_VALUE.P_BRAM_DEPTH}
}

proc update_MODELPARAM_VALUE.CONFIG_WIDTH { MODELPARAM_VALUE.CONFIG_WIDTH PARAM_VALUE.CONFIG_WIDTH } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.CONFIG_WIDTH}] ${MODELPARAM_VALUE.CONFIG_WIDTH}
}

proc update_MODELPARAM_VALUE.MEM_ADDR_WIDTH { MODELPARAM_VALUE.MEM_ADDR_WIDTH PARAM_VALUE.MEM_ADDR_WIDTH } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.MEM_ADDR_WIDTH}] ${MODELPARAM_VALUE.MEM_ADDR_WIDTH}
}

proc update_MODELPARAM_VALUE.MEM_BASE_ADDR { MODELPARAM_VALUE.MEM_BASE_ADDR PARAM_VALUE.MEM_BASE_ADDR } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.MEM_BASE_ADDR}] ${MODELPARAM_VALUE.MEM_BASE_ADDR}
}

proc update_MODELPARAM_VALUE.DATA_BASE_ADDR { MODELPARAM_VALUE.DATA_BASE_ADDR PARAM_VALUE.DATA_BASE_ADDR } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.DATA_BASE_ADDR}] ${MODELPARAM_VALUE.DATA_BASE_ADDR}
}

proc update_MODELPARAM_VALUE.WEIGHT_BASE_ADDR { MODELPARAM_VALUE.WEIGHT_BASE_ADDR PARAM_VALUE.WEIGHT_BASE_ADDR } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.WEIGHT_BASE_ADDR}] ${MODELPARAM_VALUE.WEIGHT_BASE_ADDR}
}


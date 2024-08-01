# Definitional proc to organize widgets for parameters.
proc init_gui { IPINST } {
  ipgui::add_param $IPINST -name "Component_Name"
  #Adding Page
  set Page_0 [ipgui::add_page $IPINST -name "Page 0"]
  ipgui::add_param $IPINST -name "TMP_BUF_DEPTH" -parent ${Page_0}
  ipgui::add_param $IPINST -name "TMP_BUF_WIDTH" -parent ${Page_0}
  ipgui::add_param $IPINST -name "WEIGHT_BUF_DEPTH" -parent ${Page_0}
  ipgui::add_param $IPINST -name "WEIGHT_BUF_WIDTH" -parent ${Page_0}


}

proc update_PARAM_VALUE.TMP_BUF_DEPTH { PARAM_VALUE.TMP_BUF_DEPTH } {
	# Procedure called to update TMP_BUF_DEPTH when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.TMP_BUF_DEPTH { PARAM_VALUE.TMP_BUF_DEPTH } {
	# Procedure called to validate TMP_BUF_DEPTH
	return true
}

proc update_PARAM_VALUE.TMP_BUF_WIDTH { PARAM_VALUE.TMP_BUF_WIDTH } {
	# Procedure called to update TMP_BUF_WIDTH when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.TMP_BUF_WIDTH { PARAM_VALUE.TMP_BUF_WIDTH } {
	# Procedure called to validate TMP_BUF_WIDTH
	return true
}

proc update_PARAM_VALUE.WEIGHT_BUF_DEPTH { PARAM_VALUE.WEIGHT_BUF_DEPTH } {
	# Procedure called to update WEIGHT_BUF_DEPTH when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.WEIGHT_BUF_DEPTH { PARAM_VALUE.WEIGHT_BUF_DEPTH } {
	# Procedure called to validate WEIGHT_BUF_DEPTH
	return true
}

proc update_PARAM_VALUE.WEIGHT_BUF_WIDTH { PARAM_VALUE.WEIGHT_BUF_WIDTH } {
	# Procedure called to update WEIGHT_BUF_WIDTH when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.WEIGHT_BUF_WIDTH { PARAM_VALUE.WEIGHT_BUF_WIDTH } {
	# Procedure called to validate WEIGHT_BUF_WIDTH
	return true
}


proc update_MODELPARAM_VALUE.WEIGHT_BUF_WIDTH { MODELPARAM_VALUE.WEIGHT_BUF_WIDTH PARAM_VALUE.WEIGHT_BUF_WIDTH } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.WEIGHT_BUF_WIDTH}] ${MODELPARAM_VALUE.WEIGHT_BUF_WIDTH}
}

proc update_MODELPARAM_VALUE.WEIGHT_BUF_DEPTH { MODELPARAM_VALUE.WEIGHT_BUF_DEPTH PARAM_VALUE.WEIGHT_BUF_DEPTH } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.WEIGHT_BUF_DEPTH}] ${MODELPARAM_VALUE.WEIGHT_BUF_DEPTH}
}

proc update_MODELPARAM_VALUE.TMP_BUF_WIDTH { MODELPARAM_VALUE.TMP_BUF_WIDTH PARAM_VALUE.TMP_BUF_WIDTH } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.TMP_BUF_WIDTH}] ${MODELPARAM_VALUE.TMP_BUF_WIDTH}
}

proc update_MODELPARAM_VALUE.TMP_BUF_DEPTH { MODELPARAM_VALUE.TMP_BUF_DEPTH PARAM_VALUE.TMP_BUF_DEPTH } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.TMP_BUF_DEPTH}] ${MODELPARAM_VALUE.TMP_BUF_DEPTH}
}


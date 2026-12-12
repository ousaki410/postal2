Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:697 Names Offset:64 Exports Count:755 Exports Offset:394514 Imports Count:265 Imports Offset:392177
GUID:C65388894FAC921394DBAC86B686DE18
Generations Count:1
Performing command: 'obj decompile MoreGame.ACTION_IfDynamicVariable.GetActionString'
function GetActionString()
{
	local string ReturnValue;

	switch(VarType)
	{
		// End:0x1D
		case 0:
			VarTypeStr = "number";
			// End:0x34
			break;
		// End:0x31
		case 1:
			VarTypeStr = "text";
			// End:0x34
			break;
		// End:0xFFFF
		default:
			break;
	}
	switch(Operator)
	{
		// End:0x4D
		case 0:
			OperatorStr = "!=";
			// End:0xA8
			break;
		// End:0x5F
		case 1:
			OperatorStr = "==";
			// End:0xA8
			break;
		// End:0x70
		case 2:
			OperatorStr = ">";
			// End:0xA8
			break;
		// End:0x82
		case 3:
			OperatorStr = ">=";
			// End:0xA8
			break;
		// End:0x93
		case 4:
			OperatorStr = "<";
			// End:0xA8
			break;
		// End:0xA5
		case 5:
			OperatorStr = "<=";
			// End:0xA8
			break;
		// End:0xFFFF
		default:
			break;
	}
	switch(VarType)
	{
		// End:0xC4
		case 0:
			CheckVarStr = string(Number);
			// End:0xDA
			break;
		// End:0xD7
		case 1:
			CheckVarStr = Text;
			// End:0xDA
			break;
		// End:0xFFFF
		default:
			break;
	}
	return __NFUN_168__(__NFUN_168__(__NFUN_168__(__NFUN_168__(ActionString, string(VarName)), VarTypeStr), OperatorStr), CheckVarStr);
	return;
}

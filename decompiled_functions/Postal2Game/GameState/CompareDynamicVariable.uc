Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.GameState.CompareDynamicVariable'
function CompareDynamicVariable()
{
	local name VarName;

	i = 0;
	J0x07:

	// End:0x6A [Loop If]
	if(__NFUN_150__(i, GameStateVariables.Length))
	{
		// End:0x60
		if(__NFUN_254__(GameStateVariables[i].VarName, VarName))
		{
			Value = GameStateVariables[i].Value;
			sValue = GameStateVariables[i].sValue;
			// [Explicit Break]
			goto J0x6A;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	J0x6A:

	switch(Operator)
	{
		// End:0xB2
		case 0:
			// End:0x9C
			if(__NFUN_154__(int(CheckVar), int(0)))
			{
				bResult = __NFUN_181__(Number, Value);				
			}
			else
			{
				bResult = __NFUN_123__(Text, sValue);
			}
			// End:0x2EA
			break;
		// End:0xF3
		case 1:
			// End:0xDD
			if(__NFUN_154__(int(CheckVar), int(0)))
			{
				bResult = __NFUN_180__(Number, Value);				
			}
			else
			{
				bResult = __NFUN_124__(Text, sValue);
			}
			// End:0x2EA
			break;
		// End:0x170
		case 2:
			// End:0x11E
			if(__NFUN_154__(int(CheckVar), int(0)))
			{
				bResult = __NFUN_177__(Value, Number);				
			}
			else
			{
				__NFUN_232__(__NFUN_168__("Invalid ACTION_IfGameStatePL comparison on dynamic string variable", string(VarName)));
			}
			// End:0x2EA
			break;
		// End:0x1ED
		case 3:
			// End:0x19B
			if(__NFUN_154__(int(CheckVar), int(0)))
			{
				bResult = __NFUN_179__(Value, Number);				
			}
			else
			{
				__NFUN_232__(__NFUN_168__("Invalid ACTION_IfGameStatePL comparison on dynamic string variable", string(VarName)));
			}
			// End:0x2EA
			break;
		// End:0x26A
		case 4:
			// End:0x218
			if(__NFUN_154__(int(CheckVar), int(0)))
			{
				bResult = __NFUN_176__(Value, Number);				
			}
			else
			{
				__NFUN_232__(__NFUN_168__("Invalid ACTION_IfGameStatePL comparison on dynamic string variable", string(VarName)));
			}
			// End:0x2EA
			break;
		// End:0x2E7
		case 5:
			// End:0x295
			if(__NFUN_154__(int(CheckVar), int(0)))
			{
				bResult = __NFUN_178__(Value, Number);				
			}
			else
			{
				__NFUN_232__(__NFUN_168__("Invalid ACTION_IfGameStatePL comparison on dynamic string variable", string(VarName)));
			}
			// End:0x2EA
			break;
		// End:0xFFFF
		default:
			break;
	}
	return bResult;
	return;
}

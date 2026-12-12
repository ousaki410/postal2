Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.GameState.SetDynamicVariable'
function SetDynamicVariable()
{
	local name VarName;

	UseIndex = -1;
	i = 0;
	J0x12:

	// End:0x54 [Loop If]
	if(__NFUN_150__(i, GameStateVariables.Length))
	{
		// End:0x4A
		if(__NFUN_254__(GameStateVariables[i].VarName, VarName))
		{
			UseIndex = i;
			// [Explicit Break]
			goto J0x54;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x12;
	}
	J0x54:

	// End:0x82
	if(__NFUN_154__(UseIndex, -1))
	{
		GameStateVariables.Length = __NFUN_146__(GameStateVariables.Length, 1);
		UseIndex = __NFUN_147__(GameStateVariables.Length, 1);
	}
	GameStateVariables[UseIndex].VarName = VarName;
	// End:0x123
	if(__NFUN_154__(int(VarType), int(1)))
	{
		// End:0xD1
		if(__NFUN_154__(int(Operator), int(2)))
		{
			GameStateVariables[UseIndex].sValue = Text;			
		}
		else
		{
			__NFUN_232__(__NFUN_168__("Invalid ACTION_SetGameStatePL operation on dynamic string variable", string(VarName)));
		}		
	}
	else
	{
		// End:0x14C
		if(__NFUN_154__(int(Operator), int(2)))
		{
			GameStateVariables[UseIndex].Value = Number;			
		}
		else
		{
			// End:0x176
			if(__NFUN_154__(int(Operator), int(0)))
			{
				__NFUN_184__(GameStateVariables[UseIndex].Value, Number);				
			}
			else
			{
				// End:0x1A0
				if(__NFUN_154__(int(Operator), int(1)))
				{
					__NFUN_182__(GameStateVariables[UseIndex].Value, Number);					
				}
				else
				{
					__NFUN_232__(__NFUN_168__("Invalid ACTION_SetGameStatePL operation on dynamic number variable", string(VarName)));
				}
			}
		}
	}
	GameStateVariables[UseIndex].bDayOnly = bCurrentDayOnly;
	return;
}

Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.ACTION_NavigationPoint.SetIntValueFor'
function SetIntValueFor()
{
	local int UseVal;

	TempVal = float(UseVal);
	switch(ActionValue)
	{
		// End:0x24
		case 3:
			TempVal = ActionValueNum;
		// End:0x35
		case 4:
			__NFUN_184__(TempVal, ActionValueNum);
		// End:0x46
		case 5:
			__NFUN_182__(TempVal, ActionValueNum);
		// End:0xFFFF
		default:
			__NFUN_232__(__NFUN_168__("Illegal ActionValue in", string(self)));
			// End:0x6B
			break;
			break;
	}
	UseVal = int(TempVal);
	return;
}

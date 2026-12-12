Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.ACTION_SetAlertness.GetActionString'
function GetActionString()
{
	local string ReturnValue;

	switch(Alertness)
	{
		// End:0x21
		case 0:
			S = "Ignore all";
			// End:0x87
			break;
		// End:0x3F
		case 1:
			S = "Ignore enemies";
			// End:0x87
			break;
		// End:0x5D
		case 2:
			S = "Stay on script";
			// End:0x87
			break;
		// End:0x84
		case 3:
			S = "Leave script for combat";
			// End:0x87
			break;
		// End:0xFFFF
		default:
			break;
	}
	return __NFUN_168__(ActionString, S);
	return;
}

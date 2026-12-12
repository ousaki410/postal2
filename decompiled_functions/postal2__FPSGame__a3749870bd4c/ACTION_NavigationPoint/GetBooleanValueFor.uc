Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.ACTION_NavigationPoint.GetBooleanValueFor'
function GetBooleanValueFor()
{
	local bool bUseVal;

	switch(ActionValue)
	{
		// End:0x11
		case 0:
			return false;
			// End:0x51
			break;
		// End:0x1B
		case 1:
			return true;
			// End:0x51
			break;
		// End:0x2C
		case 2:
			return __NFUN_129__(bUseVal);
			// End:0x51
			break;
		// End:0xFFFF
		default:
			__NFUN_232__(__NFUN_168__("Illegal ActionValue in", string(self)));
			// End:0x51
			break;
			break;
	}
	return;
}

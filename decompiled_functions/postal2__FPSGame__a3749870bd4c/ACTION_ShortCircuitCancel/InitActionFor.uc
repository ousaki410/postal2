Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.ACTION_ShortCircuitCancel.InitActionFor'
function InitActionFor()
{
	local @NULL C;

	// End:0x27
	if(__NFUN_119__(C.ShortCircuitScript, none))
	{
		C.ShortCircuitScript = none;		
	}
	else
	{
		__NFUN_231__(__NFUN_168__(__NFUN_168__(__NFUN_168__(string(self), "in ShortCircuitCancel:"), string(C)), "short-circuit was already disabled. (This message is usually harmless but may indicate a problem with your script. Check it just to make sure.)"));
	}
	return false;
	return;
}

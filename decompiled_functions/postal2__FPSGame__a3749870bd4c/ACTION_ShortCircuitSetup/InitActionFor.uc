Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.ACTION_ShortCircuitSetup.InitActionFor'
function InitActionFor()
{
	local @NULL C;

	// End:0x22
	foreach C.__NFUN_313__(Class'FPSGame.ScriptedSequence', UseScript, ShortCircuitTag)
	{
		// End:0x22
		break;		
	}	
	// End:0x45
	if(__NFUN_119__(UseScript, none))
	{
		C.ShortCircuitScript = UseScript;		
	}
	else
	{
		__NFUN_232__(__NFUN_168__(__NFUN_168__(string(self), "could not find short-circuit sequence with tag"), string(ShortCircuitTag)));
	}
	return false;
	return;
}

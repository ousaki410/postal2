Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.ACTION_DestroyActor.InitActionFor'
function InitActionFor()
{
	local @NULL C;

	// End:0x58
	if(__NFUN_255__(DestroyTag, 'None'))
	{
		// End:0x57
		foreach C.__NFUN_304__(Class'Engine.Actor', A, DestroyTag)
		{
			A.__NFUN_279__();
			__NFUN_231__(__NFUN_168__("Destroyed actor:", string(A)));			
		}		
	}
	return false;
	return;
}

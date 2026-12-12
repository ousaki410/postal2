Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.PlayerController.GetSubtitleManager'
function GetSubtitleManager()
{
	local @NULL S;

	// End:0x22
	if(__NFUN_154__(int(Level.NetMode), int(NM_DedicatedServer)))
	{
		S = none;
		return;
	}
	// End:0x4C
	foreach __NFUN_304__(Class'Engine.SubtitleManager', A)
	{
		// End:0x4B
		if(__NFUN_119__(A, none))
		{
			S = A;			
			return;
		}		
	}	
	S = __NFUN_278__(Class'Engine.SubtitleManager',,, Location, Rotation);
	return;
	return;
}

Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Actor.PreSaveGame'
event PreSaveGame()
{
	GetAnimParams(0, SaveAnim, SaveFrame, SaveRate);
	// End:0x33
	if(__NFUN_176__(SaveFrame, 0.0000000))
	{
		SaveFrame = 0.0000000;		
	}
	else
	{
		// End:0x4D
		if(__NFUN_177__(SaveFrame, 1.0000000))
		{
			SaveFrame = 1.0000000;
		}
	}
	return;
}

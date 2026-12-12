Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2310 Names Offset:64 Exports Count:1316 Exports Offset:431068 Imports Count:953 Imports Offset:422504
GUID:0CF5F0CE449FB538E19E01A0D676A120
Generations Count:1
Performing command: 'obj decompile PLGame.PLPostalDude.DudeCheckHeadSkin'
function DudeCheckHeadSkin()
{
	DudeCheckHeadOffset();
	// End:0x5B
	if(__NFUN_129__(PLGameInfo(Level.Game).DudeShouldBeBandaged()))
	{
		// End:0x58
		if(__NFUN_114__(myHead.Skins[1], PostInjuryHeadSkin))
		{
			myHead.Skins[1] = PreInjuryHeadSkin;
		}		
	}
	else
	{
		// End:0x8B
		if(__NFUN_114__(myHead.Skins[1], PreInjuryHeadSkin))
		{
			myHead.Skins[1] = PostInjuryHeadSkin;
		}
	}
	return;
}

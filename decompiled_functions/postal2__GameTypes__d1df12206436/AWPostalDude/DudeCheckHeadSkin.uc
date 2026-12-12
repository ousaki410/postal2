Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.AWPostalDude.DudeCheckHeadSkin'
function DudeCheckHeadSkin()
{
	// End:0x79
	if(P2GameInfoSingle(Level.Game).GetClassicDude())
	{
		// End:0x79
		if(__NFUN_130__(__NFUN_119__(myHead, none), __NFUN_114__(myHead.Mesh, default.ExpectedHeadMesh)))
		{
			myHead.LinkMesh(OldHeadMesh, true);
			myHead.Skins[0] = Class'Inventory.DudeClothesInv'.default.HeadSkin;
		}
	}
	DudeCheckHeadOffset();
	// End:0xD4
	if(__NFUN_129__(P2GameInfoSingle(Level.Game).IsWeekend()))
	{
		// End:0xD1
		if(__NFUN_114__(myHead.Skins[1], PostInjuryHeadSkin))
		{
			myHead.Skins[1] = PreInjuryHeadSkin;
		}		
	}
	else
	{
		// End:0x104
		if(__NFUN_114__(myHead.Skins[1], PreInjuryHeadSkin))
		{
			myHead.Skins[1] = PostInjuryHeadSkin;
		}
	}
	return;
}

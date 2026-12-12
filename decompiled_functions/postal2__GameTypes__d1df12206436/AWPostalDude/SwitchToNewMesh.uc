Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.AWPostalDude.SwitchToNewMesh'
function SwitchToNewMesh()
{
	local @NULL NewMesh;

	SetMyMesh(NewMesh, NewCoreMesh, true);
	SetMySkin(NewSkin);
	LinkAnims();
	PlayWaiting();
	// End:0x75
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(AWDudeHead(myHead), none), __NFUN_114__(myHead.Mesh, ExpectedHeadMesh)), __NFUN_114__(PreClothesChangeHeadSkin, none)))
	{
		PreClothesChangeHeadSkin = myHead.Skins[0];
	}
	// End:0xC5
	if(__NFUN_130__(__NFUN_114__(NewHeadMesh, Class'Inventory.DudeClothesInv'.default.HeadMesh), __NFUN_114__(NewHeadSkin, Class'Inventory.DudeClothesInv'.default.HeadSkin)))
	{
		NewHeadMesh = ExpectedHeadMesh;
		NewHeadSkin = PreInjuryHeadSkin;
		bSwappedFromOldDude = true;
	}
	myHead.LinkMesh(NewHeadMesh, true);
	// End:0x138
	if(__NFUN_130__(__NFUN_119__(AWDudeHead(myHead), none), __NFUN_114__(NewHeadMesh, ExpectedHeadMesh)))
	{
		AWDudeHead(myHead).SetMainSkin(NewHeadSkin);
		// End:0x135
		if(__NFUN_119__(PreClothesChangeHeadSkin, none))
		{
			myHead.Skins[0] = PreClothesChangeHeadSkin;
		}		
	}
	else
	{
		myHead.Skins[0] = NewHeadSkin;
	}
	// End:0x160
	if(bSwappedFromOldDude)
	{
		DudeCheckHeadSkin();		
	}
	else
	{
		DudeCheckHeadOffset();
	}
	return;
}

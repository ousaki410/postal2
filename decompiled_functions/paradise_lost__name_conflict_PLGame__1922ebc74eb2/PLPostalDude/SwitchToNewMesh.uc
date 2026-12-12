Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2109 Names Offset:64 Exports Count:961 Exports Offset:312745 Imports Count:874 Imports Offset:304892
GUID:3E7D40B949F5872DF3822F818FEC0F3F
Generations Count:1
Performing command: 'obj decompile (name_conflict)_PLGame.PLPostalDude.SwitchToNewMesh'
function SwitchToNewMesh()
{
	local @NULL NewMesh;

	SetMyMesh(NewMesh, NewCoreMesh, true);
	SetMySkin(NewSkin);
	LinkAnims();
	PlayWaiting();
	// End:0x78
	if(__NFUN_130__(__NFUN_114__(NewHeadMesh, Class'Inventory.DudeClothesInv'.default.HeadMesh), __NFUN_114__(NewHeadSkin, Class'Inventory.DudeClothesInv'.default.HeadSkin)))
	{
		NewHeadMesh = ExpectedHeadMesh;
		NewHeadSkin = PreInjuryHeadSkin;
		bSwappedFromOldDude = true;
	}
	myHead.LinkMesh(NewHeadMesh, true);
	// End:0xCA
	if(__NFUN_130__(__NFUN_119__(AWDudeHead(myHead), none), __NFUN_114__(NewHeadMesh, ExpectedHeadMesh)))
	{
		AWDudeHead(myHead).SetMainSkin(NewHeadSkin);		
	}
	else
	{
		myHead.Skins[0] = NewHeadSkin;
	}
	return;
}

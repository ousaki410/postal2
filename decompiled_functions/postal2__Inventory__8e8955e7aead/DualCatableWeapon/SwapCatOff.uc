Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.DualCatableWeapon.SwapCatOff'
function SwapCatOff()
{
	// End:0x24
	if(__NFUN_119__(P2WeaponAttachment(ThirdPersonActor), none))
	{
		P2WeaponAttachment(ThirdPersonActor).SwapCatOff();
	}
	// End:0x33
	if(bAttachCat)
	{
		RemoveCat();
	}
	// End:0x53
	if(DoSwapHands())
	{
		LinkMesh(OldMesh, true);
		bOldHands = true;		
	}
	else
	{
		LinkMesh(default.Mesh);
		bOldHands = false;
	}
	SetLeftArmVisibility();
	MFTexture = default.MFTexture;
	ShotMarkerMade = default.ShotMarkerMade;
	BulletHitMarkerMade = default.BulletHitMarkerMade;
	PawnHitMarkerMade = default.PawnHitMarkerMade;
	return;
}

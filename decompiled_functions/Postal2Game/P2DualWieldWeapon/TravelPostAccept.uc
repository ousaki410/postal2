Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2DualWieldWeapon.TravelPostAccept'
event TravelPostAccept()
{
	super.TravelPostAccept();
	// End:0x22
	if(__NFUN_130__(bAllowDualWielding, __NFUN_114__(LeftWeapon, none)))
	{
		SetupDualWielding();
	}
	// End:0x47
	if(__NFUN_130__(bDualWielding, __NFUN_119__(LeftWeapon, none)))
	{
		LeftWeapon.BringUp();
	}
	SetLeftArmVisibility();
	ChangeWeaponHoldStyle();
	return;
}

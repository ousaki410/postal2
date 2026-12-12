Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.PartnerController.SwitchToSniperRifle'
function SwitchToSniperRifle()
{
	local @NULL Rifle;

	Rifle = RifleWeapon(Pawn.FindInventoryType(Class'Inventory.RifleWeapon'));
	// End:0x6F
	if(__NFUN_119__(Rifle, none))
	{
		Rifle.TraceAccuracy = 0.0000000;
		// End:0x6F
		if(__NFUN_119__(Rifle.AmmoType, none))
		{
			Rifle.AmmoType.ProjectileClass = Class'PLPawns.PartnerRifleProjectile';
		}
	}
	SwitchToThisWeapon(8, 1);
	return;
}

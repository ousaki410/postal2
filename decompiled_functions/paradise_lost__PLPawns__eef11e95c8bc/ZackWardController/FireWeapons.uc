Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.ZackWardController.FireWeapons'
function FireWeapons()
{
	local @NULL DualWieldWeapon;

	// End:0x11
	if(__NFUN_154__(CurrentBurstCount, MaxBurstCount))
	{
		return;
	}
	// End:0x84
	if(__NFUN_130__(bFireRightWeapon, __NFUN_119__(Pawn.Weapon, none)))
	{
		Pawn.Weapon.TraceFire(Pawn.Weapon.TraceAccuracy, 0.0000000, 0.0000000);
		Pawn.Weapon.LocalFire();		
	}
	else
	{
		// End:0xC5
		if(__NFUN_119__(LeftWeapon, none))
		{
			LeftWeapon.TraceFire(LeftWeapon.TraceAccuracy, 0.0000000, 0.0000000);
			LeftWeapon.LocalFire();
		}
	}
	bFireRightWeapon = __NFUN_129__(bFireRightWeapon);
	__NFUN_165__(CurrentBurstCount);
	return;
}

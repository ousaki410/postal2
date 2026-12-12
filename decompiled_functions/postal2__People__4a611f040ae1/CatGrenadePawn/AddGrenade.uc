Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1144 Names Offset:64 Exports Count:1301 Exports Offset:263546 Imports Count:594 Imports Offset:258245
GUID:F920C55D48D6FE3516F41C9FF715B4F8
Generations Count:1
Performing command: 'obj decompile People.CatGrenadePawn.AddGrenade'
function AddGrenade()
{
	local float GScale;

	// End:0x2B
	if(__NFUN_130__(__NFUN_119__(MyGrenadeClass, none), __NFUN_119__(Grenade, none)))
	{
		Grenade.__NFUN_279__();
		Grenade = none;
	}
	// End:0x62
	if(__NFUN_114__(Grenade, none))
	{
		// End:0x53
		if(__NFUN_119__(MyGrenadeClass, none))
		{
			Grenade = __NFUN_278__(MyGrenadeClass, self);			
		}
		else
		{
			Grenade = __NFUN_278__(Class'Inventory.xCatGrenadeProjectile', self);
		}
	}
	// End:0xE6
	if(__NFUN_119__(Grenade, none))
	{
		Grenade.__NFUN_262__(false, false, false);
		Grenade.SetDrawScale(GScale);
		Grenade.__NFUN_3970__(0);
		AttachToBone(Grenade, 'Bip01 pelvis');
		Grenade.SetRelativeRotation(rot(16384, 0, 0));
		Grenade.SetRelativeLocation(vect(0.0000000, -2.0000000, 0.0000000));
	}
	return;
}

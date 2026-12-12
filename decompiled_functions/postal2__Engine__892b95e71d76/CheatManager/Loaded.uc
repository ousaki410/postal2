Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.CheatManager.Loaded'
exec function Loaded()
{
	local @NULL Inv;

	// End:0x24
	if(__NFUN_155__(int(Outer.Level.NetMode), int(NM_Standalone)))
	{
		return;
	}
	Outer.Pawn.GiveWeapon("WarClassLight.WeapCOGAssaultRifle");
	Outer.Pawn.GiveWeapon("WarClassLight.WeapCOGLightPlasma");
	Outer.Pawn.GiveWeapon("WarClassLight.WeapCOGPistol");
	Outer.Pawn.GiveWeapon("WarClassHeavy.WeapCOGMinigun");
	Outer.Pawn.GiveWeapon("WarClassLight.WeapGeistSniperRifle");
	Outer.Pawn.GiveWeapon("WarClassLight.WeapGeistGrenadeLauncher");
	Inv = Outer.Pawn.Inventory;
	J0x19D:

	// End:0x238 [Loop If]
	if(__NFUN_119__(Inv, none))
	{
		Weap = Weapon(Inv);
		// End:0x208
		if(__NFUN_130__(__NFUN_119__(Weap, none), __NFUN_119__(Weap.AmmoType, none)))
		{
			Weap.AmmoType.AmmoAmount = Weap.AmmoType.MaxAmmo;
		}
		__NFUN_165__(Count);
		// End:0x221
		if(__NFUN_151__(Count, 5000))
		{
			// [Explicit Break]
			goto J0x238;
		}
		Inv = Inv.Inventory;
		// [Loop Continue]
		goto J0x19D;
	}
	J0x238:

	return;
}

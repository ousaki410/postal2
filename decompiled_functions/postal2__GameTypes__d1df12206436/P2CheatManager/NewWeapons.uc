Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2CheatManager.NewWeapons'
exec function NewWeapons()
{
	local @NULL thisinv;

	// End:0x3F
	if(__NFUN_132__(__NFUN_114__(P2GameInfo(Outer.Level.Game), none), __NFUN_129__(FPSPlayer(Outer).DebugEnabled())))
	{
		return;
	}
	P2Pawn(Outer.Pawn).CreateInventory("AWInventory.MacheteWeapon");
	P2Pawn(Outer.Pawn).CreateInventory("AWInventory.SledgeWeapon");
	P2Pawn(Outer.Pawn).CreateInventory("AWInventory.ScytheWeapon");
	P2Pawn(Outer.Pawn).CreateInventory("AWPStuff.BaseballBatWeapon");
	P2Pawn(Outer.Pawn).CreateInventory("AWPStuff.ChainSawWeapon");
	P2Pawn(Outer.Pawn).CreateInventory("AWPStuff.DustersWeapon");
	P2Pawn(Outer.Pawn).CreateInventory("AWPStuff.FlameWeapon");
	P2Pawn(Outer.Pawn).CreateInventory("AWPStuff.SawnOffWeapon");
	P2Pawn(Outer.Pawn).CreateInventory("EDStuff.ShearsWeapon");
	P2Pawn(Outer.Pawn).CreateInventory("EDStuff.AxeWeapon");
	P2Pawn(Outer.Pawn).CreateInventory("EDStuff.BaliWeapon");
	P2Pawn(Outer.Pawn).CreateInventory("EDStuff.DynamiteWeapon");
	P2Pawn(Outer.Pawn).CreateInventory("EDStuff.GSelectWeapon");
	P2Pawn(Outer.Pawn).CreateInventory("EDStuff.MP5Weapon");
	P2Pawn(Outer.Pawn).CreateInventory("EDStuff.GrenadeLauncherWeapon");
	P2Pawn(Outer.Pawn).CreateInventory("EDStuff.GSelectWeaponReloadable");
	P2Pawn(Outer.Pawn).CreateInventory("EDStuff.MP5WeaponReloadable");
	P2Pawn(Outer.Pawn).CreateInventory("AWPStuff.CatLauncherWeapon");
	P2Pawn(Outer.Pawn).CreateInventory("AWPStuff.AWPGrenadeLauncherWeapon");
	thisinv = P2Pawn(Outer.Pawn).Inventory;
	J0x46D:

	// End:0x4B5 [Loop If]
	if(__NFUN_119__(thisinv, none))
	{
		// End:0x49E
		if(__NFUN_119__(P2Weapon(thisinv), none))
		{
			P2Weapon(thisinv).bJustMade = false;
		}
		thisinv = thisinv.Inventory;
		// [Loop Continue]
		goto J0x46D;
	}
	__NFUN_231__("NewWeapons done");
	return;
}

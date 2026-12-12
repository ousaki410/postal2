Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2CheatManager.OldWeapons'
exec function OldWeapons()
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
	P2Pawn(Outer.Pawn).CreateInventory("Inventory.BatonWeapon");
	P2Pawn(Outer.Pawn).CreateInventory("Inventory.ShovelWeapon");
	P2Pawn(Outer.Pawn).CreateInventory("Inventory.ShockerWeapon");
	P2Pawn(Outer.Pawn).CreateInventory("Inventory.PistolWeapon");
	P2Pawn(Outer.Pawn).CreateInventory("Inventory.ShotgunWeapon");
	P2Pawn(Outer.Pawn).CreateInventory("Inventory.MachinegunWeapon");
	P2Pawn(Outer.Pawn).CreateInventory("Inventory.GasCanWeapon");
	P2Pawn(Outer.Pawn).CreateInventory("Inventory.CowHeadWeapon");
	P2Pawn(Outer.Pawn).CreateInventory("Inventory.GrenadeWeapon");
	P2Pawn(Outer.Pawn).CreateInventory("Inventory.ScissorsWeapon");
	P2Pawn(Outer.Pawn).CreateInventory("Inventory.MolotovWeapon");
	P2Pawn(Outer.Pawn).CreateInventory("Inventory.RifleWeapon");
	P2Pawn(Outer.Pawn).CreateInventory("Inventory.LauncherWeapon");
	P2Pawn(Outer.Pawn).CreateInventory("Inventory.NapalmWeapon");
	// End:0x422
	if(P2Player(Outer).bPlegg)
	{
		P2Pawn(Outer.Pawn).CreateInventory("Inventory.PlagueWeapon");
	}
	thisinv = P2Pawn(Outer.Pawn).Inventory;
	J0x444:

	// End:0x48C [Loop If]
	if(__NFUN_119__(thisinv, none))
	{
		// End:0x475
		if(__NFUN_119__(P2Weapon(thisinv), none))
		{
			P2Weapon(thisinv).bJustMade = false;
		}
		thisinv = thisinv.Inventory;
		// [Loop Continue]
		goto J0x444;
	}
	__NFUN_231__("OldWeapons done");
	return;
}

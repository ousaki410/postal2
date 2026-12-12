Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2CheatManager.PackNHeat'
exec function PackNHeat()
{
	local @NULL thisinv;

	// End:0x19
	if(__NFUN_129__(RecordCheater("PackNHeat", true)))
	{
		return;
	}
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
	P2Pawn(Outer.Pawn).CreateInventory("EDStuff.GrenadeLauncherWeapon");
	P2Pawn(Outer.Pawn).CreateInventory("EDStuff.MP5Weapon");
	// End:0x671
	if(P2Player(Outer).bPlegg)
	{
		P2Pawn(Outer.Pawn).CreateInventory("Inventory.PlagueWeapon");
	}
	// End:0x6C2
	if(P2Player(Outer).bFlubber)
	{
		P2Pawn(Outer.Pawn).CreateInventory("Inventory.BoxLauncherWeapon");
	}
	// End:0x711
	if(P2Player(Outer).bOldskool)
	{
		P2Pawn(Outer.Pawn).CreateInventory("EDStuff.BetaShotgunWeapon");
	}
	// End:0x75F
	if(P2Player(Outer).bNuts)
	{
		P2Pawn(Outer.Pawn).CreateInventory("Inventory.MrDKNadeWeapon");
	}
	// End:0x7AA
	if(P2Player(Outer).bProtest)
	{
		P2Pawn(Outer.Pawn).CreateInventory("P2R.ProtestSignWeapon");
	}
	// End:0x7F3
	if(P2Player(Outer).bRads)
	{
		P2Pawn(Outer.Pawn).CreateInventory("AWPStuff.NukeWeapon");
	}
	thisinv = P2Pawn(Outer.Pawn).Inventory;
	J0x815:

	// End:0x85D [Loop If]
	if(__NFUN_119__(thisinv, none))
	{
		// End:0x846
		if(__NFUN_119__(P2Weapon(thisinv), none))
		{
			P2Weapon(thisinv).bJustMade = false;
		}
		thisinv = thisinv.Inventory;
		// [Loop Continue]
		goto J0x815;
	}
	return;
}

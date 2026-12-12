Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2109 Names Offset:64 Exports Count:961 Exports Offset:312745 Imports Count:874 Imports Offset:304892
GUID:3E7D40B949F5872DF3822F818FEC0F3F
Generations Count:1
Performing command: 'obj decompile (name_conflict)_PLGame.PLCheatManager.PackNHeat'
exec function PackNHeat()
{
	local @NULL thisinv;

	// End:0x19
	if(__NFUN_129__(RecordCheater("PackNHeat", true)))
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
	P2Pawn(Outer.Pawn).CreateInventory("AWPStuff.BaseballBatWeapon");
	P2Pawn(Outer.Pawn).CreateInventory("AWPStuff.DustersWeapon");
	P2Pawn(Outer.Pawn).CreateInventory("AWPStuff.FlameWeapon");
	P2Pawn(Outer.Pawn).CreateInventory("EDStuff.ShearsWeapon");
	P2Pawn(Outer.Pawn).CreateInventory("EDStuff.AxeWeapon");
	P2Pawn(Outer.Pawn).CreateInventory("EDStuff.BaliWeapon");
	P2Pawn(Outer.Pawn).CreateInventory("EDStuff.DynamiteWeapon");
	P2Pawn(Outer.Pawn).CreateInventory("EDStuff.GSelectWeapon");
	P2Pawn(Outer.Pawn).CreateInventory("EDStuff.GrenadeLauncherWeapon");
	P2Pawn(Outer.Pawn).CreateInventory("EDStuff.MP5Weapon");
	// End:0x606
	if(P2Player(Outer).bPlegg)
	{
		P2Pawn(Outer.Pawn).CreateInventory("Inventory.PlagueWeapon");
	}
	// End:0x657
	if(P2Player(Outer).bFlubber)
	{
		P2Pawn(Outer.Pawn).CreateInventory("Inventory.BoxLauncherWeapon");
	}
	// End:0x6A6
	if(P2Player(Outer).bOldskool)
	{
		P2Pawn(Outer.Pawn).CreateInventory("EDStuff.BetaShotgunWeapon");
	}
	// End:0x6F4
	if(P2Player(Outer).bNuts)
	{
		P2Pawn(Outer.Pawn).CreateInventory("Inventory.MrDKNadeWeapon");
	}
	// End:0x73F
	if(P2Player(Outer).bProtest)
	{
		P2Pawn(Outer.Pawn).CreateInventory("P2R.ProtestSignWeapon");
	}
	// End:0x788
	if(P2Player(Outer).bRads)
	{
		P2Pawn(Outer.Pawn).CreateInventory("AWPStuff.NukeWeapon");
	}
	P2Pawn(Outer.Pawn).CreateInventory("PLInventory.BeanBagWeapon");
	P2Pawn(Outer.Pawn).CreateInventory("PLInventory.FGrenadeWeapon");
	P2Pawn(Outer.Pawn).CreateInventory("PLInventory.LeverActionShotgunWeapon");
	P2Pawn(Outer.Pawn).CreateInventory("PLInventory.RevolverWeapon");
	// End:0x8C1
	if(PLPlayer(Outer).bWeed)
	{
		P2Pawn(Outer.Pawn).CreateInventory("PLInventory.WeedWeapon");
	}
	// End:0x911
	if(PLPlayer(Outer).bDong)
	{
		P2Pawn(Outer.Pawn).CreateInventory("PLInventory.PL_DildoWeapon");
	}
	// End:0x960
	if(PLPlayer(Outer).bSord)
	{
		P2Pawn(Outer.Pawn).CreateInventory("PLInventory.PLSwordWeapon");
	}
	thisinv = P2Pawn(Outer.Pawn).Inventory;
	J0x982:

	// End:0x9CA [Loop If]
	if(__NFUN_119__(thisinv, none))
	{
		// End:0x9B3
		if(__NFUN_119__(P2Weapon(thisinv), none))
		{
			P2Weapon(thisinv).bJustMade = false;
		}
		thisinv = thisinv.Inventory;
		// [Loop Continue]
		goto J0x982;
	}
	return;
}

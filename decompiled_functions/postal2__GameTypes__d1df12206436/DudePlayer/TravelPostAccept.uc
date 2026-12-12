Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.DudePlayer.TravelPostAccept'
event TravelPostAccept()
{
	local @NULL checkg;

	super(P2Player).TravelPostAccept();
	checkg = P2GameInfoSingle(Level.Game);
	// End:0x14F
	if(__NFUN_132__(__NFUN_132__(__NFUN_114__(checkg, none), __NFUN_114__(checkg.TheGameState, none)), __NFUN_130__(checkg.TheGameState.bFirstLevelOfDay, __NFUN_129__(checkg.bLoadedSavedGame))))
	{
		SwitchToLastWeaponInGroup(int(MyPawn.HandsClass.default.InventoryGroup));
		// End:0xE4
		if(__NFUN_119__(MyPawn.Weapon, none))
		{
			LastWeaponGroupHands = int(MyPawn.Weapon.InventoryGroup);
			LastWeaponOffsetHands = int(MyPawn.Weapon.GroupOffset);
		}
		SwitchToThisPowerup(int(Class'Inventory.MapInv'.default.InventoryGroup), int(Class'Inventory.MapInv'.default.GroupOffset));
		// End:0x14C
		if(__NFUN_176__(float(MyPawn.Health), MyPawn.HealthMax))
		{
			MyPawn.Health = int(MyPawn.HealthMax);
		}		
	}
	else
	{
		// End:0x1A0
		if(__NFUN_153__(checkg.TheGameState.LastSelectedInventoryGroup, 0))
		{
			SwitchToThisPowerup(checkg.TheGameState.LastSelectedInventoryGroup, checkg.TheGameState.LastSelectedInventoryOffset);
		}
	}
	// End:0x20A
	if(__NFUN_119__(MyPawn.Weapon, none))
	{
		// End:0x20A
		if(__NFUN_154__(int(MyPawn.Weapon.InventoryGroup), int(MyPawn.HandsClass.default.InventoryGroup)))
		{
			SwitchToLastWeaponInGroup(int(MyPawn.HandsClass.default.InventoryGroup));
		}
	}
	// End:0x230
	if(checkg.VerifySeqTime())
	{
		MyPawn.TakesOnFireDamage = 0.0000000;
	}
	MyPawn.bPlayerStarting = false;
	// End:0x2AB
	if(__NFUN_181__(P2GameInfoSingle(Level.Game).TheGameState.CheatGameSpeed, float(0)))
	{
		Level.Game.SetGameSpeed(P2GameInfoSingle(Level.Game).TheGameState.CheatGameSpeed);
	}
	// End:0x2E6
	if(P2GameInfoSingle(Level.Game).TheGameState.bMightyFoot)
	{
		RestoreCheat("MightyFoot");
	}
	// End:0x321
	if(P2GameInfoSingle(Level.Game).TheGameState.bSuperMario)
	{
		RestoreCheat("SuperMario");
	}
	// End:0x35B
	if(P2GameInfoSingle(Level.Game).TheGameState.bSonicBoom)
	{
		RestoreCheat("SonicBoom");
	}
	// End:0x393
	if(P2GameInfoSingle(Level.Game).TheGameState.bMoonMan)
	{
		RestoreCheat("MoonMan");
	}
	return;
}

Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2CheatManager.RestoreCheat'
exec function RestoreCheat()
{
	local string CheatToRestore;

	// End:0x36
	if(__NFUN_129__(P2GameInfoSingle(Outer.Level.Game).TheGameState.DidPlayerCheat()))
	{
		return;
	}
	__NFUN_231__(__NFUN_168__("Restoring cheat after post travel:", CheatToRestore));
	// End:0x1AA
	if(__NFUN_122__(CheatToRestore, "MightyFoot"))
	{
		p2p = P2Player(Outer).MyPawn;
		// End:0xE1
		if(P2GameInfoSingle(Outer.Level.Game).TheGameState.bMightyFoot)
		{
			thisinv = p2p.CreateInventoryByClass(Class'AWPStuff.MightyFootWeapon');			
		}
		else
		{
			thisinv = p2p.CreateInventoryByClass(Class'Inventory.FootWeapon');
		}
		// End:0x1AA
		if(__NFUN_119__(FootWeapon(thisinv), none))
		{
			p2p.MyFoot = P2Weapon(thisinv);
			p2p.MyFoot.__NFUN_113__('Idle');
			p2p.MyFoot.bJustMade = false;
			// End:0x191
			if(__NFUN_119__(p2p.Controller, none))
			{
				p2p.Controller.NotifyAddInventory(p2p.MyFoot);
			}
			p2p.ClientSetFoot(P2Weapon(thisinv));
		}
	}
	// End:0x240
	if(__NFUN_122__(CheatToRestore, "SuperMario"))
	{
		P2Player(Outer).MyPawn.JumpZ = __NFUN_171__(P2Player(Outer).MyPawn.default.JumpZ, 2.0000000);
		P2Player(Outer).MyPawn.MaxFallSpeed = __NFUN_171__(P2Player(Outer).MyPawn.default.MaxFallSpeed, 2.0000000);
	}
	// End:0x337
	if(__NFUN_122__(CheatToRestore, "SonicBoom"))
	{
		P2Player(Outer).MyPawn.GroundSpeedMult = 2.0000000;
		P2Player(Outer).MyPawn.AccelRate = __NFUN_171__(P2Player(Outer).MyPawn.default.AccelRate, 2.0000000);
		P2Player(Outer).MyPawn.LadderSpeed = __NFUN_171__(P2Player(Outer).MyPawn.default.LadderSpeed, 2.0000000);
		P2Player(Outer).MyPawn.AirSpeed = __NFUN_171__(P2Player(Outer).MyPawn.default.AirSpeed, 2.0000000);
	}
	// End:0x379
	if(__NFUN_122__(CheatToRestore, "MoonMan"))
	{
		// End:0x378
		foreach Outer.__NFUN_304__(Class'Engine.PhysicsVolume', pv)
		{
			pv.Gravity = MoonGravity;			
		}		
	}
	// End:0x407
	if(__NFUN_122__(CheatToRestore, "DoubleTheGun"))
	{
		P2Player(Outer).bCheatDualWield = true;
		Weap = P2DualWieldWeapon(Outer.Pawn.Weapon);
		// End:0x407
		if(__NFUN_119__(Weap, none))
		{
			Weap.SetupDualWielding();
			// End:0x407
			if(__NFUN_129__(Weap.bDualWielding))
			{
				Weap.__NFUN_113__('ToggleDualWielding');
			}
		}
	}
	return;
}

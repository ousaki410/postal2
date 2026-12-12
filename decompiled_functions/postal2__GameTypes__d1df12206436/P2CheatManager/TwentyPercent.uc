Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2CheatManager.TwentyPercent'
exec function TwentyPercent()
{
	local @NULL ppinv;

	// End:0x44
	if(P2Player(Outer).bIsCool)
	{
		Outer.ClientMessage("You are already 20% cooler");
		return;
	}
	// End:0x61
	if(__NFUN_129__(RecordCheater("TwentyPercent", true)))
	{
		return;
	}
	__NFUN_182__(P2Player(Outer).MyPawn.JumpZ, 1.2000000);
	__NFUN_182__(P2Player(Outer).MyPawn.MaxFallSpeed, 1.2000000);
	__NFUN_182__(P2Player(Outer).MyPawn.GroundSpeedMult, 1.2000000);
	__NFUN_182__(P2Player(Outer).MyPawn.AccelRate, 1.2000000);
	__NFUN_182__(P2Player(Outer).MyPawn.LadderSpeed, 1.2000000);
	P2Player(Outer).ChangeAllWeaponSpeeds(1.2000000);
	__NFUN_161__(P2Player(Outer).MyPawn.Health, int(__NFUN_172__(__NFUN_171__(float(20), P2Player(Outer).MyPawn.HealthMax), float(100))));
	Inv = Outer.Pawn.Inventory;
	J0x18E:

	// End:0x22C [Loop If]
	if(__NFUN_119__(Inv, none))
	{
		// End:0x1EC
		if(__NFUN_130__(__NFUN_119__(Ammunition(Inv), none), __NFUN_114__(ClipboardAmmoInv(Inv), none)))
		{
			__NFUN_161__(Ammunition(Inv).AmmoAmount, 20);
			__NFUN_161__(Ammunition(Inv).MaxAmmo, 20);			
		}
		else
		{
			// End:0x215
			if(__NFUN_119__(P2PowerupInv(Inv), none))
			{
				__NFUN_184__(P2PowerupInv(Inv).Amount, float(20));
			}
		}
		Inv = Inv.Inventory;
		// [Loop Continue]
		goto J0x18E;
	}
	P2Player(Outer).bIsCool = true;
	Outer.ClientMessage("You are now 20% cooler");
	return;
}

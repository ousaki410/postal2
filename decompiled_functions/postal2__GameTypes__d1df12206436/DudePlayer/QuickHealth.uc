Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.DudePlayer.QuickHealth'
exec function QuickHealth()
{
	local @NULL Inv;

	// End:0x16
	if(__NFUN_119__(Level.Pauser, none))
	{
		return;
	}
	// End:0x145
	if(__NFUN_119__(Pawn, none))
	{
		Inv = Pawn.Inventory;
		J0x35:

		// End:0xAB [Loop If]
		if(__NFUN_119__(Inv, none))
		{
			// End:0x94
			if(__NFUN_119__(P2PowerupInv(Inv), none))
			{
				healval = P2PowerupInv(Inv).RateHealingPower();
				// End:0x94
				if(__NFUN_176__(maxheal, healval))
				{
					maxheal = healval;
					pickme = P2PowerupInv(Inv);
				}
			}
			Inv = Inv.Inventory;
			// [Loop Continue]
			goto J0x35;
		}
		// End:0x128
		if(__NFUN_119__(pickme, none))
		{
			// End:0x125
			if(__NFUN_132__(__NFUN_176__(float(Pawn.Health), P2Pawn(Pawn).HealthMax), __NFUN_119__(CrackInv(pickme), none)))
			{
				pickme.Activate();
				myHUD.LocalizedMessage(Class'FPSGame.PickupMessagePlus',,,,, pickme.HealingString);
			}			
		}
		else
		{
			myHUD.LocalizedMessage(Class'FPSGame.PickupMessagePlus',,,,, NoMoreHealthItems);
		}
	}
	return;
}

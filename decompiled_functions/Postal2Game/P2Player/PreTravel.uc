Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.PreTravel'
function PreTravel()
{
	local int i;

	CheckWindowState();
	i = 0;
	J0x0D:

	// End:0x69 [Loop If]
	if(__NFUN_150__(i, Player.LocalInteractions.Length))
	{
		screen = P2Screen(Player.LocalInteractions[i]);
		// End:0x5F
		if(__NFUN_119__(screen, none))
		{
			screen.PreTravel();
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x0D;
	}
	// End:0xF4
	if(__NFUN_119__(Pawn, none))
	{
		Inv = Pawn.Inventory;
		J0x88:

		// End:0xCE [Loop If]
		if(__NFUN_119__(Inv, none))
		{
			// End:0xB7
			if(__NFUN_119__(P2Weapon(Inv), none))
			{
				P2Weapon(Inv).PreTravel();
			}
			Inv = Inv.Inventory;
			// [Loop Continue]
			goto J0x88;
		}
		// End:0xF3
		foreach __NFUN_313__(Class'Postal2Game.P2WeaponPickup', pick)
		{
			pick.PreTravel(Pawn);			
		}		
	}
	return;
}

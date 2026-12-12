Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.ToggleInvHints'
exec function ToggleInvHints()
{
	local @NULL Inv;

	// End:0x17B
	if(__NFUN_119__(Pawn, none))
	{
		// End:0xC9
		if(P2GameInfo(Level.Game).bInventoryHints)
		{
			P2GameInfo(Level.Game).ClearInventoryHints();
			Inv = Pawn.Inventory;
			J0x5C:

			// End:0xC9 [Loop If]
			if(__NFUN_119__(Inv, none))
			{
				// End:0x8E
				if(__NFUN_119__(P2PowerupInv(Inv), none))
				{
					P2PowerupInv(Inv).RefreshHints();					
				}
				else
				{
					// End:0xB2
					if(__NFUN_119__(P2Weapon(Inv), none))
					{
						P2Weapon(Inv).RefreshHints();
					}
				}
				Inv = Inv.Inventory;
				// [Loop Continue]
				goto J0x5C;
			}
		}
		P2GameInfo(Level.Game).bInventoryHints = __NFUN_129__(P2GameInfo(Level.Game).bInventoryHints);
		// End:0x170
		if(P2GameInfo(Level.Game).bInventoryHints)
		{
			UpdateHudInvHints();
			// End:0x162
			if(__NFUN_119__(P2Weapon(Pawn.Weapon), none))
			{
				P2Weapon(Pawn.Weapon).UpdateHudHints();
			}
			ClientMessage(HintsOnText);			
		}
		else
		{
			ClientMessage(HintsOffText);
		}
	}
	return;
}

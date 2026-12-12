Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.SwitchToThisPowerup'
function SwitchToThisPowerup()
{
	local int GroupNum;

	// End:0x16
	if(__NFUN_119__(Level.Pauser, none))
	{
		return false;
	}
	// End:0x2C
	if(__NFUN_114__(Pawn.Inventory, none))
	{
		return false;
	}
	Inv = Pawn.Inventory;
	J0x40:

	// End:0xCE [Loop If]
	if(__NFUN_130__(__NFUN_119__(Inv, none), __NFUN_129__(__NFUN_130__(__NFUN_154__(int(Inv.InventoryGroup), GroupNum), __NFUN_154__(int(Inv.GroupOffset), OffsetNum)))))
	{
		Inv = Inv.Inventory;
		// End:0xCB
		if(__NFUN_154__(int(Level.NetMode), int(NM_Client)))
		{
			__NFUN_165__(Count);
			// End:0xCB
			if(__NFUN_151__(Count, 5000))
			{
				// [Explicit Break]
				goto J0xCE;
			}
		}
		// [Loop Continue]
		goto J0x40;
	}
	J0xCE:

	// End:0x1B5
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(Inv, none), __NFUN_154__(int(Inv.InventoryGroup), GroupNum)), __NFUN_154__(int(Inv.GroupOffset), OffsetNum)))
	{
		// End:0x156
		if(__NFUN_119__(Powerups(Inv), none))
		{
			// End:0x153
			if(Powerups(Inv).bActivatable)
			{
				Pawn.SelectedItem = Powerups(Inv);
				return true;
			}			
		}
		else
		{
			__NFUN_232__(__NFUN_112__(__NFUN_112__(__NFUN_112__(string(self), " ERROR: SwitchToThisPowerup, inv not a powerup "), string(Inv)), " Group offset probably bad"));
		}
	}
	return false;
	return;
}

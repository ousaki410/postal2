Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Weapon.Active.BeginState'
function BeginState()
{
	local @NULL Inv;

	Inv = Instigator.Inventory;
	J0x14:

	// End:0x8C [Loop If]
	if(__NFUN_119__(Inv, none))
	{
		// End:0x75
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2Weapon(Inv), none), __NFUN_119__(Inv, self)), __NFUN_154__(int(P2Weapon(Inv).InventoryGroup), int(InventoryGroup))))
		{
			P2Weapon(Inv).bLastSelected = false;
		}
		Inv = Inv.Inventory;
		// [Loop Continue]
		goto J0x14;
	}
	bLastSelected = true;
	super.BeginState();
	UpdateHudHints();
	return;
}

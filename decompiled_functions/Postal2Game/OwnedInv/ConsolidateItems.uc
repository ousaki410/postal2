Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.OwnedInv.ConsolidateItems'
function ConsolidateItems()
{
	local @NULL Other;

	Inv = Other.Inventory;
	// End:0x21
	if(__NFUN_114__(Inv, none))
	{
		return;
	}
	J0x21:

	// End:0x158 [Loop If]
	if(__NFUN_119__(Inv, none))
	{
		// End:0x141
		if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(Inv, LikeMe), __NFUN_114__(Inv.Class, LikeMe.Class)), __NFUN_119__(OwnedInv(Inv), none)), __NFUN_242__(OwnedInv(Inv).bPaidFor, LikeMe.bPaidFor)), __NFUN_114__(OwnedInv(Inv).LegalOwner, LikeMe.LegalOwner)))
		{
			LikeMe.AddAmount(int(OwnedInv(Inv).Amount));
			OwnedInv(Inv).Amount = 0.0000000;
			dinv = Inv;
			Inv = Inv.Inventory;
			Other.DeleteInventory(dinv);
			dinv.__NFUN_279__();			
		}
		else
		{
			Inv = Inv.Inventory;
		}
		// [Loop Continue]
		goto J0x21;
	}
	return;
}

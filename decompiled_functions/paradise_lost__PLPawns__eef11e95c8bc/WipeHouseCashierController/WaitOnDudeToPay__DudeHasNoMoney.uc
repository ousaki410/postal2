Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.WipeHouseCashierController.WaitOnDudeToPay.DudeHasNoMoney'
function DudeHasNoMoney()
{
	local @NULL CheckP;

	Inv = CheckP.Inventory;
	J0x14:

	// End:0x69 [Loop If]
	if(__NFUN_119__(Inv, none))
	{
		// End:0x52
		if(__NFUN_130__(__NFUN_119__(MoneyInv(Inv), none), __NFUN_179__(P2PowerupInv(Inv).Amount, float(CheckMoney))))
		{
			return false;
		}
		Inv = Inv.Inventory;
		// [Loop Continue]
		goto J0x14;
	}
	return true;
	return;
}

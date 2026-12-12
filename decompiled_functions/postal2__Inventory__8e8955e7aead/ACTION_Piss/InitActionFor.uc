Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.ACTION_Piss.InitActionFor'
function InitActionFor()
{
	local @NULL C;

	Urethra = NPCUrethraWeapon(P2Pawn(C.Pawn).CreateInventoryByClass(Class'Inventory.NPCUrethraWeapon'));
	Urethra.LeakTime = PissTime;
	Urethra.bGonorrheaPiss = bGonorrhea;
	Urethra.Fire(1.0000000);
	// End:0x98
	if(bWaitUntilFinished)
	{
		C.CurrentAction = self;
		C.__NFUN_280__(PissTime, false);
		return true;
	}
	return false;
	return;
}

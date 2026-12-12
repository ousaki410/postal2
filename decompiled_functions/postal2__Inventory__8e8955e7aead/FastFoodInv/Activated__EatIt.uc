Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.FastFoodInv.Activated.EatIt'
function EatIt()
{
	local bool ReturnValue;

	checkpawn = P2Pawn(Owner);
	// End:0x51
	if(checkpawn.AddHealthPct(__NFUN_172__(HealingPct, float(__NFUN_146__(1, Tainted))), Tainted,,,, true))
	{
		TurnOffHints();
		EatingFood();
		ReduceAmount(1);
		return true;
	}
	return false;
	return;
}

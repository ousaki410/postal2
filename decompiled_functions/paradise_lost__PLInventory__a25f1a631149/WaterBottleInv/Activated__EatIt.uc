Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1490 Names Offset:64 Exports Count:1032 Exports Offset:284865 Imports Count:777 Imports Offset:278043
GUID:2147C3F44E521B283136AFA8AFB13A42
Generations Count:1
Performing command: 'obj decompile PLInventory.WaterBottleInv.Activated.EatIt'
function EatIt()
{
	local bool ReturnValue;

	checkpawn = P2Pawn(Owner);
	bAte = checkpawn.AddHealthPct(__NFUN_172__(HealingPct, float(__NFUN_146__(1, Tainted))), Tainted,,,, true);
	bDrank = DrankWater();
	// End:0x9C
	if(__NFUN_132__(bAte, bDrank))
	{
		TurnOffHints();
		DrankWater();
		checkpawn.Say(checkpawn.myDialog.lGotHealthFood);
		ReduceAmount(1);
		return true;
	}
	return false;
	return;
}

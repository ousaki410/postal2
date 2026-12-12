Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:814 Names Offset:64 Exports Count:1045 Exports Offset:270646 Imports Count:364 Imports Offset:267415
GUID:9ADC74D641D6AA267F19B489F5134FD9
Generations Count:1
Performing command: 'obj decompile AWInventory.GaryHeadInv.Activated.PowerDudeUp'
function PowerDudeUp()
{
	local bool ReturnValue;

	checkpawn = P2Pawn(Owner);
	TurnOffHints();
	// End:0x64
	if(__NFUN_130__(__NFUN_119__(P2Player(Pawn(Owner).Controller), none), P2Player(Pawn(Owner).Controller).DoGaryPowers()))
	{
		ReduceAmount(1);
		return true;
	}
	return false;
	return;
}

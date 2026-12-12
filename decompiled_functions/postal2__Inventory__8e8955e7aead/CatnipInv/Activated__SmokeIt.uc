Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.CatnipInv.Activated.SmokeIt'
function SmokeIt()
{
	local bool ReturnValue;

	checkpawn = P2Pawn(Owner);
	TurnOffHints();
	// End:0xC4
	if(__NFUN_119__(P2Player(Pawn(Owner).Controller), none))
	{
		P2Player(Pawn(Owner).Controller).SmokeCatnip();
		// End:0xC4
		if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
		{
			PlayerController(Pawn(Owner).Controller).GetEntryLevel().GetAchievementManager().UpdateStatInt(PlayerController(Pawn(Owner).Controller), 'CatnipSmoked', 1, true);
		}
	}
	ReduceAmount(1);
	return true;
	return;
}

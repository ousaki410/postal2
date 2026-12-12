Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.RadarInv.Activate'
simulated function Activate()
{
	TurnOffHints();
	// End:0x1C
	if(__NFUN_180__(Amount, float(0)))
	{
		UsedUp();		
	}
	else
	{
		// End:0x74
		if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
		{
			PlayerController(Instigator.Controller).GetEntryLevel().EvaluateAchievement(PlayerController(Instigator.Controller), 'fishy');
		}
		__NFUN_113__('Poweringup');
		ClientGotoState('Poweringup');
	}
	return;
}

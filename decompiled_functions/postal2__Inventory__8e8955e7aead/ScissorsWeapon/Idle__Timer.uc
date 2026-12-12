Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.ScissorsWeapon.Idle.Timer'
event Timer()
{
	local @NULL NewLocation;

	NewLocation = Owner.Location;
	Dist = __NFUN_225__(__NFUN_216__(NewLocation, LastLocation));
	MilesTraveled = __NFUN_172__(Dist, float(10874));
	LastLocation = NewLocation;
	// End:0xB9
	if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
	{
		PlayerController(Pawn(Owner).Controller).GetEntryLevel().GetAchievementManager().UpdateStatFloat(PlayerController(Pawn(Owner).Controller), 'RunningWithScissors', MilesTraveled, true);
	}
	return;
}

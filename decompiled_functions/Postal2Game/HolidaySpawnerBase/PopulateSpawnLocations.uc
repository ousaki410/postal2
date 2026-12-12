Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.HolidaySpawnerBase.PopulateSpawnLocations'
function PopulateSpawnLocations()
{
	local @NULL N;

	N = Level.NavigationPointList;
	J0x14:

	// End:0x64 [Loop If]
	if(__NFUN_119__(N, none))
	{
		// End:0x4D
		if(__NFUN_119__(PathNode(N), none))
		{
			SpawnLocations.Insert(0, 1);
			SpawnLocations[0] = N.Location;
		}
		N = N.nextNavigationPoint;
		// [Loop Continue]
		goto J0x14;
	}
	return;
}

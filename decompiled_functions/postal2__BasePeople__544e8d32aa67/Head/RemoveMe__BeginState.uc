Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.Head.RemoveMe.BeginState'
simulated function BeginState()
{
	super.BeginState();
	// End:0x26
	if(__NFUN_114__(myMarker, none))
	{
		myMarker = __NFUN_278__(Class'Postal2Game.DeadHeadMarker', self,, Location);
	}
	return;
}

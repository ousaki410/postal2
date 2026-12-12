Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:592 Names Offset:64 Exports Count:592 Exports Offset:132804 Imports Count:150 Imports Offset:131488
GUID:48F43ABE4F01A97DE494FB914F5C7E7C
Generations Count:1
Performing command: 'obj decompile BaseFX.Explosion.PostNetBeginPlay'
simulated function PostNetBeginPlay()
{
	super(Actor).PostNetBeginPlay();
	// End:0x25
	if(__NFUN_119__(Instigator, none))
	{
		Dropper = Instigator.Controller;
	}
	// End:0x8B
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(Dropper, none), __NFUN_119__(Dropper.PlayerReplicationInfo, none)), __NFUN_119__(Dropper.PlayerReplicationInfo.Team, none)))
	{
		TeamIndex = Dropper.PlayerReplicationInfo.Team.TeamIndex;
	}
	return;
}

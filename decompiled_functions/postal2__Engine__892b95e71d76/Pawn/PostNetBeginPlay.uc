Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Pawn.PostNetBeginPlay'
simulated event PostNetBeginPlay()
{
	// End:0x12
	if(__NFUN_154__(int(Role), int(ROLE_Authority)))
	{
		return;
	}
	// End:0x35
	if(__NFUN_119__(Controller, none))
	{
		Controller.Pawn = self;
		bUpdateEyeheight = true;
	}
	// End:0x67
	if(__NFUN_130__(__NFUN_119__(PlayerReplicationInfo, none), __NFUN_114__(PlayerReplicationInfo.Owner, none)))
	{
		PlayerReplicationInfo.__NFUN_272__(Controller);
	}
	PlayWaiting();
	return;
}

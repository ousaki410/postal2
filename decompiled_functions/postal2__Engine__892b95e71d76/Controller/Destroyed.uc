Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Controller.Destroyed'
simulated event Destroyed()
{
	// End:0x18
	if(__NFUN_150__(int(Role), int(ROLE_Authority)))
	{
		super.Destroyed();
		return;
	}
	__NFUN_530__();
	// End:0x53
	if(__NFUN_130__(bIsPlayer, __NFUN_119__(Level.Game, none)))
	{
		Level.Game.Logout(self);
	}
	// End:0xAD
	if(__NFUN_119__(PlayerReplicationInfo, none))
	{
		// End:0xA1
		if(__NFUN_130__(__NFUN_129__(PlayerReplicationInfo.bOnlySpectator), __NFUN_119__(PlayerReplicationInfo.Team, none)))
		{
			PlayerReplicationInfo.Team.RemoveFromTeam(self);
		}
		PlayerReplicationInfo.__NFUN_279__();
	}
	super.Destroyed();
	return;
}

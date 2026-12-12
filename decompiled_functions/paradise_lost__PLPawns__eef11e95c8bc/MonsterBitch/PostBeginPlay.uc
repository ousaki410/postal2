Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.MonsterBitch.PostBeginPlay'
event PostBeginPlay()
{
	super.PostBeginPlay();
	// End:0x44
	if(__NFUN_129__(bForMovieOnly))
	{
		SetupCollision();
		// End:0x44
		if(__NFUN_119__(earlyclass, none))
		{
			earlycheck = __NFUN_278__(earlyclass, self,, Location);
			earlycheck.__NFUN_298__(self);
		}
	}
	StartRotation = Rotation;
	return;
}

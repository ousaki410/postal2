Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:697 Names Offset:64 Exports Count:755 Exports Offset:394514 Imports Count:265 Imports Offset:392177
GUID:C65388894FAC921394DBAC86B686DE18
Generations Count:1
Performing command: 'obj decompile MoreGame.Strippers.PlayCheer'
simulated function PlayCheer()
{
	__NFUN_259__(GetAnimCheer(), 1.0000000, 0.4000000);
	// End:0x4D
	if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
	{
		__NFUN_264__(CheerSound,, 1.0000000,,, __NFUN_174__(0.8000000, __NFUN_171__(__NFUN_195__(), 0.4000000)), true);
	}
	return;
}

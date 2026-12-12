Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:697 Names Offset:64 Exports Count:755 Exports Offset:394514 Imports Count:265 Imports Offset:392177
GUID:C65388894FAC921394DBAC86B686DE18
Generations Count:1
Performing command: 'obj decompile MoreGame.Strippers.Initialize'
simulated function Initialize()
{
	LinkSkelAnim(MyAnims);
	// End:0x23
	if(__NFUN_154__(int(MyAction), int(1)))
	{
		__NFUN_259__('home');
	}
	// End:0x48
	if(__NFUN_154__(int(MyAction), int(2)))
	{
		__NFUN_260__('dropped');
		SimAnim.bAnimLoop = true;
	}
	// End:0x5E
	if(__NFUN_154__(int(MyAction), int(3)))
	{
		PlayCheer();
	}
	bInitialized = true;
	return;
}

Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:697 Names Offset:64 Exports Count:755 Exports Offset:394514 Imports Count:265 Imports Offset:392177
GUID:C65388894FAC921394DBAC86B686DE18
Generations Count:1
Performing command: 'obj decompile MoreGame.Strippers.AnimEnd'
simulated event AnimEnd()
{
	local int Channel;

	// End:0x2F
	if(__NFUN_154__(int(MyAction), int(1)))
	{
		// End:0x27
		if(__NFUN_176__(__NFUN_195__(), 0.8000000))
		{
			__NFUN_259__('home');			
		}
		else
		{
			__NFUN_259__('Home2');
		}
	}
	// End:0x45
	if(__NFUN_154__(int(MyAction), int(3)))
	{
		PlayCheer();
	}
	return;
}

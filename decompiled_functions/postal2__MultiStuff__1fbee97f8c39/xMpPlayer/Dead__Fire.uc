Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:570 Names Offset:64 Exports Count:242 Exports Offset:81079 Imports Count:412 Imports Offset:77399
GUID:082F2B314BF23459F6B366A67DFE0B03
Generations Count:1
Performing command: 'obj decompile MultiStuff.xMpPlayer.Dead.Fire'
exec function Fire()
{
	local float f;

	// End:0x33
	if(bFrozen)
	{
		// End:0x31
		if(__NFUN_132__(__NFUN_178__(TimerRate, 0.0000000), __NFUN_177__(TimerRate, 1.0000000)))
		{
			bFrozen = false;
		}
		return;
	}
	// End:0x4E
	if(PlayerReplicationInfo.bOutOfLives)
	{
		ServerSpectate();		
	}
	else
	{
		super.Fire(f);
	}
	return;
}

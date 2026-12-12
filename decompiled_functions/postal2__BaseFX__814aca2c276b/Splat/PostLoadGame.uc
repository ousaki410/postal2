Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:592 Names Offset:64 Exports Count:592 Exports Offset:132804 Imports Count:150 Imports Offset:131488
GUID:48F43ABE4F01A97DE494FB914F5C7E7C
Generations Count:1
Performing command: 'obj decompile BaseFX.Splat.PostLoadGame'
event PostLoadGame()
{
	local float restarttime;

	restarttime = __NFUN_175__(__NFUN_174__(UseLife, StartTime), Level.TimeSeconds);
	// End:0x53
	if(__NFUN_177__(restarttime, 5.0000000))
	{
		AttachProjector();
		AbandonProjector(restarttime);
		bReprojectAfterLoad = true;
		__NFUN_280__(restarttime, false);
	}
	return;
}

Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.PLGimpController.DanceWhenPissedOn.BeginState'
event BeginState()
{
	super.BeginState();
	// End:0x52
	if(__NFUN_154__(MusicHandle, 0))
	{
		MusicHandle = FPSGameInfo(Level.Game).PlayMusicAttenuateExt(MyPawn, DiscoMusic, 0.0000000, 0.7500000, 100.0000000, 1.0000000);
	}
	return;
}

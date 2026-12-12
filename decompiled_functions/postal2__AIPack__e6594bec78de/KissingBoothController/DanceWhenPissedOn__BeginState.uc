Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.KissingBoothController.DanceWhenPissedOn.BeginState'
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

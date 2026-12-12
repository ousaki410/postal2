Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.PoliceController.RadioHQ'
function RadioHQ()
{
	local float ReturnValue;

	checkg = P2GameInfoSingle(Level.Game);
	// End:0x88
	if(__NFUN_130__(checkg.TheGameState.PlayCopRadio(), MyPawn.bHasRadio))
	{
		i = __NFUN_167__(RadioSounds.Length);
		MyPawn.__NFUN_264__(RadioSounds[i]);
		return MyPawn.GetSoundDuration(RadioSounds[i]);
	}
	return 0.0000000;
	return;
}

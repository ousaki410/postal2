Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.AWDudePlayer.StartHeadInjury'
function StartHeadInjury()
{
	// End:0x53
	if(__NFUN_154__(AWDude(Pawn).HasHeadInjury, 0))
	{
		AWDude(Pawn).HasHeadInjury = 1;
		Pawn.__NFUN_264__(StartHeadSound, 1, 1.0000000,, TransientSoundRadius);
		__NFUN_113__('PlayerStartingHeadInjury');
	}
	return;
}

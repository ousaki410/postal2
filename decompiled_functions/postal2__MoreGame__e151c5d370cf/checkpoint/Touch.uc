Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:697 Names Offset:64 Exports Count:755 Exports Offset:394514 Imports Count:265 Imports Offset:392177
GUID:C65388894FAC921394DBAC86B686DE18
Generations Count:1
Performing command: 'obj decompile MoreGame.checkpoint.Touch'
event Touch()
{
	local @NULL Other;

	// End:0xCD
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(Pawn(Other), none), __NFUN_119__(P2Player(Pawn(Other).Controller), none)), __NFUN_119__(P2GameInfoSingle(Level.Game), none)), P2Player(Pawn(Other).Controller).IsSaveAllowed()))
	{
		P2GameInfoSingle(Level.Game).bDoAutoSave = true;
		P2GameInfoSingle(Level.Game).ReadyForSave(P2Player(Pawn(Other).Controller));
		__NFUN_118__('Touch');
	}
	return;
}

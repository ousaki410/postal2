Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2CheatManager.HeadShots'
exec function HeadShots()
{
	// End:0x19
	if(__NFUN_129__(RecordCheater("HeadShots", true)))
	{
		return;
	}
	// End:0x16C
	if(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Outer.Level.Game), none), __NFUN_119__(P2GameInfoSingle(Outer.Level.Game).TheGameState, none)))
	{
		// End:0x105
		if(__NFUN_129__(P2GameInfoSingle(Outer.Level.Game).TheGameState.bGetsHeadShots))
		{
			P2GameInfoSingle(Outer.Level.Game).TheGameState.bGetsHeadShots = true;
			Outer.ClientMessage("Increased head shot damage: enabled.");			
		}
		else
		{
			P2GameInfoSingle(Outer.Level.Game).TheGameState.bGetsHeadShots = false;
			Outer.ClientMessage("Increased head shot damage: disabled.");
		}
	}
	return;
}

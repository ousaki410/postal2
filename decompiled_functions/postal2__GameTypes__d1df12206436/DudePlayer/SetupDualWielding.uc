Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.DudePlayer.SetupDualWielding'
function SetupDualWielding()
{
	local float StartTime;

	super(P2Player).SetupDualWielding(StartTime);
	// End:0x6B
	if(__NFUN_177__(StartTime, float(0)))
	{
		// End:0x68
		if(P2GameInfoSingle(Level.Game).xManager.bDualEffect)
		{
			Pawn.__NFUN_264__(BeginDualWield, 6);
			Pawn.AmbientSound = DualWieldAmbient;
		}		
	}
	else
	{
		// End:0xBC
		if(__NFUN_130__(__NFUN_119__(Pawn.AmbientSound, none), __NFUN_114__(Pawn.AmbientSound, DualWieldAmbient)))
		{
			Pawn.__NFUN_264__(EndDualWield, 6);
			Pawn.AmbientSound = none;
		}
	}
	return;
}

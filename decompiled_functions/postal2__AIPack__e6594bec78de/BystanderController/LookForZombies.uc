Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.BystanderController.LookForZombies'
function LookForZombies()
{
	local byte StateChange;

	// End:0x11E
	if(__NFUN_119__(LookZombieClass, none))
	{
		CheckDist = MyPawn.ReportLooksRadius;
		keepdist = CheckDist;
		// End:0x11D
		foreach MyPawn.__NFUN_321__(LookZombieClass, CheckP, MyPawn.ReportLooksRadius, MyPawn.Location)
		{
			// End:0x11C
			if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(CheckP, MyPawn), __NFUN_129__(CheckP.bDeleteMe)), __NFUN_119__(FPSPawn(CheckP), none)), __NFUN_151__(FPSPawn(CheckP).Health, 0)))
			{
				// End:0xCC
				if(__NFUN_114__(keepp, none))
				{
					keepp = FPSPawn(CheckP);
				}
				CheckDist = __NFUN_225__(__NFUN_216__(CheckP.Location, MyPawn.Location));
				// End:0x11C
				if(__NFUN_176__(CheckDist, keepdist))
				{
					keepp = FPSPawn(CheckP);
					keepdist = CheckDist;
				}
			}			
		}		
	}
	// End:0x13E
	if(__NFUN_119__(keepp, none))
	{
		CheckObservePawnLooks(keepp);
		StateChange = 1;
		return;
	}
	return;
}

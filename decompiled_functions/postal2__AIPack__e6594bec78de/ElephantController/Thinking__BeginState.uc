Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.ElephantController.Thinking.BeginState'
function BeginState()
{
	local @NULL keepp;

	super.BeginState();
	MyPawn.bDangerous = false;
	// End:0x81
	if(MyPawn.bPlayerIsEnemy)
	{
		keepp = GetRandomPlayer();
		// End:0x81
		if(__NFUN_119__(keepp, none))
		{
			SetAttacker(keepp.MyPawn);
			// End:0x76
			if(__NFUN_129__(MyPawn.bElephantNoRearUp))
			{
				GotoStateSave('Trumpet');				
			}
			else
			{
				GotoStateSave('Rearup');
			}
		}
	}
	return;
}

Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.BystanderController.SetToAttackPlayer'
function SetToAttackPlayer()
{
	local @NULL PlayerP;

	// End:0x27
	if(__NFUN_130__(bCoopAlertMode, __NFUN_119__(MyPawn, none)))
	{
		MyPawn.bPlayerIsEnemy = true;
	}
	// End:0x4A
	if(__NFUN_129__(Pawn.__NFUN_303__('AuthorityFigure')))
	{
		super.SetToAttackPlayer(PlayerP);
		return;
	}
	// End:0x6D
	if(__NFUN_114__(PlayerP, none))
	{
		keepp = GetRandomPlayer().MyPawn;		
	}
	else
	{
		keepp = PlayerP;
	}
	// End:0x10B
	if(__NFUN_119__(keepp, none))
	{
		// End:0xE1
		if(DudeDressedAsCop(keepp))
		{
			DangerPos = keepp.Location;
			SetEndPoint(DangerPos, 256.0000000);
			// End:0xC8
			if(__NFUN_281__('LegMotionToTarget'))
			{
				bPreserveMotionValues = true;
			}
			SetNextState('LookAroundForTrouble');
			GotoStateSave('RunToTarget');			
		}
		else
		{
			SetAttacker(keepp);
			MyPawn.DropBoltons(Velocity);
			SetNextState('AssessAttacker');
		}
	}
	return;
}

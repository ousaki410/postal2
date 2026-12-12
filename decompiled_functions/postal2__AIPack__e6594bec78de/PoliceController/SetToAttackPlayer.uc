Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.PoliceController.SetToAttackPlayer'
function SetToAttackPlayer()
{
	local @NULL PlayerP;

	// End:0x23
	if(__NFUN_114__(PlayerP, none))
	{
		keepp = GetRandomPlayer().MyPawn;		
	}
	else
	{
		keepp = PlayerP;
	}
	// End:0xD5
	if(__NFUN_119__(keepp, none))
	{
		MyPawn.DropBoltons(Velocity);
		// End:0xAB
		if(DudeDressedAsCop(keepp))
		{
			DangerPos = keepp.Location;
			SetEndPoint(DangerPos, 256.0000000);
			// End:0x92
			if(__NFUN_281__('LegMotionToTarget'))
			{
				bPreserveMotionValues = true;
			}
			SetNextState('LookAroundForTrouble');
			GotoStateSave('RunToTarget');			
		}
		else
		{
			// End:0xD5
			if(__NFUN_129__(MyPawn.bNoTriggerAttackPlayer))
			{
				SetAttacker(keepp);
				GotoStateSave('AssessAttacker');
			}
		}
	}
	return;
}

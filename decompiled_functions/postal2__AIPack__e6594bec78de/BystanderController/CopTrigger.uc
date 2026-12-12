Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.BystanderController.CopTrigger'
function CopTrigger()
{
	local @NULL Other;

	// End:0xF2
	if(__NFUN_130__(__NFUN_129__(MyPawn.bIgnoresHearing), __NFUN_129__(MyPawn.bIgnoresSenses)))
	{
		// End:0xEF
		if(__NFUN_114__(Attacker, none))
		{
			keepp = GetRandomPlayer();
			// End:0xEF
			if(__NFUN_119__(keepp, none))
			{
				// End:0xBC
				if(DudeDressedAsCop(keepp.MyPawn))
				{
					DangerPos = keepp.MyPawn.Location;
					SetEndPoint(DangerPos, 256.0000000);
					// End:0xA3
					if(__NFUN_281__('LegMotionToTarget'))
					{
						bPreserveMotionValues = true;
					}
					SetNextState('LookAroundForTrouble');
					GotoStateSave('RunToTarget');					
				}
				else
				{
					// End:0xEF
					if(__NFUN_129__(MyPawn.bNoTriggerAttackPlayer))
					{
						SetAttacker(keepp.MyPawn);
						GotoStateSave('AssessAttacker');
					}
				}
			}
		}		
	}
	else
	{
		MyPawn.bIgnoresHearing = false;
		MyPawn.bIgnoresSenses = false;
	}
	return;
}

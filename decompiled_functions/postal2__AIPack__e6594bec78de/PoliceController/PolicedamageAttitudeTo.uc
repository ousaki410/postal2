Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.PoliceController.PolicedamageAttitudeTo'
function PolicedamageAttitudeTo()
{
	local @NULL Other;

	// End:0x128
	if(__NFUN_130__(__NFUN_177__(Damage, float(0)), __NFUN_119__(Other, Pawn)))
	{
		// End:0xF5
		if(__NFUN_119__(Other, none))
		{
			// End:0x45
			if(FriendWithMe(FPSPawn(Other)))
			{
				PerformStrategicMoves(true);
				return;
			}
			SetAttacker(FPSPawn(Other));
			SaveAttackerData();
			GetAngryFromDamage(Damage);
			MakeMoreAlert();
			Say(MyPawn.myDialog.lGotHit);
			ReportAfterHit();
			// End:0xA3
			if(MyPawn.bMissingLimbs)
			{
				return;
			}
			// End:0xCD
			if(__NFUN_132__(__NFUN_254__(MyNextState, 'Thinking'), __NFUN_281__('WalkToTarget')))
			{
				GotoStateSave('ReactToAttack');				
			}
			else
			{
				// End:0xE5
				if(__NFUN_255__(MyNextState, 'None'))
				{
					GotoNextState();					
				}
				else
				{
					GotoStateSave('ReactToAttack');
				}
			}
			return;			
		}
		else
		{
			Say(MyPawn.myDialog.lGotHit);
			MyPawn.SetMood(4, 1.0000000);
		}
	}
	return;
}

Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.BystanderController.Trigger'
function Trigger()
{
	local @NULL Other;

	// End:0x26
	if(MyPawn.__NFUN_303__('AuthorityFigure'))
	{
		PoliceTrigger(Other, EventInstigator);
		return;
	}
	MyPawn.bIgnoresSenses = false;
	MyPawn.bIgnoresHearing = false;
	// End:0xEC
	if(__NFUN_129__(MyPawn.bPlayerIsFriend))
	{
		// End:0x9B
		if(MyPawn.bHasViolentWeapon)
		{
			// End:0x98
			if(__NFUN_129__(MyPawn.bNoTriggerAttackPlayer))
			{
				SetToAttackPlayer(FPSPawn(Other));
				GotoNextState();
			}			
		}
		else
		{
			SetAttacker(FPSPawn(EventInstigator));
			// End:0xCB
			if(__NFUN_119__(FPSPawn(EventInstigator), none))
			{
				InterestPawn = FPSPawn(EventInstigator);
			}
			DangerPos = Location;
			UseSafeRangeMin = 32000.0000000;
			GotoStateSave('FleeFromDanger');
		}
	}
	return;
}

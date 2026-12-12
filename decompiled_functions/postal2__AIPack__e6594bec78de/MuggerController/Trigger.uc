Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.MuggerController.Trigger'
function Trigger()
{
	local @NULL Other;

	MyPawn.bIgnoresSenses = false;
	MyPawn.bIgnoresHearing = false;
	// End:0x9E
	if(__NFUN_129__(MyPawn.bPlayerIsFriend))
	{
		// End:0x9E
		if(MyPawn.bHasViolentWeapon)
		{
			SetToMugPlayer(FPSPawn(Other));
			GotoNextState();
			// End:0x96
			if(__NFUN_119__(InterestPawn, none))
			{
				// End:0x8B
				if(__NFUN_129__(InterestPawn.bPlayer))
				{
					SetNextState('DoNonPlayerMugging');					
				}
				else
				{
					SetNextState('DoPlayerMugging');
				}
			}
			StateChange = 1;
		}
	}
	// End:0xBB
	if(__NFUN_154__(int(StateChange), 0))
	{
		super.Trigger(Other, EventInstigator);
	}
	return;
}

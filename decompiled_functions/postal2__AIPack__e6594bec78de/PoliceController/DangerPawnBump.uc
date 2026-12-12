Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.PoliceController.DangerPawnBump'
function DangerPawnBump()
{
	local @NULL Other;

	ppawn = P2Pawn(Other);
	// End:0x11D
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(ppawn, none), ppawn.bPlayer), __NFUN_129__(DudeDressedAsCop(FPSPawn(Other)))))
	{
		// End:0xE1
		if(__NFUN_130__(MyPawn.bHasRadio, __NFUN_177__(P2GameInfoSingle(Level.Game).TheGameState.CopsWantPlayer(), float(0))))
		{
			SetAttacker(ppawn);
			SaveAttackerData();
			DangerPos = Other.Location;
			// End:0xC0
			if(__NFUN_281__('LegMotionToTarget'))
			{
				bPreserveMotionValues = true;
			}
			SetNextState('AssessAttacker');
			GotoStateSave('ConfusedByDanger');
			StateChange = 1;			
		}
		else
		{
			// End:0x11D
			if(P2GameInfoSingle(Level.Game).TheGameState.bArrestPlayerInJail)
			{
				CheckDisturbanceInJail(Other);
				StateChange = 1;
			}
		}
	}
	// End:0x13A
	if(__NFUN_155__(int(StateChange), 1))
	{
		super.DangerPawnBump(Other, StateChange);
	}
	return;
}

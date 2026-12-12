Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.BystanderController.HandlePantsDown'
function HandlePantsDown()
{
	local @NULL LookAtMe;

	// End:0x5D
	if(__NFUN_130__(__NFUN_119__(LookAtMe, Attacker), __NFUN_178__(__NFUN_195__(), MyPawn.Curiosity)))
	{
		GenSafeRangeMin();
		InterestPawn = LookAtMe;
		// End:0x4A
		if(__NFUN_281__('LegMotionToTarget'))
		{
			bPreserveMotionValues = true;
		}
		GotoStateSave('CommentOnPantsDown');
		StateChange = 1;
	}
	return;
}

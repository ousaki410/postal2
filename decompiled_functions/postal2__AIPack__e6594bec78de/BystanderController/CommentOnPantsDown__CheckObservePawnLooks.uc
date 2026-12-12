Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.BystanderController.CommentOnPantsDown.CheckObservePawnLooks'
function CheckObservePawnLooks()
{
	local @NULL LookAtMe;

	__NFUN_299__(MyPawn.Rotation);
	// End:0x43
	if(__NFUN_114__(LookAtMe, InterestPawn))
	{
		// End:0x40
		if(__NFUN_129__(MyPawn.IsTalking()))
		{
			__NFUN_113__('CommentOnPantsDown', 'CheckHim');
		}		
	}
	else
	{
		// End:0x8D
		if(__NFUN_130__(__NFUN_130__(LookAtMe.__NFUN_303__('Bystander'), CanSeePawn(MyPawn, LookAtMe)), __NFUN_129__(MyPawn.bIgnoresSenses)))
		{
			ActOnPawnLooks(LookAtMe);
		}
	}
	return;
}

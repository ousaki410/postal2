Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWMilitaryController.CommentOnPantsDown.CheckObservePawnLooks'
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

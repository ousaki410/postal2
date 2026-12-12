Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.NurseController.WaitOnDudeToPay.ActOnPawnLooks'
function ActOnPawnLooks()
{
	local @NULL LookAtMe;

	// End:0x51
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2Pawn(LookAtMe), none), P2Pawn(LookAtMe).HasPantsDown()), __NFUN_114__(LookAtMe.MyBodyFire, none)))
	{
		__NFUN_113__('TakePaymentFromDude');
		StateChange = 1;		
	}
	else
	{
		super(BystanderController).ActOnPawnLooks(LookAtMe, StateChange);
	}
	return;
}

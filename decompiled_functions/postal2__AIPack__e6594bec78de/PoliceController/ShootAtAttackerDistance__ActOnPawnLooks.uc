Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.PoliceController.ShootAtAttackerDistance.ActOnPawnLooks'
function ActOnPawnLooks()
{
	local @NULL LookAtMe;

	HandleSurrender(LookAtMe, WasOurGuy);
	StateChange = WasOurGuy;
	// End:0x4A
	if(__NFUN_130__(__NFUN_154__(int(WasOurGuy), 0), __NFUN_129__(FriendWithMe(LookAtMe))))
	{
		super(ShootAtAttacker).ActOnPawnLooks(LookAtMe, StateChange);
	}
	return;
}

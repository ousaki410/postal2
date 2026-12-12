Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.PoliceCashierController.ShootAtAttacker.ActOnPawnLooks'
function ActOnPawnLooks()
{
	local @NULL LookAtMe;

	HandleSurrender(LookAtMe, WasOurGuy);
	StateChange = WasOurGuy;
	// End:0x4A
	if(__NFUN_130__(__NFUN_154__(int(WasOurGuy), 0), __NFUN_129__(FriendWithMe(LookAtMe))))
	{
		super.ActOnPawnLooks(LookAtMe, StateChange);
	}
	return;
}

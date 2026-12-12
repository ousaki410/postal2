Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.RunToTargetIgnoreAll.Bump'
event Bump()
{
	local @NULL Other;

	// End:0x53
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(Attacker, none), __NFUN_151__(Attacker.Health, 0)), __NFUN_114__(Attacker, Other)), __NFUN_254__(MyNextState, 'ShootAtAttacker')))
	{
		GotoStateSave('ShootAtAttacker', 'WaitTillFacing');
	}
	return;
}

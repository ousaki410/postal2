Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Pawn.WeaponBob'
function WeaponBob()
{
	local float BobDamping;

	WBob = __NFUN_213__(BobDamping, WalkBob);
	WBob.Z = __NFUN_171__(__NFUN_174__(0.4500000, __NFUN_171__(0.5500000, BobDamping)), WalkBob.Z);
	// End:0x6D
	if(__NFUN_119__(PlayerController(Controller), none))
	{
		__NFUN_223__(WBob, __NFUN_213__(0.9000000, PlayerController(Controller).ShakeOffset));
	}
	return WBob;
	return;
}

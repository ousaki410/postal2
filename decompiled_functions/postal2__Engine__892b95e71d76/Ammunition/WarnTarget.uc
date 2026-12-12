Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Ammunition.WarnTarget'
function WarnTarget()
{
	local @NULL Target;

	// End:0x0B
	if(bInstantHit)
	{
		return;
	}
	// End:0x79
	if(__NFUN_130__(__NFUN_130__(__NFUN_176__(__NFUN_195__(), WarnTargetPct), __NFUN_119__(Pawn(Target), none)), __NFUN_119__(Pawn(Target).Controller, none)))
	{
		Pawn(Target).Controller.ReceiveWarning(P, ProjectileClass.default.speed, FireDir);
	}
	return;
}

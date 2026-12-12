Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Fragment.CalcVelocity'
simulated function CalcVelocity()
{
	local @NULL Momentum;

	ExplosionSize = __NFUN_171__(0.0110000, __NFUN_225__(Momentum));
	Velocity = __NFUN_215__(__NFUN_213__(0.0033000, Momentum), __NFUN_212__(__NFUN_213__(0.7000000, __NFUN_252__()), __NFUN_174__(__NFUN_174__(ExplosionSize, __NFUN_171__(__NFUN_195__(), 100.0000000)), 100.0000000)));
	__NFUN_184__(Velocity.Z, __NFUN_171__(0.5000000, ExplosionSize));
	return;
}

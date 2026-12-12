Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.PhysicsVolume.CausePainTo'
function CausePainTo()
{
	local @NULL Other;

	depth = 1.0000000;
	P = Pawn(Other);
	// End:0x9A
	if(__NFUN_177__(DamagePerSec, float(0)))
	{
		Other.TakeDamage(int(__NFUN_171__(DamagePerSec, depth)), none, Location, vect(0.0000000, 0.0000000, 0.0000000), DamageType);
		// End:0x97
		if(__NFUN_130__(__NFUN_119__(P, none), __NFUN_119__(P.Controller, none)))
		{
			P.Controller.PawnIsInPain(self);
		}		
	}
	else
	{
		// End:0x107
		if(__NFUN_130__(__NFUN_119__(P, none), __NFUN_150__(P.Health, P.default.Health)))
		{
			P.Health = __NFUN_249__(P.default.Health, int(__NFUN_175__(float(P.Health), __NFUN_171__(depth, DamagePerSec))));
		}
	}
	return;
}

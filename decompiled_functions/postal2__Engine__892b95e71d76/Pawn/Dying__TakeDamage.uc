Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Pawn.Dying.TakeDamage'
function TakeDamage()
{
	local int Damage;

	__NFUN_3970__(2);
	// End:0x3C
	if(__NFUN_130__(__NFUN_154__(int(Physics), int(0)), __NFUN_176__(Momentum.Z, float(0))))
	{
		__NFUN_182__(Momentum.Z, float(-1));
	}
	__NFUN_223__(Velocity, __NFUN_214__(__NFUN_213__(float(3), Momentum), __NFUN_174__(Mass, float(200))));
	// End:0x66
	if(bInvulnerableBody)
	{
		return;
	}
	__NFUN_159__(Damage, DamageType.default.GibModifier);
	__NFUN_162__(Health, Damage);
	// End:0xB9
	if(__NFUN_130__(__NFUN_132__(__NFUN_151__(Damage, 30), __NFUN_129__(__NFUN_282__())), __NFUN_150__(Health, -80)))
	{
		ChunkUp(Damage);
	}
	return;
}

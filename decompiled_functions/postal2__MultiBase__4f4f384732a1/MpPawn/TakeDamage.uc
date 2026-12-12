Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.MpPawn.TakeDamage'
function TakeDamage()
{
	local int Damage;

	// End:0x8F
	if(__NFUN_130__(__NFUN_119__(MpPawn(instigatedBy), none), __NFUN_177__(MpPawn(instigatedBy).FlavinNum, float(0))))
	{
		Damage = int(__NFUN_174__(float(Damage), __NFUN_171__(__NFUN_171__(float(Damage), MpPawn(instigatedBy).FlavinNum), FlavinMult)));
		Momentum = __NFUN_215__(Momentum, __NFUN_212__(__NFUN_212__(Momentum, MpPawn(instigatedBy).FlavinNum), FlavinMult));
	}
	super.TakeDamage(Damage, instigatedBy, HitLocation, Momentum, DamageType);
	// End:0xCB
	if(__NFUN_130__(__NFUN_152__(Health, 0), bOnlyGibs))
	{
		ChunkUp(0);
	}
	return;
}

Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1368 Names Offset:64 Exports Count:902 Exports Offset:265383 Imports Count:682 Imports Offset:259328
GUID:5D239C30454734A0B97F0CB0DFF18C97
Generations Count:1
Performing command: 'obj decompile AWPStuff.ChainsawWeapon.ProcessSeverHit'
function ProcessSeverHit()
{
	local @NULL Other;

	// End:0x0D
	if(__NFUN_114__(Other, none))
	{
		return;
	}
	// End:0x68
	if(HurtingAttacker(Other))
	{
		Momentum = __NFUN_213__(__NFUN_169__(SeverMag), __NFUN_215__(__NFUN_214__(Z, float(2)), __NFUN_252__()));
		Other.TakeDamage(int(DamageAmount), Pawn(Owner), HitLocation, Momentum, DamageTypeInflicted);
	}
	return;
}

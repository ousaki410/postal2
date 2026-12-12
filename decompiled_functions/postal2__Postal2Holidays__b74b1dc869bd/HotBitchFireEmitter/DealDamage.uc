Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.HotBitchFireEmitter.DealDamage'
function DealDamage()
{
	local float DeltaTime;

	// End:0x0B
	if(bHurtEntry)
	{
		return;
	}
	bHurtEntry = true;
	// End:0x143
	foreach __NFUN_312__(Class'Engine.Actor', Victims, CollisionRadius)
	{
		// End:0x142
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(Victims, self), __NFUN_154__(int(Victims.Role), int(ROLE_Authority))), __NFUN_119__(Victims, MyPawn)))
		{
			Dir = __NFUN_216__(Victims.Location, Location);
			Dist = __NFUN_245__(1.0000000, __NFUN_225__(Dir));
			Dir = __NFUN_214__(Dir, Dist);
			damageScale = __NFUN_175__(1.0000000, __NFUN_245__(0.0000000, __NFUN_172__(__NFUN_175__(Dist, Victims.CollisionRadius), CollisionRadius)));
			Victims.TakeDamage(__NFUN_250__(int(__NFUN_171__(damageScale, Damage)), 1), Instigator, __NFUN_216__(Victims.Location, __NFUN_213__(__NFUN_171__(0.5000000, __NFUN_174__(Victims.CollisionHeight, Victims.CollisionRadius)), Dir)), __NFUN_213__(damageScale, Dir), MyDamageType);
		}		
	}	
	bHurtEntry = false;
	return;
}

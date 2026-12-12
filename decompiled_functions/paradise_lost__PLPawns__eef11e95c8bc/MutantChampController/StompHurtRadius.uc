Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.MutantChampController.StompHurtRadius'
simulated function StompHurtRadius()
{
	local float DamageAmount;

	// End:0x0B
	if(bHurtEntry)
	{
		return;
	}
	bHurtEntry = true;
	// End:0x142
	foreach __NFUN_312__(Class'Engine.Actor', Victims, DamageRadius, HitLocation)
	{
		// End:0x141
		if(__NFUN_130__(__NFUN_119__(Victims, Pawn), __NFUN_155__(int(Victims.Physics), int(2))))
		{
			Dir = __NFUN_216__(Victims.Location, HitLocation);
			Dist = __NFUN_245__(1.0000000, __NFUN_225__(Dir));
			Dir = __NFUN_214__(Dir, Dist);
			damageScale = __NFUN_175__(1.0000000, __NFUN_245__(0.0000000, __NFUN_172__(__NFUN_175__(Dist, Victims.CollisionRadius), DamageRadius)));
			Victims.TakeDamage(__NFUN_250__(int(__NFUN_171__(damageScale, DamageAmount)), 1), Instigator, __NFUN_216__(Victims.Location, __NFUN_213__(__NFUN_171__(0.5000000, __NFUN_174__(Victims.CollisionHeight, Victims.CollisionRadius)), Dir)), __NFUN_213__(__NFUN_171__(damageScale, Momentum), Dir), DamageType);
		}		
	}	
	bHurtEntry = false;
	return;
}

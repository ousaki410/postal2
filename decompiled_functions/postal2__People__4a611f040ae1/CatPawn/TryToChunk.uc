Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1144 Names Offset:64 Exports Count:1301 Exports Offset:263546 Imports Count:594 Imports Offset:258245
GUID:F920C55D48D6FE3516F41C9FF715B4F8
Generations Count:1
Performing command: 'obj decompile People.CatPawn.TryToChunk'
function TryToChunk()
{
	local @NULL instigatedBy;

	// End:0x50
	if(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_114__(DamageType, Class'BaseFX.ShotGunDamage'), __NFUN_114__(DamageType, Class'BaseFX.SmashDamage')), __NFUN_114__(DamageType, Class'BaseFX.DogBiteDamage')), __NFUN_258__(DamageType, Class'BaseFX.ExplodedDamage')))
	{
		ChunkUp(Health);
		return true;
	}
	return false;
	return;
}

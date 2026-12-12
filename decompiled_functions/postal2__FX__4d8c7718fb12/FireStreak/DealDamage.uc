Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FireStreak.DealDamage'
function DealDamage()
{
	local float DeltaTime;

	// End:0x78
	if(__NFUN_181__(Damage, float(0)))
	{
		// End:0x18
		if(bHurtEntry)
		{
			return;
		}
		bHurtEntry = true;
		FireHurtRadius(__NFUN_171__(DeltaTime, Damage), CollisionRadius, MyDamageType, SuperSpriteEmitter(Emitters[0]).LineStart, SuperSpriteEmitter(Emitters[0]).LineEnd, DefCollRadius, DefCollHeight);
		bHurtEntry = false;
	}
	return;
}

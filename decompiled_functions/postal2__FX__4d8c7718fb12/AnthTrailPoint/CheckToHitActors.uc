Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.AnthTrailPoint.CheckToHitActors'
function CheckToHitActors()
{
	local float DeltaTime;

	HitStart = Location;
	// End:0xA9
	if(__NFUN_119__(Next, none))
	{
		HitEnd = Next.Location;
		offset = int(__NFUN_175__(float(__NFUN_167__(int(__NFUN_171__(float(2), DamageDistMag)))), DamageDistMag));
		HitStart = __NFUN_215__(HitStart, __NFUN_213__(float(offset), RightDir));
		HitEnd = __NFUN_215__(HitEnd, __NFUN_213__(float(offset), RightDir));
		HurtLine(__NFUN_171__(DeltaTime, Damage), MyDamageType, 0.0000000, HitStart, HitEnd);		
	}
	else
	{
		HitEnd = Location;
	}
	return;
}

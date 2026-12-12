Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FireElephantEmitter.DealDamage'
function DealDamage()
{
	local float DeltaTime;

	// End:0x0B
	if(bHurtEntry)
	{
		return;
	}
	bHurtEntry = true;
	HurtRadiusEX(__NFUN_171__(Damage, DeltaTime), CollisionRadius, MyDamageType, 0.0000000, Location, true);
	bHurtEntry = false;
	return;
}

Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.AnthTrailPoint.HurtLine'
function HurtLine()
{
	local float DamageAmount;

	// End:0x0B
	if(bHurtEntry)
	{
		return;
	}
	bHurtEntry = true;
	// End:0xCE
	foreach __NFUN_309__(Class'Engine.Actor', Victims, OutHitLoc, OutHitNorm, EndLoc, StartLoc)
	{
		// End:0xCD
		if(__NFUN_119__(Victims, self))
		{
			Dir = __NFUN_216__(Victims.Location, OutHitLoc);
			Dist = __NFUN_245__(1.0000000, __NFUN_225__(Dir));
			Dir = __NFUN_214__(Dir, Dist);
			damageScale = 1.0000000;
			Victims.TakeDamage(int(__NFUN_171__(damageScale, DamageAmount)), Instigator, OutHitLoc, __NFUN_213__(__NFUN_171__(damageScale, Momentum), Dir), DamageType);
		}		
	}	
	bHurtEntry = false;
	return;
}

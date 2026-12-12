Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.EasterBunnyController.NotifyTakeHit'
function NotifyTakeHit()
{
	local @NULL instigatedBy;

	// End:0x12
	if(__NFUN_258__(DamageType, Class'BaseFX.BurnedDamage'))
	{
		return;
	}
	// End:0x8C
	if(__NFUN_130__(__NFUN_130__(__NFUN_129__(bUseSuperAttacks), __NFUN_129__(bIsClone)), __NFUN_176__(float(EasterBunny.Health), __NFUN_171__(EasterBunny.HealthMax, SuperAttacksHealthPct))))
	{
		LogDebug("");
		LogDebug("Super attacks unlocked");
		LogDebug("");
		bUseSuperAttacks = true;
	}
	// End:0xFC
	if(__NFUN_130__(__NFUN_129__(bUseAdvancedAttacks), __NFUN_176__(float(EasterBunny.Health), __NFUN_171__(EasterBunny.HealthMax, AdvancedAttacksHealthPct))))
	{
		LogDebug("");
		LogDebug("Advanced attacks unlocked");
		LogDebug("");
		bUseAdvancedAttacks = true;
	}
	// End:0x16C
	if(__NFUN_130__(__NFUN_129__(bUseFinisherAttack), __NFUN_176__(float(EasterBunny.Health), __NFUN_171__(EasterBunny.HealthMax, FinisherAttackHealthPct))))
	{
		LogDebug("");
		LogDebug("Finisher attacks unlocked");
		LogDebug("");
		bUseFinisherAttack = true;
	}
	// End:0x1C9
	if(bGrappleAttack)
	{
		__NFUN_184__(GrappleDamageTaken, float(Damage));
		// End:0x1A1
		if(bUseSuperAttacks)
		{
			DamageThreshold = GrappleAttacks[1].FallDownDamage;			
		}
		else
		{
			DamageThreshold = GrappleAttacks[0].FallDownDamage;
		}
		// End:0x1C9
		if(__NFUN_179__(GrappleDamageTaken, DamageThreshold))
		{
			__NFUN_113__('GrappleFallDown');
		}
	}
	// End:0x1FB
	if(bFinisherAttack)
	{
		__NFUN_184__(FinisherDamageTaken, float(Damage));
		// End:0x1FB
		if(__NFUN_179__(FinisherDamageTaken, FinisherAttack.FallDownDamage))
		{
			__NFUN_113__('FinisherFallDown');
		}
	}
	PlayHitDialog();
	return;
}

Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.EasterBunnyController.NotifyBump'
event NotifyBump()
{
	local @NULL Other;

	// End:0x0B
	if(bAttackConnected)
	{
		return true;
	}
	// End:0x160
	if(__NFUN_130__(__NFUN_130__(bDashAttack, __NFUN_119__(Pawn(Other), none)), __NFUN_114__(EasterBunny(Other), none)))
	{
		// End:0x7A
		if(bUseSuperAttacks)
		{
			AttackDamage = DashAttacks[1].Damage;
			AttackFlyVelocity = DashAttacks[1].FlyVelocity;
			AttackDamageType = DashAttacks[1].DamageType;			
		}
		else
		{
			AttackDamage = DashAttacks[0].Damage;
			AttackFlyVelocity = DashAttacks[0].FlyVelocity;
			AttackDamageType = DashAttacks[0].DamageType;
		}
		// End:0xCA
		if(bIsClone)
		{
			__NFUN_182__(AttackDamage, CloneSummon.CloneDamageCoef);
		}
		SendPawnFlying(Pawn(Other), AttackFlyVelocity);
		Other.TakeDamage(int(AttackDamage), Pawn, Other.Location, vect(0.0000000, 0.0000000, 0.0000000), AttackDamageType);
		// End:0x143
		if(__NFUN_119__(DashHitSound, none))
		{
			Other.__NFUN_264__(DashHitSound, 2, 1.0000000, false, 300.0000000);
		}
		PlayDashHitDialog();
		// End:0x160
		if(__NFUN_114__(Other, PostalDude))
		{
			bAttackConnected = true;
		}
	}
	// End:0x289
	if(__NFUN_130__(bDiveKickAttack, __NFUN_119__(Pawn(Other), none)))
	{
		// End:0x1BD
		if(bUseSuperAttacks)
		{
			AttackDamage = DiveKickAttacks[1].Damage;
			AttackFlyVelocity = DiveKickAttacks[1].FlyVelocity;
			AttackDamageType = DiveKickAttacks[1].DamageType;			
		}
		else
		{
			AttackDamage = DiveKickAttacks[0].Damage;
			AttackFlyVelocity = DiveKickAttacks[0].FlyVelocity;
			AttackDamageType = DiveKickAttacks[0].DamageType;
		}
		SendPawnFlying(Pawn(Other), AttackFlyVelocity);
		Other.TakeDamage(int(AttackDamage), Pawn, Other.Location, vect(0.0000000, 0.0000000, 0.0000000), AttackDamageType);
		// End:0x26C
		if(__NFUN_119__(DiveKickHitSound, none))
		{
			Other.__NFUN_264__(DiveKickHitSound, 2, 1.0000000, false, 300.0000000);
		}
		PlayDiveDialog();
		// End:0x289
		if(__NFUN_114__(Other, PostalDude))
		{
			bAttackConnected = true;
		}
	}
	// End:0x2B2
	if(__NFUN_130__(bGrappleAttack, __NFUN_114__(Other, PostalDude)))
	{
		__NFUN_113__('GrappleAttack');
		bAttackConnected = true;
	}
	// End:0x2DB
	if(__NFUN_130__(bFinisherAttack, __NFUN_114__(Other, PostalDude)))
	{
		__NFUN_113__('FinisherUppercut');
		bAttackConnected = true;
	}
	return true;
	return;
}

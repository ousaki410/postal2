Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.TeamGame.ReduceDamage'
function ReduceDamage()
{
	local int Damage;

	// End:0x30
	if(__NFUN_114__(instigatedBy, none))
	{
		return super.ReduceDamage(Damage, injured, instigatedBy, HitLocation, Momentum, DamageType);
	}
	InjuredTeam = injured.GetTeam();
	InstigatorTeam = instigatedBy.GetTeam();
	// End:0x1CC
	if(__NFUN_119__(instigatedBy, injured))
	{
		// End:0x1CC
		if(__NFUN_130__(__NFUN_119__(InjuredTeam, none), __NFUN_119__(InstigatorTeam, none)))
		{
			// End:0x128
			if(__NFUN_114__(InjuredTeam, InstigatorTeam))
			{
				// End:0xCB
				if(__NFUN_119__(Bot(injured.Controller), none))
				{
					Bot(injured.Controller).YellAt(instigatedBy);
				}
				// End:0x119
				if(__NFUN_180__(FriendlyFireScale, 0.0000000))
				{
					// End:0x117
					if(__NFUN_119__(GameRulesModifiers, none))
					{
						return GameRulesModifiers.NetDamage(Damage, 0, injured, instigatedBy, HitLocation, Momentum, DamageType);						
					}
					else
					{
						return 0;
					}
				}
				__NFUN_159__(Damage, FriendlyFireScale);				
			}
			else
			{
				// End:0x1CC
				if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_129__(injured.IsHumanControlled()), __NFUN_119__(injured.Controller, none)), __NFUN_119__(injured.PlayerReplicationInfo, none)), __NFUN_119__(injured.PlayerReplicationInfo.HasFlag, none)))
				{
					injured.Controller.SendMessage(none, 'Other', injured.Controller.GetMessageIndex('injured'), 15.0000000, 'Team');
				}
			}
		}
	}
	return super.ReduceDamage(Damage, injured, instigatedBy, HitLocation, Momentum, DamageType);
	return;
}

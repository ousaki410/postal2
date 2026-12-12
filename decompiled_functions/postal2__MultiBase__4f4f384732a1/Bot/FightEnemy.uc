Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.Bot.FightEnemy'
function FightEnemy()
{
	local bool bCanCharge;

	// End:0x15B
	if(__NFUN_129__(__NFUN_514__(Enemy)))
	{
		GoalString = "Enemy not visible";
		// End:0x53
		if(Squad.FindNewEnemyFor(self, false))
		{
			GoalString = "Found new enemy";
			return;
		}
		// End:0x78
		if(__NFUN_114__(Enemy, none))
		{
			GoalString = "Lost enemy";
			WhatToDoNext();
			return;
		}
		GoalString = "Enemy still not visible";
		// End:0x15B
		if(__NFUN_129__(__NFUN_514__(Enemy)))
		{
			// End:0x10A
			if(__NFUN_130__(Squad.IsDefending(self), LostContact(5.0000000)))
			{
				GoalString = "Lose non visible enemy";
				// End:0xF0
				if(LoseEnemy())
				{
					return;
				}
				GoalString = "Stake Out";
				DoStakeOut();				
			}
			else
			{
				// End:0x146
				if(__NFUN_132__(__NFUN_129__(bCanCharge), __NFUN_130__(IsSniping(), CanStakeOut())))
				{
					GoalString = "Stake Out2";
					DoStakeOut();					
				}
				else
				{
					GoalString = "Hunt";
					__NFUN_113__('Hunting');
				}
			}
			return;
		}
	}
	Target = Enemy;
	// End:0x197
	if(Pawn.Weapon.bMeleeWeapon)
	{
		GoalString = "Charge";
		DoCharge();
		return;
	}
	enemyDist = __NFUN_225__(__NFUN_216__(Pawn.Location, Enemy.Location));
	// End:0x1F9
	if(__NFUN_130__(Pawn.Weapon.bSniping, __NFUN_177__(enemyDist, float(1200))))
	{
		SkillMod = -0.2000000;		
	}
	else
	{
		SkillMod = 0.3000000;
	}
	// End:0x259
	if(__NFUN_132__(IsSniping(), __NFUN_130__(__NFUN_177__(__NFUN_195__(), __NFUN_174__(SkillMod, __NFUN_171__(0.1500000, Skill))), __NFUN_129__(DefendMelee(enemyDist)))))
	{
		GoalString = "Ranged Attack";
		__NFUN_113__('RangedAttack');
		return;
	}
	// End:0x43C
	if(bCanCharge)
	{
		Aggression = __NFUN_174__(__NFUN_174__(__NFUN_175__(__NFUN_171__(2.0000000, __NFUN_174__(CombatStyle, __NFUN_195__())), 1.1000000), __NFUN_171__(float(2), Pawn.Weapon.SuggestAttackStyle())), __NFUN_171__(__NFUN_195__(), __NFUN_219__(__NFUN_216__(Enemy.Velocity, Pawn.Velocity), __NFUN_216__(Enemy.Location, Pawn.Location))));
		// End:0x31C
		if(__NFUN_119__(Enemy.Weapon, none))
		{
			__NFUN_184__(Aggression, __NFUN_171__(float(2), Enemy.Weapon.SuggestDefenseStyle()));
		}
		// End:0x339
		if(__NFUN_177__(enemyDist, float(2000)))
		{
			__NFUN_184__(Aggression, 0.5000000);
		}
		// End:0x412
		if(__NFUN_132__(__NFUN_154__(int(Pawn.Physics), int(1)), __NFUN_154__(int(Pawn.Physics), int(2))))
		{
			// End:0x3C4
			if(__NFUN_177__(Pawn.Location.Z, __NFUN_174__(Enemy.Location.Z, float(400))))
			{
				Aggression = __NFUN_245__(0.0000000, __NFUN_174__(__NFUN_175__(Aggression, 1.0000000), CombatStyle));				
			}
			else
			{
				// End:0x412
				if(__NFUN_176__(Pawn.Location.Z, __NFUN_175__(Enemy.Location.Z, Pawn.CollisionHeight)))
				{
					__NFUN_184__(Aggression, __NFUN_171__(0.5000000, CombatStyle));
				}
			}
		}
		// End:0x43C
		if(__NFUN_177__(Aggression, __NFUN_171__(float(2), __NFUN_195__())))
		{
			GoalString = "Charge 2";
			DoCharge();
			return;
		}
	}
	// End:0x4EF
	if(__NFUN_130__(__NFUN_130__(__NFUN_129__(Pawn.Weapon.RecommendSplashDamage()), __NFUN_176__(__NFUN_195__(), 0.3500000)), __NFUN_132__(bJumpy, __NFUN_177__(__NFUN_171__(__NFUN_195__(), Skill), float(3)))))
	{
		__NFUN_229__(Rotation, X, Y, Z);
		GoalString = "Try to Duck ";
		// End:0x4DE
		if(__NFUN_176__(__NFUN_195__(), 0.5000000))
		{
			__NFUN_221__(Y, float(-1));
			// End:0x4DB
			if(TryToDuck(Y, true))
			{
				return;
			}			
		}
		else
		{
			// End:0x4EF
			if(TryToDuck(Y, false))
			{
				return;
			}
		}
	}
	GoalString = "Do tactical move";
	DoTacticalMove();
	return;
}

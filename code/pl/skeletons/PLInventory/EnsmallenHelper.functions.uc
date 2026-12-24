// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLInventory.u

// obj decompile PLInventory.EnsmallenHelper.Destroyed

event Destroyed()
{
	hitpawn = none;
	MyPawn = none;
	super.Destroyed();
	return;
}

// obj decompile PLInventory.EnsmallenHelper.Setup

function Setup()
{
	local @NULL Attacker;

	hitpawn = TargetPawn;
	MyPawn = Attacker;
	StartDrawScale = hitpawn.DrawScale;
	StartCollisionRadius = hitpawn.CollisionRadius;
	StartCollisionHeight = hitpawn.CollisionHeight;
	// End:0xE3
	if(__NFUN_130__(__NFUN_119__(P2MoCapPawn(hitpawn), none), __NFUN_119__(P2MoCapPawn(hitpawn).myHead, none)))
	{
		HeadStartDrawScale = P2MoCapPawn(hitpawn).myHead.DrawScale;
		HeadStartCollisionRadius = P2MoCapPawn(hitpawn).myHead.CollisionRadius;
		HeadStartCollisionHeight = P2MoCapPawn(hitpawn).myHead.CollisionHeight;
	}
	__NFUN_113__('StunningTarget');
	return;
}

// obj decompile PLInventory.EnsmallenHelper.ShrinkingTarget.BeginState

event BeginState()
{
	local @NULL Inv;

	ShrinkTimeStart = Level.TimeSeconds;
	// End:0x223
	if(__NFUN_130__(__NFUN_119__(hitpawn, none), __NFUN_151__(hitpawn.Health, 0)))
	{
		__NFUN_182__(hitpawn.Cajones, 0.2500000);
		__NFUN_182__(hitpawn.Beg, float(2));
		__NFUN_182__(hitpawn.PainThreshold, float(2));
		__NFUN_182__(hitpawn.Confidence, 0.2500000);
		__NFUN_182__(hitpawn.VoicePitch, float(2));
		__NFUN_159__(hitpawn.Health, 0.5000000);
		__NFUN_182__(hitpawn.HealthMax, 0.5000000);
		__NFUN_182__(hitpawn.GroundSpeed, 0.5000000);
		__NFUN_182__(hitpawn.AccelRate, 0.5000000);
		__NFUN_182__(hitpawn.AirSpeed, 0.5000000);
		__NFUN_182__(hitpawn.LadderSpeed, 0.5000000);
		Inv = hitpawn.Inventory;
		J0x12D:

		// End:0x174 [Loop If]
		if(__NFUN_119__(Inv, none))
		{
			// End:0x15D
			if(__NFUN_119__(Weapon(Inv), none))
			{
				TossMe.Insert(0, 1);
				TossMe[0] = Inv;
			}
			Inv = Inv.Inventory;
			// [Loop Continue]
			goto J0x12D;
		}
		i = 0;
		J0x17B:

		// End:0x1D7 [Loop If]
		if(__NFUN_150__(i, TossMe.Length))
		{
			hitpawn.TossThisInventory(__NFUN_215__(__NFUN_212__(Vector(hitpawn.Rotation), float(500)), vect(0.0000000, 0.0000000, 220.0000000)), TossMe[i]);
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x17B;
		}
		// End:0x1FD
		if(__NFUN_119__(P2MoCapPawn(hitpawn), none))
		{
			P2MoCapPawn(hitpawn).bForbidRagdoll = true;
		}
		// End:0x223
		if(__NFUN_119__(AWPerson(hitpawn), none))
		{
			AWPerson(hitpawn).bNoDismemberment = true;
		}
	}
	return;
}

// obj decompile PLInventory.EnsmallenHelper.ShrinkingTarget.Tick

event Tick()
{
	local float Delta;

	// End:0x1F6
	if(__NFUN_130__(__NFUN_119__(hitpawn, none), __NFUN_119__(MyPawn, none)))
	{
		super.Tick(Delta);
		ShrinkPercent = __NFUN_175__(1.0000000, __NFUN_171__(__NFUN_172__(__NFUN_175__(Level.TimeSeconds, ShrinkTimeStart), TimeToShrinkTarget), __NFUN_175__(1.0000000, PercentToShrinkTarget)));
		ShrinkPercent = __NFUN_246__(ShrinkPercent, PercentToShrinkTarget, 1.0000000);
		hitpawn.SetDrawScale(__NFUN_171__(StartDrawScale, ShrinkPercent));
		hitpawn.__NFUN_283__(__NFUN_171__(StartCollisionRadius, ShrinkPercent), __NFUN_171__(StartCollisionHeight, ShrinkPercent));
		// End:0x1B2
		if(__NFUN_119__(P2MoCapPawn(hitpawn), none))
		{
			P2MoCapPawn(hitpawn).myHead.SetDrawScale(__NFUN_171__(HeadStartDrawScale, ShrinkPercent));
			P2MoCapPawn(hitpawn).myHead.__NFUN_283__(__NFUN_171__(HeadStartCollisionRadius, ShrinkPercent), __NFUN_171__(HeadStartCollisionHeight, ShrinkPercent));
			i = 0;
			J0x122:

			// End:0x1B2 [Loop If]
			if(__NFUN_150__(i, 8))
			{
				// End:0x1A8
				if(__NFUN_119__(P2MoCapPawn(hitpawn).Boltons[i].part, none))
				{
					P2MoCapPawn(hitpawn).Boltons[i].part.SetDrawScale(__NFUN_171__(P2MoCapPawn(hitpawn).Boltons[i].part.default.DrawScale, ShrinkPercent));
				}
				__NFUN_165__(i);
				// [Loop Continue]
				goto J0x122;
			}
		}
		// End:0x1F6
		if(__NFUN_178__(ShrinkPercent, PercentToShrinkTarget))
		{
			// End:0x1F3
			if(__NFUN_119__(PersonController(hitpawn.Controller), none))
			{
				hitpawn.Controller.__NFUN_113__('FleeForever');
			}
			__NFUN_279__();
		}
	}
	return;
}

// obj decompile PLInventory.EnsmallenHelper.StunningTarget.Tick

event Tick()
{
	local float Delta;

	// End:0xBA
	if(__NFUN_130__(__NFUN_119__(hitpawn, none), __NFUN_119__(MyPawn, none)))
	{
		hitpawn.PlayHit(1.0000000, hitpawn.Location, Class'PLInventory.EnsmallenDamage', vect(0.0000000, 0.0000000, 0.0000000));
		hitpawn.Velocity = vect(0.0000000, 0.0000000, 0.0000000);
		// End:0xBA
		if(__NFUN_119__(hitpawn.Controller, none))
		{
			hitpawn.Controller.NotifyTakeHit(MyPawn, hitpawn.Location, 1, Class'PLInventory.EnsmallenDamage', vect(0.0000000, 0.0000000, 0.0000000));
		}
	}
	return;
}

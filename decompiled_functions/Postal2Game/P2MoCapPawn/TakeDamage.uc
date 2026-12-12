Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2MoCapPawn.Dying.TakeDamage'
function TakeDamage()
{
	local int Damage;

	// End:0x16
	if(__NFUN_132__(bPendingDelete, bDeleteMe))
	{
		return;
	}
	// End:0x642
	if(__NFUN_130__(__NFUN_119__(Level.Game, none), Level.Game.bIsSingleplayer))
	{
		Instigator = instigatedBy;
		Kmomentum = Momentum;
		CapKarmaMomentum(Kmomentum, DamageType, 1.0000000, 1.0000000, HitLocation);
		// End:0xA8
		if(__NFUN_258__(DamageType, Class'BaseFX.BurnedDamage'))
		{
			SetOnFire(FPSPawn(instigatedBy), __NFUN_114__(DamageType, Class'BaseFX.NapalmDamage'));
		}
		// End:0xC7
		if(__NFUN_114__(DamageType, Class'BaseFX.ChemDamage'))
		{
			SetInfected(FPSPawn(instigatedBy));
		}
		// End:0xFB
		if(__NFUN_132__(__NFUN_132__(__NFUN_114__(DamageType, Class'BaseFX.OnFireDamage'), __NFUN_258__(DamageType, Class'BaseFX.BurnedDamage')), __NFUN_119__(MyBodyFire, none)))
		{
			SwapToBurnVictim();
		}
		// End:0x3A5
		if(__NFUN_130__(__NFUN_119__(myHead, none), bHeadCanComeOff))
		{
			// End:0x354
			if(__NFUN_130__(__NFUN_176__(__NFUN_225__(__NFUN_216__(myHead.Location, HitLocation)), CollisionRadius), __NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_114__(DamageType, Class'BaseFX.ShotGunDamage'), __NFUN_114__(DamageType, Class'BaseFX.SuperShotgunDamage')), __NFUN_114__(DamageType, Class'BaseFX.SuperBulletDamage')), __NFUN_258__(DamageType, Class'BaseFX.SuperRifleDamage'))))
			{
				// End:0x24B
				if(__NFUN_176__(__NFUN_225__(__NFUN_216__(Location, instigatedBy.Location)), float(220)))
				{
					// End:0x226
					if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), __NFUN_119__(P2GameInfoSingle(Level.Game).TheGameState, none)), __NFUN_119__(P2Pawn(instigatedBy), none)), P2Pawn(instigatedBy).bPlayer))
					{
						__NFUN_165__(P2GameInfoSingle(Level.Game).TheGameState.ShotgunHeadShot);
					}
					// End:0x248
					if(Class'Postal2Game.P2Player'.static.BloodMode())
					{
						ExplodeHead(HitLocation, Momentum);
					}					
				}
				else
				{
					// End:0x30E
					if(__NFUN_114__(DamageType, Class'BaseFX.SuperShotgunDamage'))
					{
						// End:0x2E9
						if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), __NFUN_119__(P2GameInfoSingle(Level.Game).TheGameState, none)), __NFUN_119__(P2Pawn(instigatedBy), none)), P2Pawn(instigatedBy).bPlayer))
						{
							__NFUN_165__(P2GameInfoSingle(Level.Game).TheGameState.ShotgunHeadShot);
						}
						// End:0x30B
						if(Class'Postal2Game.P2Player'.static.BloodMode())
						{
							ExplodeHead(HitLocation, Momentum);
						}						
					}
					else
					{
						// End:0x351
						if(__NFUN_132__(__NFUN_114__(DamageType, Class'BaseFX.SuperBulletDamage'), __NFUN_258__(DamageType, Class'BaseFX.SuperRifleDamage')))
						{
							// End:0x351
							if(Class'Postal2Game.P2Player'.static.BloodMode())
							{
								ExplodeHead(HitLocation, Momentum);
							}
						}
					}
				}				
			}
			else
			{
				// End:0x3A5
				if(__NFUN_130__(__NFUN_114__(DamageType, Class'BaseFX.ShovelDamage'), __NFUN_177__(__NFUN_195__(), 0.5000000)))
				{
					// End:0x3A5
					if(Class'Postal2Game.P2Player'.static.BloodMode())
					{
						PopOffHead(HitLocation, Momentum);
						__NFUN_264__(ShovelCleaveHead,,,,, GetRandPitch());
					}
				}
			}
		}
		// End:0x414
		if(__NFUN_130__(__NFUN_114__(KParams, none), AllowRagdoll(DamageType)))
		{
			GetKarmaSkeleton();
			// End:0x414
			if(__NFUN_119__(KParams, none))
			{
				ShouldCrouch(false);
				ShouldDeathCrawl(false);
				StopAnimating();
				bPhysicsAnimUpdate = false;
				__NFUN_3970__(14);
				KWake();
				KSetSkelVel(__NFUN_213__(DeathVelMag, __NFUN_226__(Kmomentum)));
				bReInitted = true;
			}
		}
		// End:0x642
		if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(Level.Game, none), FPSGameInfo(Level.Game).bIsSingleplayer), __NFUN_119__(KarmaParamsSkel(KParams), none)), __NFUN_154__(int(Physics), int(14))))
		{
			RagDollStartTime = Level.TimeSeconds;
			// End:0x52A
			if(__NFUN_258__(DamageType, Class'BaseFX.ExplodedDamage'))
			{
				HitLocation = __NFUN_215__(__NFUN_213__(float(100), __NFUN_252__()), HitLocation);
				// End:0x4FC
				if(__NFUN_130__(__NFUN_177__(Kmomentum.Z, float(0)), __NFUN_176__(Kmomentum.Z, __NFUN_171__(DeathVelMag, Mass))))
				{
					__NFUN_182__(Kmomentum.Z, float(8));
					Kmomentum = __NFUN_213__(float(100000), __NFUN_226__(Kmomentum));
				}
				// End:0x512
				if(bReInitted)
				{
					__NFUN_3970__(14);
					bReInitted = false;
				}
				KAddImpulse(Kmomentum, HitLocation, 'MALE01 pelvis');				
			}
			else
			{
				// End:0x5D5
				if(__NFUN_132__(__NFUN_132__(__NFUN_130__(__NFUN_180__(TakesMachinegunDamage, 0.0000000), __NFUN_114__(DamageType, Class'BaseFX.MachineGunDamage')), __NFUN_130__(__NFUN_180__(TakesShotgunHeadShot, 0.0000000), __NFUN_132__(__NFUN_114__(DamageType, Class'BaseFX.ShotGunDamage'), __NFUN_114__(DamageType, Class'BaseFX.SuperShotgunDamage')))), __NFUN_130__(__NFUN_180__(TakesPistolHeadShot, 0.0000000), __NFUN_132__(__NFUN_114__(DamageType, Class'BaseFX.BulletDamage'), __NFUN_114__(DamageType, Class'BaseFX.SuperBulletDamage')))))
				{
					SparkHit(HitLocation, Momentum, 1);
					DustHit(HitLocation, Momentum);					
				}
				else
				{
					PlayHit(float(Damage), HitLocation, DamageType, Momentum);
				}
				// End:0x642
				if(__NFUN_177__(__NFUN_225__(Kmomentum), float(0)))
				{
					// End:0x620
					if(__NFUN_129__(bReInitted))
					{
						KSetSkelVel(__NFUN_213__(0.0040000, Kmomentum));						
					}
					else
					{
						__NFUN_3970__(14);
						bReInitted = false;
					}
					KAddImpulse(Kmomentum, HitLocation, 'MALE01 pelvis');
				}
			}
		}
	}
	return;
}

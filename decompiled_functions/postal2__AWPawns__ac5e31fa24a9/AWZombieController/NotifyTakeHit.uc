Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWZombieController.NotifyTakeHit'
function NotifyTakeHit()
{
	local @NULL instigatedBy;

	UpdateFloatTime();
	// End:0x23
	if(__NFUN_151__(Damage, 0))
	{
		damageAttitudeTo(instigatedBy, float(Damage));
	}
	// End:0x1D3
	if(__NFUN_151__(Damage, 0))
	{
		bCanAttackZombie = AllowZombieAttack(AWZombie(instigatedBy));
		// End:0x1D3
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(instigatedBy, Pawn), bCanAttackZombie), AllowCowBossAttack(AWCowBossPawn(instigatedBy))))
		{
			// End:0xB3
			if(__NFUN_132__(__NFUN_258__(DamageType, Class'BaseFX.ScytheDamage'), __NFUN_258__(DamageType, Class'BaseFX.MacheteDamage')))
			{
				bLimbCut = true;
				LimbChoppedOff(P2Pawn(instigatedBy), HitLocation);
			}
			// End:0xD4
			if(__NFUN_130__(__NFUN_119__(Attacker, instigatedBy), bCanAttackZombie))
			{
				SetAttacker(none);
			}
			// End:0x12C
			if(__NFUN_132__(__NFUN_132__(__NFUN_132__(ZPawn.bWantsToDeathCrawl, ZPawn.bIsDeathCrawling), ZPawn.bBlendTakeHit), bLimbCut))
			{
				AttackThisNow(FPSPawn(instigatedBy));				
			}
			else
			{
				AttackThisNow(FPSPawn(instigatedBy));
				__NFUN_229__(ZPawn.Rotation, X, Y, Z);
				Dir = __NFUN_226__(__NFUN_216__(HitLocation, ZPawn.Location));
				// End:0x19E
				if(__NFUN_176__(__NFUN_219__(Dir, X), float(0)))
				{
					ZPawn.PlayAnimHitBackBlend();					
				}
				else
				{
					// End:0x1C4
					if(__NFUN_177__(__NFUN_219__(Dir, Y), float(0)))
					{
						ZPawn.PlayAnimHitRightBlend();						
					}
					else
					{
						ZPawn.PlayAnimHitLeftBlend();
					}
				}
			}
		}
	}
	return;
}

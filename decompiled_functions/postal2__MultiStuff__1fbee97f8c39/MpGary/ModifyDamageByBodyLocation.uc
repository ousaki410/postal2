Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:570 Names Offset:64 Exports Count:242 Exports Offset:81079 Imports Count:412 Imports Offset:77399
GUID:082F2B314BF23459F6B366A67DFE0B03
Generations Count:1
Performing command: 'obj decompile MultiStuff.MpGary.ModifyDamageByBodyLocation'
function ModifyDamageByBodyLocation()
{
	local int Damage;

	// End:0x21
	if(__NFUN_130__(__NFUN_119__(Controller, none), Controller.bGodMode))
	{
		return 0;
	}
	// End:0xA9
	if(__NFUN_132__(__NFUN_132__(__NFUN_114__(instigatedBy, none), __NFUN_114__(instigatedBy.Controller, none)), __NFUN_130__(__NFUN_130__(__NFUN_130__(IsPlayerPawn(), instigatedBy.IsPlayerPawn()), __NFUN_119__(PlayerReplicationInfo.Team, none)), __NFUN_114__(PlayerReplicationInfo.Team, instigatedBy.PlayerReplicationInfo.Team))))
	{
		return Damage;
	}
	XYdir = __NFUN_216__(HitLocation, instigatedBy.Location);
	XYdir.Z = 0.0000000;
	// End:0x10B
	if(HandleSpecialShots(Damage, HitLocation, Momentum, ThisDamage, XYdir, instigatedBy, returnDamage, HeadShot))
	{
		return returnDamage;
	}
	// End:0x2A3
	if(__NFUN_258__(ThisDamage, Class'BaseFX.BulletDamage'))
	{
		// End:0x17F
		if(__NFUN_114__(ThisDamage, Class'BaseFX.MachineGunDamage'))
		{
			// End:0x169
			if(__NFUN_180__(TakesMachinegunDamage, float(0)))
			{
				SparkHit(HitLocation, Momentum, 1);
				DustHit(HitLocation, Momentum);
				returnDamage = 0;
				return returnDamage;				
			}
			else
			{
				Damage = int(__NFUN_171__(TakesMachinegunDamage, float(Damage)));
			}
		}
		Damage = int(__NFUN_171__(FPSPawn(instigatedBy).DamageMult, float(Damage)));
		// End:0x21A
		if(__NFUN_130__(__NFUN_132__(__NFUN_114__(Level.Game, none), __NFUN_129__(FPSGameInfo(Level.Game).bIsSingleplayer)), IsMPHeadshot(HitLocation)))
		{
			returnDamage = P2Pawn(instigatedBy).GetHeadShotDamageMP(ThisDamage, Damage);
			bReceivedHeadShot = true;			
		}
		else
		{
			Momentum = __NFUN_216__(HitLocation, Location);
			Momentum.Z = 0.0000000;
			Momentum = __NFUN_226__(Momentum);
			XYdir = __NFUN_226__(XYdir);
			dotcheck = __NFUN_219__(XYdir, Momentum);
			returnDamage = int(__NFUN_171__(float(Damage), __NFUN_186__(dotcheck)));
		}
		// End:0x29A
		if(__NFUN_150__(returnDamage, OneUnitInHealth))
		{
			returnDamage = OneUnitInHealth;
		}
		return returnDamage;		
	}
	else
	{
		// End:0x2DC
		if(__NFUN_114__(ThisDamage, Class'BaseFX.ElectricalDamage'))
		{
			returnDamage = Damage;
			// End:0x2D3
			if(__NFUN_180__(TakesShockerDamage, 0.0000000))
			{
				returnDamage = 0;
			}
			return returnDamage;			
		}
		else
		{
			// End:0x31A
			if(__NFUN_132__(__NFUN_258__(ThisDamage, Class'BaseFX.BurnedDamage'), __NFUN_258__(ThisDamage, Class'BaseFX.OnFireDamage')))
			{
				returnDamage = int(__NFUN_171__(float(Damage), TakesOnFireDamage));
				return returnDamage;
			}
		}
	}
	return Damage;
	return;
}

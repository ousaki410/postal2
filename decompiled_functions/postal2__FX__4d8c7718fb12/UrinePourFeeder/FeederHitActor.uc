Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.UrinePourFeeder.FeederHitActor'
function FeederHitActor()
{
	local @NULL Other;

	fs = FireStreak(Other);
	// End:0x177
	if(__NFUN_119__(fs, none))
	{
		diff = __NFUN_216__(FeederStart, FeederEnd);
		UseLoc = __NFUN_215__(__NFUN_214__(diff, float(2)), FeederEnd);
		useheight = __NFUN_172__(__NFUN_186__(diff.Z), float(2));
		diff.Z = 0.0000000;
		userad = __NFUN_174__(__NFUN_172__(__NFUN_225__(diff), float(2)), float(10));
		// End:0x172
		if(__NFUN_130__(__NFUN_177__(fs.Health, float(0)), ThickLineCylinderCollide(SuperSpriteEmitter(fs.Emitters[0]).LineStart, SuperSpriteEmitter(fs.Emitters[0]).LineEnd, __NFUN_172__(fs.DefCollRadius, float(2)), fs.DefCollHeight, UseLoc, userad, useheight)))
		{
			MakeSteam();
			MySteam.__NFUN_267__(HitLocation);
			fs.TakeDamage(int(__NFUN_171__(__NFUN_171__(DeltaTime, float(10)), Quantity)), Pawn(MyOwner), HitLocation, vect(0.0000000, 0.0000000, 0.0000000), Class'BaseFX.ExtinguishDamage');
			return 2;
		}
		return 1;		
	}
	else
	{
		fp = FirePuddle(Other);
		// End:0x24A
		if(__NFUN_119__(fp, none))
		{
			diff = FeederEnd;
			diff.Z = 0.0000000;
			UseLoc = fp.Location;
			UseLoc.Z = 0.0000000;
			diff = __NFUN_216__(diff, UseLoc);
			// End:0x245
			if(__NFUN_130__(__NFUN_177__(fp.Health, float(0)), __NFUN_176__(__NFUN_225__(diff), __NFUN_174__(fp.Emitters[0].SphereRadiusRange.Max, float(10)))))
			{
				MakeSteam();
				MySteam.__NFUN_267__(HitLocation);
				return 2;
			}
			return 1;			
		}
		else
		{
			fte = FireTorsoEmitter(Other);
			// End:0x31D
			if(__NFUN_119__(fte, none))
			{
				diff = FeederEnd;
				diff.Z = 0.0000000;
				UseLoc = fte.Location;
				UseLoc.Z = 0.0000000;
				diff = __NFUN_216__(diff, UseLoc);
				// End:0x318
				if(__NFUN_130__(__NFUN_177__(fte.Health, float(0)), __NFUN_176__(__NFUN_225__(diff), __NFUN_174__(fte.Emitters[0].SphereRadiusRange.Max, float(10)))))
				{
					MakeSteam();
					MySteam.__NFUN_267__(HitLocation);
					return 2;
				}
				return 1;				
			}
			else
			{
				// End:0x380
				if(__NFUN_119__(FireEmitter(Other), none))
				{
					MakeSteam();
					MySteam.__NFUN_267__(HitLocation);
					Other.TakeDamage(int(Quantity), Pawn(MyOwner), HitLocation, vect(0.0000000, 0.0000000, 0.0000000), Class'BaseFX.ExtinguishDamage');
					return 0;					
				}
				else
				{
					// End:0x457
					if(__NFUN_132__(__NFUN_119__(PeoplePart(Other), none), __NFUN_119__(KActorExplodable(Other), none)))
					{
						// End:0x3D0
						if(__NFUN_119__(PeoplePart(Other), none))
						{
							bwillsteam = PeoplePart(Other).WillSteam();							
						}
						else
						{
							// End:0x3FB
							if(__NFUN_119__(KActorExplodable(Other), none))
							{
								bwillsteam = KActorExplodable(Other).WillSteam();
							}
						}
						// End:0x452
						if(bwillsteam)
						{
							MakeSteam();
							MySteam.__NFUN_267__(HitLocation);
							Other.TakeDamage(int(Quantity), Pawn(MyOwner), HitLocation, vect(0.0000000, 0.0000000, 0.0000000), Class'BaseFX.ExtinguishDamage');
						}
						return 0;						
					}
					else
					{
						// End:0x47B
						if(__NFUN_119__(P2PowerupPickup(Other), none))
						{
							P2PowerupPickup(Other).Taint();
						}
					}
				}
			}
		}
	}
	return 0;
	return;
}

Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2MoCapPawn.CapKarmaMomentum'
function CapKarmaMomentum()
{
	local @NULL Kmomentum;

	// End:0x7D
	if(__NFUN_258__(mydam, Class'BaseFX.BludgeonDamage'))
	{
		HitLocation = __NFUN_215__(Location, __NFUN_213__(10.0000000, __NFUN_252__()));
		Kmomentum.X = __NFUN_171__(0.5000000, Kmomentum.X);
		Kmomentum.Y = __NFUN_171__(0.5000000, Kmomentum.Y);
		Kmomentum.Z = __NFUN_171__(0.5000000, Kmomentum.Z);		
	}
	else
	{
		// End:0x1F8
		if(__NFUN_130__(__NFUN_129__(__NFUN_258__(mydam, Class'BaseFX.ExplodedDamage')), __NFUN_129__(__NFUN_258__(mydam, Class'BaseFX.SmashDamage'))))
		{
			// End:0xD8
			if(__NFUN_132__(__NFUN_114__(mydam, Class'BaseFX.ShotGunDamage'), __NFUN_114__(mydam, Class'BaseFX.SuperShotgunDamage')))
			{
				Kmomentum = __NFUN_213__(0.5000000, Kmomentum);				
			}
			else
			{
				Kmomentum = __NFUN_213__(0.5000000, Kmomentum);
			}
			// End:0x113
			if(__NFUN_177__(Kmomentum.X, float(5000)))
			{
				Kmomentum.X = 5000.0000000;				
			}
			else
			{
				// End:0x13F
				if(__NFUN_176__(Kmomentum.X, float(__NFUN_143__(5000))))
				{
					Kmomentum.X = float(__NFUN_143__(5000));
				}
			}
			// End:0x168
			if(__NFUN_177__(Kmomentum.Y, float(5000)))
			{
				Kmomentum.Y = 5000.0000000;				
			}
			else
			{
				// End:0x194
				if(__NFUN_176__(Kmomentum.Y, float(__NFUN_143__(5000))))
				{
					Kmomentum.Y = float(__NFUN_143__(5000));
				}
			}
			// End:0x1BD
			if(__NFUN_177__(Kmomentum.Z, float(15000)))
			{
				Kmomentum.Z = 15000.0000000;				
			}
			else
			{
				// End:0x1E3
				if(__NFUN_176__(Kmomentum.Z, float(-5000)))
				{
					Kmomentum.Z = -5000.0000000;
				}
			}
			Kmomentum = __NFUN_213__(ratio, Kmomentum);			
		}
		else
		{
			// End:0x221
			if(__NFUN_177__(__NFUN_225__(Kmomentum), float(100000)))
			{
				Kmomentum = __NFUN_213__(float(100000), __NFUN_226__(Kmomentum));
			}
			Kmomentum = __NFUN_213__(ratioexpl, Kmomentum);
		}
	}
	return;
}

Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FluidPuddle.SetAblaze'
function SetAblaze()
{
	local @NULL StartPos;

	// End:0x284
	if(__NFUN_130__(__NFUN_129__(bOnFire), bCanBeDamaged))
	{
		bOnFire = true;
		StartPos.Z = Location.Z;
		v1 = __NFUN_216__(Location, StartPos);
		newdist = __NFUN_225__(v1);
		v1 = __NFUN_226__(v1);
		fr = __NFUN_278__(Class'FX.FireStarterRing',,, StartPos);
		fr.Instigator = Instigator;
		TimeToGrow = __NFUN_172__(__NFUN_171__(2.0000000, UseColRadius), RadMax);
		// End:0xBB
		if(__NFUN_176__(TimeToGrow, 0.3000000))
		{
			TimeToGrow = 0.3000000;
		}
		fr.SetLifeSpan(TimeToGrow);
		fr.Velocity = __NFUN_213__(__NFUN_172__(newdist, TimeToGrow), v1);
		fr.RadVel = __NFUN_172__(UseColRadius, TimeToGrow);
		fr.SpawnClass = Class'FX.FirePuddle';
		fr.GasSource = self;
		fr.Emitters[0].StartLocationRange.X.Max = 0.0000000;
		fp = FirePuddle(fr.SpawnPuddle());
		fp.PrepExpansion(UseColRadius, 50.0000000, Location, fr.RadVel);
		fp.Velocity = fr.Velocity;
		fp.Emitters[0].StartLocationRange.X.Max = 0.0000000;
		v1 = Location;
		fw = __NFUN_278__(Class'FX.FireWoof',,, v1);
		fw.SetSize(UseColRadius);
		fw.ShakeCamera(__NFUN_172__(UseColRadius, float(2)));
		// End:0x253
		if(__NFUN_119__(Prev, none))
		{
			Prev.SetAblaze(Location, false);
		}
		// End:0x273
		if(__NFUN_119__(Next, none))
		{
			Next.SetAblaze(Location, false);
		}
		// End:0x284
		if(__NFUN_129__(bBeingLit))
		{
			MarkBeingLit();
		}
	}
	return;
}

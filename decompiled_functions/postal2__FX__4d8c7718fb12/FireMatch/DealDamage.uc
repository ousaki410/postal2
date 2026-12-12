Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FireMatch.DealDamage'
function DealDamage()
{
	local float DeltaTime;

	// End:0x0B
	if(bFluidBeenHurt)
	{
		return;
	}
	// End:0x176
	if(__NFUN_181__(Damage, float(0)))
	{
		// End:0x23
		if(bHurtEntry)
		{
			return;
		}
		bHurtEntry = true;
		keepdist = 65536.0000000;
		// End:0x12E
		foreach __NFUN_310__(Class'BaseFX.Fluid', Victims, CollisionRadius, Location)
		{
			gtrail = GasTrail(Victims);
			DoCollide = false;
			// End:0xDA
			if(__NFUN_119__(gtrail, none))
			{
				DoCollide = ThickLineCylinderCollide(gtrail.Location, SuperSpriteEmitter(gtrail.Emitters[0]).LineEnd, gtrail.UseColRadius, gtrail.UseColRadius, Location, UseColRad, UseColRad);				
			}
			else
			{
				DoCollide = true;
			}
			// End:0x12D
			if(DoCollide)
			{
				currdist = __NFUN_225__(__NFUN_216__(Victims.Location, Location));
				// End:0x12D
				if(__NFUN_176__(currdist, keepdist))
				{
					keepdist = currdist;
					KeepFluid = Victims;
				}
			}			
		}		
		// End:0x16E
		if(__NFUN_130__(__NFUN_119__(KeepFluid, none), KeepFluid.CheckSmallFireHit(int(__NFUN_171__(DeltaTime, Damage)), UseColRad, Location)))
		{
			bFluidBeenHurt = true;
		}
		bHurtEntry = false;
	}
	return;
}

Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FluidTrail.SetAblaze'
function SetAblaze()
{
	local @NULL StartPos;

	// End:0x245
	if(__NFUN_130__(__NFUN_129__(bOnFire), bCanBeDamaged))
	{
		bOnFire = true;
		// End:0xAC
		if(__NFUN_178__(__NFUN_225__(__NFUN_216__(StartPos, Location)), __NFUN_225__(__NFUN_216__(StartPos, LastEndPoint))))
		{
			StartPos = Location;
			EndPos = LastEndPoint;
			bGoingToEnd = true;
			// End:0xA9
			if(NewStart)
			{
				// End:0x9D
				if(__NFUN_119__(Next, none))
				{
					// End:0x9A
					if(__NFUN_129__(Next.bOnFire))
					{
						Next.SetAblaze(StartPos, false);
					}					
				}
				else
				{
					FindBestNext(StartPos, true);
				}
			}			
		}
		else
		{
			StartPos = LastEndPoint;
			EndPos = Location;
			bGoingToEnd = false;
			// End:0x116
			if(NewStart)
			{
				// End:0x10A
				if(__NFUN_119__(Prev, none))
				{
					// End:0x107
					if(__NFUN_129__(Prev.bOnFire))
					{
						Prev.SetAblaze(StartPos, false);
					}					
				}
				else
				{
					FindBestNext(StartPos, true);
				}
			}
		}
		v1 = __NFUN_216__(EndPos, StartPos);
		newdist = __NFUN_225__(v1);
		fsf = __NFUN_278__(StarterClass,,, StartPos);
		fsf.Instigator = Instigator;
		fsf.Velocity = __NFUN_213__(fsf.velmag, __NFUN_226__(v1));
		fsf.SetLifeSpan(__NFUN_172__(newdist, fsf.velmag));
		fsf.SpawnClass = FireClass;
		fsf.GasSource = self;
		fsf.bGoingToEnd = bGoingToEnd;
		fs = FireStreak(fsf.SpawnStreak());
		fs.FitToNormal(SpriteEmitter(Emitters[0]).ProjectionNormal);
		fs.CalcStartupNeeds(newdist);
		// End:0x245
		if(__NFUN_129__(bBeingLit))
		{
			MarkBeingLit();
		}
	}
	return;
}

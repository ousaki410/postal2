Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FluidDripFeeder.SetAblaze'
function SetAblaze()
{
	local @NULL StartPos;

	// End:0x1E3
	if(__NFUN_130__(__NFUN_129__(bOnFire), bCanBeDamaged))
	{
		// End:0x97
		if(__NFUN_178__(__NFUN_225__(__NFUN_216__(StartPos, Location)), __NFUN_225__(__NFUN_216__(StartPos, NewSpawnPoint))))
		{
			StartPos = Location;
			EndPos = NewSpawnPoint;
			bGoingToEnd = false;
			// End:0x94
			if(NewStart)
			{
				// End:0x94
				if(__NFUN_130__(__NFUN_119__(Prev, none), __NFUN_129__(Prev.bOnFire)))
				{
					Prev.SetAblaze(StartPos, false);
				}
			}			
		}
		else
		{
			StartPos = NewSpawnPoint;
			EndPos = Location;
			bGoingToEnd = true;
			// End:0xF4
			if(NewStart)
			{
				// End:0xF4
				if(__NFUN_130__(__NFUN_119__(Next, none), __NFUN_129__(Next.bOnFire)))
				{
					Next.SetAblaze(StartPos, false);
				}
			}
		}
		v1 = __NFUN_216__(EndPos, StartPos);
		fsf = __NFUN_278__(StarterClass,,, StartPos);
		fsf.Instigator = Instigator;
		fsf.Emitters[0].Texture = Texture'nathans.Skins.firegroup3';
		fsf.Velocity = __NFUN_213__(fsf.velmag, __NFUN_226__(v1));
		fsf.SetLifeSpan(__NFUN_172__(__NFUN_225__(v1), fsf.velmag));
		fsf.SpawnClass = none;
		fsf.GasSource = self;
		fsf.bGoingToEnd = bGoingToEnd;
		MyFire = fsf;
		bOnFire = true;
	}
	return;
}

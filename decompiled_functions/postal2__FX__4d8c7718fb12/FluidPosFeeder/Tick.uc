Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FluidPosFeeder.Tick'
simulated function Tick()
{
	local float DeltaTime;

	// End:0x243
	if(__NFUN_155__(int(Level.NetMode), int(NM_Client)))
	{
		// End:0x5F
		if(__NFUN_130__(__NFUN_129__(bInfiniteQuantity), __NFUN_177__(Quantity, float(0))))
		{
			__NFUN_185__(Quantity, __NFUN_171__(QuantityPerHit, DeltaTime));
			// End:0x5F
			if(__NFUN_176__(Quantity, float(0)))
			{
				ToggleFlow(0.0000000, false);
			}
		}
		__NFUN_184__(EmitTime, DeltaTime);
		J0x6B:

		// End:0xCC [Loop If]
		if(__NFUN_177__(EmitTime, SpawnDripTime))
		{
			__NFUN_166__(LastArcIndex);
			// End:0x9B
			if(__NFUN_150__(LastArcIndex, 0))
			{
				LastArcIndex = __NFUN_147__(ArcPos.Length, 1);
			}
			ArcPos[LastArcIndex] = CollisionStart;
			ArcVel[LastArcIndex] = CollisionVelocity;
			__NFUN_185__(EmitTime, SpawnDripTime);
			// [Loop Continue]
			goto J0x6B;
		}
		i = 0;
		J0xD3:

		// End:0x130 [Loop If]
		if(__NFUN_150__(i, ArcPos.Length))
		{
			__NFUN_223__(ArcVel[i], __NFUN_213__(DeltaTime, Emitters[0].Acceleration));
			__NFUN_223__(ArcPos[i], __NFUN_213__(DeltaTime, ArcVel[i]));
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0xD3;
		}
		j = LastArcIndex;
		// End:0x155
		if(__NFUN_119__(FSplash, none))
		{
			FSplash.TurnOffSplash();
		}
		// End:0x215
		if(__NFUN_129__(FeederTrace(CollisionStart, ArcPos[j], CollisionVelocity, DeltaTime, j)))
		{
			i = 0;
			J0x186:

			// End:0x212 [Loop If]
			if(__NFUN_150__(i, __NFUN_147__(ArcPos.Length, 1)))
			{
				k = __NFUN_146__(j, 1);
				// End:0x1BE
				if(__NFUN_154__(k, ArcPos.Length))
				{
					k = 0;
				}
				// End:0x1FD
				if(FeederTrace(ArcPos[j], ArcPos[k], ArcVel[j], DeltaTime, j))
				{
					tracehit = true;
					// [Explicit Break]
					goto J0x212;
				}
				j = k;
				__NFUN_165__(i);
				// [Loop Continue]
				goto J0x186;
			}
			J0x212:
			
		}
		else
		{
			LastHitPos = ArcPos[j];
		}
		// End:0x243
		if(__NFUN_242__(tracehit, false))
		{
			LastHitPos = ArcPos[k];
		}
	}
	return;
}

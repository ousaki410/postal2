Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.MonsterBitchController.SpewLavaChunks'
function SpewLavaChunks()
{
	local int i;

	NumChunks = int(__NFUN_174__(float(__NFUN_167__(int(__NFUN_175__(LavaDiveProjectileCount.Max, LavaDiveProjectileCount.Min)))), LavaDiveProjectileCount.Min));
	i = 0;
	J0x37:

	// End:0x1B0 [Loop If]
	if(__NFUN_150__(i, NumChunks))
	{
		RandV = __NFUN_252__();
		// End:0x74
		if(__NFUN_154__(i, 0))
		{
			RandV = __NFUN_216__(Origin, Dude.Location);
		}
		RandV.Z = 0.0000000;
		SpawnPoint = __NFUN_215__(Origin, __NFUN_212__(RandV, LavaSpewRadius));
		__NFUN_184__(SpawnPoint.Z, LavaSpewZOffset);
		rock = __NFUN_278__(LavaDiveProjectileClass, Pawn,, SpawnPoint);
		// End:0x1A6
		if(__NFUN_119__(rock, none))
		{
			TossDir = Rotator(RandV);
			// End:0x116
			if(__NFUN_130__(__NFUN_151__(i, 0), __NFUN_150__(i, 3)))
			{
				__NFUN_161__(TossDir.Yaw, int(__NFUN_171__(__NFUN_175__(__NFUN_195__(), 0.5000000), 1024.0000000)));
			}
			// End:0x148
			if(bIsOnUpperLevel)
			{
				rock.TossZ = __NFUN_174__(ROCK_SPEW_TOSSZ_UPPER, __NFUN_171__(__NFUN_175__(__NFUN_195__(), 0.5000000), LavaSpewRandFactor));				
			}
			else
			{
				rock.TossZ = __NFUN_174__(ROCK_SPEW_TOSSZ_LOWER, __NFUN_171__(__NFUN_175__(__NFUN_195__(), 0.5000000), LavaSpewRandFactor));
			}
			rock.Velocity = rock.GetThrownVelocity(Pawn, TossDir, __NFUN_174__(0.9500000, __NFUN_172__(__NFUN_195__(), 10.0000000)));
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x37;
	}
	// End:0x275
	if(__NFUN_119__(LavaSplashEmitterClass, none))
	{
		SpawnPoint = MyPawn.Location;
		__NFUN_184__(SpawnPoint.Z, LavaSpewZOffset);
		splash = __NFUN_278__(LavaSplashEmitterClass,,, SpawnPoint);
		dlog(__NFUN_168__(__NFUN_168__(__NFUN_168__("LAVA EMITTER spawned", string(splash)), "playing"), string(LavaSplashSound)));
		// End:0x275
		if(__NFUN_130__(__NFUN_119__(LavaSplashSound, none), __NFUN_119__(splash, none)))
		{
			splash.__NFUN_264__(LavaSplashSound,, MyPawn.TransientSoundVolume,, MyPawn.TransientSoundRadius);
		}
	}
	return;
}

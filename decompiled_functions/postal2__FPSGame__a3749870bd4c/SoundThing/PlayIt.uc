Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.SoundThing.PlayIt'
function PlayIt()
{
	local float TimeUntilNext;

	// End:0x22
	if(bRunning)
	{
		// End:0x1F
		if(__NFUN_119__(ThisAmbientSound, none))
		{
			AmbientSound = ThisAmbientSound;
		}		
	}
	else
	{
		AmbientSound = none;
	}
	// End:0x139
	if(__NFUN_132__(__NFUN_154__(int(Settings.PerSound.RandomMode), int(0)), bFirstTime))
	{
		// End:0xCD
		if(__NFUN_151__(Settings.Sounds.Length, 0))
		{
			// End:0x94
			if(bPickRandomSound)
			{
				SoundIndex = __NFUN_167__(Settings.Sounds.Length);
				TheSound = Settings.Sounds[SoundIndex];				
			}
			else
			{
				TheSound = Settings.Sounds[SoundIndex];
				__NFUN_165__(SoundIndex);
				// End:0xCD
				if(__NFUN_153__(SoundIndex, Settings.Sounds.Length))
				{
					SoundIndex = 0;
				}
			}
		}
		DelayAfterSound = PickFloat(Settings.PerSound.DelayAfterSound);
		Pitch = PickFloat(Settings.PerSound.PitchRange);
		Radius = PickFloat(Settings.PerSound.RadiusRange);
		Volume = PickFloat(Settings.PerSound.VolumeRange);
	}
	__NFUN_264__(TheSound,, Volume, false, Radius, Pitch, Settings.General.bAttenuate);
	// End:0x183
	if(__NFUN_154__(int(Settings.General.RepeatMode), int(1)))
	{
		__NFUN_166__(RepeatCount);
	}
	// End:0x1E4
	if(__NFUN_130__(bRunning, __NFUN_132__(__NFUN_151__(RepeatCount, 0), __NFUN_154__(int(Settings.General.RepeatMode), int(0)))))
	{
		TimeUntilNext = __NFUN_174__(__NFUN_174__(__NFUN_172__(GetSoundDuration(TheSound), Pitch), DelayAfterSound), DelayBetweenRepeats);
		__NFUN_280__(TimeUntilNext, false);
	}
	bFirstTime = false;
	return;
}

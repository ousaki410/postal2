// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/RevSkr01.u

// obj decompile RevSkr01.BigwormAttakActor.PostNetBeginPlay

simulated event PostNetBeginPlay()
{
	local @NULL Vh;

	// End:0x20E
	if(__NFUN_119__(Victim, none))
	{
		__NFUN_264__(Attaksounds[__NFUN_167__(2)],, float(SoundVolume),, SoundRadius, float(SoundPitch));
		// End:0x130
		if(__NFUN_154__(attakmode, 0))
		{
			__NFUN_259__(AttakAnim1, 1.0000000);
			__NFUN_278__(SandSplash,,, Location);
			// End:0xD3
			if(__NFUN_155__(int(Victim.Physics), int(11)))
			{
				Victim.TakeDamage(10000000, none, vect(0.0000000, 0.0000000, 0.0000000), vect(0.0000000, 0.0000000, 0.0000000), none);
				Victim.KAddImpulse(vect(0.0000000, 0.0000000, 200000.0000000), Victim.Location);
				__NFUN_280__(0.6000000, false);				
			}
			else
			{
				// End:0x12C
				foreach __NFUN_310__(Class'Engine.KActor', Vh, 500.0000000, Victim.Location)
				{
					// End:0x12B
					if(__NFUN_119__(Vh, none))
					{
						Vh.KAddImpulse(vect(0.0000000, 0.0000000, 200000.0000000), Victim.Location);
					}					
				}				
			}			
		}
		else
		{
			// End:0x20E
			if(__NFUN_154__(attakmode, 1))
			{
				__NFUN_259__(AttakAnim2, 1.0000000);
				__NFUN_278__(SandSplash,,, Location);
				// End:0x1AC
				if(__NFUN_155__(int(Victim.Physics), int(11)))
				{
					Victim.TakeDamage(10000000, none, vect(0.0000000, 0.0000000, 0.0000000), vect(0.0000000, 0.0000000, 0.0000000), none);
					__NFUN_280__(1.0000000, false);					
				}
				else
				{
					// End:0x20D
					foreach __NFUN_310__(Class'Engine.KActor', Vh, 500.0000000, Victim.Location)
					{
						// End:0x20C
						if(__NFUN_119__(Vh, none))
						{
							Vh.KAddImpulse(__NFUN_276__(vect(100000.0000000, 0.0000000, 100000.0000000), Rotation), Victim.Location);
						}						
					}					
				}
			}
		}
	}
	return;
}

// obj decompile RevSkr01.BigwormAttakActor.TakeDamage

function TakeDamage()
{
	local int Damage;

	// End:0x88
	if(__NFUN_151__(Damage, 20))
	{
		__NFUN_162__(Health, Damage);
		// End:0x47
		if(__NFUN_152__(Health, 0))
		{
			__NFUN_278__(wormsexplosion,,, Location);
			__NFUN_162__(WC.chanse, 7);
			__NFUN_279__();
		}
		__NFUN_264__(explodesounds[__NFUN_167__(2)],, float(SoundVolume),, SoundRadius, float(SoundPitch));
		super.TakeDamage(Damage, instigatedBy, HitLocation, Momentum, DamageType);
	}
	return;
}

// obj decompile RevSkr01.BigwormAttakActor.Timer

simulated function Timer()
{
	Victim.ChunkUp(0);
	Victim.__NFUN_279__();
	return;
}

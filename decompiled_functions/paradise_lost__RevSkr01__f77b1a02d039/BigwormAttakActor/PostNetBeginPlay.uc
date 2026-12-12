Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:229 Names Offset:64 Exports Count:111 Exports Offset:21970 Imports Count:92 Imports Offset:21161
GUID:D0390EC149925878BD90B2ADAE8E6858
Generations Count:1
Performing command: 'obj decompile RevSkr01.BigwormAttakActor.PostNetBeginPlay'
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

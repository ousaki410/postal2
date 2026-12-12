Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.ShellLookAndFeel.PlayThisLocalSound'
simulated function PlayThisLocalSound()
{
	local @NULL W;

	// End:0xF9
	if(__NFUN_130__(__NFUN_130__(W.Root.UseLookAndFeelSounds(), __NFUN_119__(UseSound, none)), __NFUN_181__(UseVolume, 0.0000000)))
	{
		__NFUN_165__(NextSoundSlot);
		// End:0x56
		if(__NFUN_154__(NextSoundSlot, 0))
		{
			Slot = 0;			
		}
		else
		{
			// End:0x6C
			if(__NFUN_154__(NextSoundSlot, 1))
			{
				Slot = 1;				
			}
			else
			{
				// End:0x83
				if(__NFUN_154__(NextSoundSlot, 2))
				{
					Slot = 2;					
				}
				else
				{
					// End:0x9A
					if(__NFUN_154__(NextSoundSlot, 3))
					{
						Slot = 3;						
					}
					else
					{
						// End:0xB1
						if(__NFUN_154__(NextSoundSlot, 4))
						{
							Slot = 5;							
						}
						else
						{
							// End:0xD0
							if(__NFUN_153__(NextSoundSlot, 5))
							{
								Slot = 6;
								NextSoundSlot = -1;
							}
						}
					}
				}
			}
		}
		W.GetSoundActor().__NFUN_264__(UseSound, Slot, UseVolume,,,, false);
	}
	return;
}

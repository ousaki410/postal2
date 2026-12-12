Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1334 Names Offset:64 Exports Count:1313 Exports Offset:230623 Imports Count:422 Imports Offset:226841
GUID:01D2E5AD449C698CC8F428BCC8627B0E
Generations Count:1
Performing command: 'obj decompile MultiGame.TeamIntro.DoPlaySound'
function DoPlaySound()
{
	local @NULL Snd;

	__NFUN_165__(NextSoundSlot);
	// End:0x1D
	if(__NFUN_154__(NextSoundSlot, 0))
	{
		Slot = 0;		
	}
	else
	{
		// End:0x33
		if(__NFUN_154__(NextSoundSlot, 1))
		{
			Slot = 1;			
		}
		else
		{
			// End:0x4A
			if(__NFUN_154__(NextSoundSlot, 2))
			{
				Slot = 2;				
			}
			else
			{
				// End:0x61
				if(__NFUN_154__(NextSoundSlot, 3))
				{
					Slot = 3;					
				}
				else
				{
					// End:0x78
					if(__NFUN_154__(NextSoundSlot, 4))
					{
						Slot = 5;						
					}
					else
					{
						// End:0x97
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
	PlayerController(Owner).__NFUN_264__(Snd, Slot, 1.0000000);
	return;
}

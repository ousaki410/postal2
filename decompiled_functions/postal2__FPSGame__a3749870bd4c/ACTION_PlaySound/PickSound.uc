Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.ACTION_PlaySound.PickSound'
function PickSound()
{
	// End:0x1A
	if(__NFUN_154__(SoundList.Length, 0))
	{
		UseSound = Sound;		
	}
	else
	{
		// End:0x3A
		if(bRandomizeSounds)
		{
			UseSound = SoundList[__NFUN_167__(SoundList.Length)];			
		}
		else
		{
			UseSound = SoundList[SoundIndex];
			__NFUN_165__(SoundIndex);
			// End:0x69
			if(__NFUN_153__(SoundIndex, SoundList.Length))
			{
				SoundIndex = 0;
			}
		}
	}
	// End:0x7F
	if(__NFUN_114__(UseSound, none))
	{
		UseSound = Sound;
	}
	return;
}

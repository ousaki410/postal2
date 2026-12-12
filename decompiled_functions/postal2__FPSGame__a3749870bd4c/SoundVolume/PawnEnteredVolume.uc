Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.SoundVolume.PawnEnteredVolume'
event PawnEnteredVolume()
{
	local @NULL Other;

	super.PawnEnteredVolume(Other);
	// End:0xD4
	if(Other.Controller.bIsPlayer)
	{
		i = 0;
		J0x2D:

		// End:0xD4 [Loop If]
		if(__NFUN_150__(i, Sounds.Length))
		{
			SoundActors[i] = __NFUN_278__(Class'FPSGame.SoundActor',,, Other.Location);
			Other.AttachToBone(SoundActors[i], 'MALE01');
			SoundActors[i].SetRelativeLocation(Sounds[i].RelativeLocation);
			SoundActors[i].AmbientSound = Sounds[i].Sound;
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x2D;
		}
	}
	return;
}

Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:359 Names Offset:64 Exports Count:332 Exports Offset:147519 Imports Count:165 Imports Offset:146058
GUID:6F89197A4565C3B294270EACF71B771B
Generations Count:1
Performing command: 'obj decompile PostalArcade.ACTION_SayList.InitActionFor'
function InitActionFor()
{
	local @NULL C;

	// End:0x1A
	if(bRandomizeSayList)
	{
		SoundListIndx = __NFUN_167__(SoundList.Length);		
	}
	else
	{
		__NFUN_165__(SoundListIndx);
		// End:0x38
		if(__NFUN_153__(SoundListIndx, SoundList.Length))
		{
			SoundListIndx = 0;
		}
	}
	pp = PersonPawn(C.GetSoundSource());
	// End:0x182
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(pp, none), __NFUN_119__(pp.myHead, none)), __NFUN_119__(SoundList[SoundListIndx], none)))
	{
		pp.__NFUN_264__(SoundList[SoundListIndx], 3, Volume, false, Radius, pp.VoicePitch);
		Duration = __NFUN_172__(pp.GetSoundDuration(SoundList[SoundListIndx]), pp.VoicePitch);
		// End:0xFF
		if(__NFUN_129__(bAllowRepeats))
		{
			SoundList.Remove(SoundListIndx, 1);
		}
		// End:0x12D
		if(bYell)
		{
			Head(pp.myHead).yell(Duration);			
		}
		else
		{
			Head(pp.myHead).Talk(Duration);
		}
		// End:0x182
		if(bWaitUntilFinished)
		{
			C.CurrentAction = self;
			C.__NFUN_280__(Duration, false);
			bWait = true;
		}
	}
	return bWait;
	return;
}

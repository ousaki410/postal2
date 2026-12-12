Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.ACTION_Say.InitActionFor'
function InitActionFor()
{
	local @NULL C;

	pp = PersonPawn(C.GetSoundSource());
	// End:0x126
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(pp, none), __NFUN_119__(pp.myHead, none)), __NFUN_119__(Sound, none)))
	{
		pp.__NFUN_264__(Sound, 3, Volume, bYell, Radius, pp.VoicePitch);
		Duration = __NFUN_172__(pp.GetSoundDuration(Sound), pp.VoicePitch);
		// End:0xD1
		if(bYell)
		{
			Head(pp.myHead).yell(Duration);			
		}
		else
		{
			Head(pp.myHead).Talk(Duration);
		}
		// End:0x126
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

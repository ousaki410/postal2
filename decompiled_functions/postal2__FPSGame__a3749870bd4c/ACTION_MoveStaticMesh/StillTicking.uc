Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.ACTION_MoveStaticMesh.StillTicking'
function StillTicking()
{
	local @NULL C;

	// End:0x16
	if(__NFUN_114__(MSMA, none))
	{
		GetMSMA(C);
	}
	__NFUN_184__(ElapsedTime, DeltaTime);
	J0x22:

	bStartNext = false;
	// End:0x119
	if(__NFUN_179__(ElapsedTime, Keys[KeyNum].StartTime))
	{
		// End:0x90
		if(__NFUN_176__(ElapsedTime, Keys[KeyNum].EndTime))
		{
			CurrentPercent = __NFUN_172__(__NFUN_175__(ElapsedTime, Keys[KeyNum].StartTime), Keys[KeyNum].Duration);			
		}
		else
		{
			CurrentPercent = 1.0000000;
			bStartNext = true;
		}
		MSMA.__NFUN_3970__(0);
		MSMA.__NFUN_267__(__NFUN_215__(MSMA.Location, __NFUN_212__(Keys[KeyNum].RelativeLocation, CurrentPercent)));
		MSMA.__NFUN_299__(__NFUN_316__(MSMA.Rotation, __NFUN_287__(Keys[KeyNum].RelativeRotation, CurrentPercent)));
	}
	// End:0x141
	if(bStartNext)
	{
		__NFUN_165__(KeyNum);
		// End:0x141
		if(__NFUN_154__(KeyNum, Keys.Length))
		{
			bFinished = true;
		}
	}
	// End:0x22
	if(!(__NFUN_132__(__NFUN_129__(bStartNext), bFinished)))
		goto J0x22;
	// End:0x18D
	if(__NFUN_130__(bFinished, bRestoreOriginalInfoAtEnd))
	{
		MSMA.__NFUN_267__(OriginalLoc);
		MSMA.__NFUN_299__(OriginalRot);
	}
	return __NFUN_129__(bFinished);
	return;
}

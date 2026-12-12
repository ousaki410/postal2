Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.ACTION_MoveStaticMesh.InitActionFor'
function InitActionFor()
{
	local @NULL C;

	GetMSMA(C);
	// End:0x136
	if(__NFUN_130__(__NFUN_119__(MSMA, none), __NFUN_129__(MSMA.bDeleteMe)))
	{
		KeyNum = 0;
		// End:0x64
		if(bRestoreOriginalInfoAtEnd)
		{
			OriginalLoc = MSMA.Location;
			OriginalRot = MSMA.Rotation;
		}
		MSMA.__NFUN_262__(false, false, false);
		MSMA.bCollideWorld = false;
		TotalTime = 0.0000000;
		i = 0;
		J0x96:

		// End:0x105 [Loop If]
		if(__NFUN_150__(i, Keys.Length))
		{
			Keys[i].StartTime = __NFUN_174__(TotalTime, Keys[i].DelayFromPrevKey);
			__NFUN_184__(TotalTime, Keys[i].Duration);
			Keys[i].EndTime = TotalTime;
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x96;
		}
		// End:0x136
		if(__NFUN_177__(TotalTime, 0.0000000))
		{
			C.CurrentAction = self;
			C.__NFUN_280__(TotalTime, false);
		}
	}
	return __NFUN_177__(TotalTime, 0.0000000);
	return;
}

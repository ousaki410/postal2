Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.SplitMover.KeyFrameReached'
event KeyFrameReached()
{
	local byte OldKeyNum;

	OldKeyNum = PrevKeyNum;
	PrevKeyNum = KeyNum;
	PhysAlpha = 0.0000000;
	__NFUN_166__(ClientUpdate);
	// End:0x6A
	if(__NFUN_130__(__NFUN_151__(int(KeyNum), int(KeyUseMin)), __NFUN_150__(int(KeyNum), int(OldKeyNum))))
	{
		InterpolateTo(byte(__NFUN_147__(int(KeyNum), 1)), MoveTime);		
	}
	else
	{
		// End:0xAF
		if(__NFUN_130__(__NFUN_150__(int(KeyNum), __NFUN_147__(int(KeyUseMax), 1)), __NFUN_151__(int(KeyNum), int(OldKeyNum))))
		{
			InterpolateTo(byte(__NFUN_146__(int(KeyNum), 1)), MoveTime);			
		}
		else
		{
			AmbientSound = none;
			// End:0xF2
			if(__NFUN_130__(__NFUN_154__(ClientUpdate, 0), __NFUN_155__(int(Level.NetMode), int(NM_Client))))
			{
				RealPosition = Location;
				RealRotation = Rotation;
			}
		}
	}
	return;
}

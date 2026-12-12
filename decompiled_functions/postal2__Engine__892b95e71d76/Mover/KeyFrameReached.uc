Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Mover.KeyFrameReached'
event KeyFrameReached()
{
	local byte OldKeyNum;

	OldKeyNum = PrevKeyNum;
	PrevKeyNum = KeyNum;
	PhysAlpha = 0.0000000;
	__NFUN_166__(ClientUpdate);
	// End:0x64
	if(__NFUN_130__(__NFUN_151__(int(KeyNum), 0), __NFUN_150__(int(KeyNum), int(OldKeyNum))))
	{
		InterpolateTo(byte(__NFUN_147__(int(KeyNum), 1)), MoveTime);		
	}
	else
	{
		// End:0xA9
		if(__NFUN_130__(__NFUN_150__(int(KeyNum), __NFUN_147__(int(NumKeys), 1)), __NFUN_151__(int(KeyNum), int(OldKeyNum))))
		{
			InterpolateTo(byte(__NFUN_146__(int(KeyNum), 1)), MoveTime);			
		}
		else
		{
			AmbientSound = none;
			// End:0xEC
			if(__NFUN_130__(__NFUN_154__(ClientUpdate, 0), __NFUN_155__(int(Level.NetMode), int(NM_Client))))
			{
				RealPosition = Location;
				RealRotation = Rotation;
			}
		}
	}
	return;
}

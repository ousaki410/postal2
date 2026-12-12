Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1368 Names Offset:64 Exports Count:902 Exports Offset:265383 Imports Count:682 Imports Offset:259328
GUID:5D239C30454734A0B97F0CB0DFF18C97
Generations Count:1
Performing command: 'obj decompile AWPStuff.MoverSuper.ConstantLoop.KeyFrameReached'
event KeyFrameReached()
{
	// End:0x63
	if(bOscillatingLoop)
	{
		// End:0x42
		if(__NFUN_132__(__NFUN_154__(int(KeyNum), 0), __NFUN_154__(int(KeyNum), __NFUN_147__(int(NumKeys), 1))))
		{
			__NFUN_159__(StepDirection, float(-1));
			MoverLooped();
		}
		__NFUN_135__(KeyNum, byte(StepDirection));
		InterpolateTo(KeyNum, MoveTime);		
	}
	else
	{
		InterpolateTo(byte(__NFUN_173__(float(byte(__NFUN_146__(int(KeyNum), 1))), float(NumKeys))), MoveTime);
		// End:0x9A
		if(__NFUN_154__(int(KeyNum), 0))
		{
			MoverLooped();
		}
	}
	return;
}

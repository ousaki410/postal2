Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.MonsterBitchEarlyCheck.Timer'
event Timer()
{
	local int i;

	// End:0x96
	if(__NFUN_151__(DelayedHitActor.Length, 0))
	{
		i = 0;
		J0x13:

		// End:0x8E [Loop If]
		if(__NFUN_150__(i, DelayedHitActor.Length))
		{
			// End:0x84
			if(__NFUN_130__(__NFUN_119__(DelayedHitActor[i], none), __NFUN_129__(DelayedHitActor[i].bDeleteMe)))
			{
				Owner.Touch(DelayedHitActor[i]);
				DelayedHitActor[i].Touch(Owner);
			}
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x13;
		}
		DelayedHitActor.Length = 0;
	}
	return;
}

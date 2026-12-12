Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.GaryGhostController.TimerFinished'
function TimerFinished()
{
	local name ID;

	switch(ID)
	{
		// End:0x18
		case 'IdleThink':
			IdleThink();
			// End:0x5C
			break;
		// End:0x29
		case 'WanderThink':
			WanderThink();
			// End:0x5C
			break;
		// End:0x48
		case 'FadeOutEarly':
			// End:0x45
			if(__NFUN_129__(__NFUN_281__('FadeOut')))
			{
				__NFUN_113__('FadeOut');
			}
			// End:0x5C
			break;
		// End:0x59
		case 'IdleSound':
			PlayIdleSound();
			// End:0x5C
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}

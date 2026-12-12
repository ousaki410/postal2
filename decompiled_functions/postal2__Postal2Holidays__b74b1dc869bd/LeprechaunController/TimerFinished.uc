Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.LeprechaunController.TimerFinished'
function TimerFinished()
{
	local name ID;

	switch(ID)
	{
		// End:0x18
		case 'IdleThink':
			IdleThink();
			// End:0x6D
			break;
		// End:0x29
		case 'WanderThink':
			WanderThink();
			// End:0x6D
			break;
		// End:0x3A
		case 'RunThink':
			RunToPotOfGoldThink();
			// End:0x6D
			break;
		// End:0x4B
		case 'RunTaunt':
			PlayTauntSound();
			// End:0x6D
			break;
		// End:0x6A
		case 'PauseTauntTimer':
			bPlayingPainSound = false;
			SetTimerPauseByID('RunTaunt', false);
			// End:0x6D
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}

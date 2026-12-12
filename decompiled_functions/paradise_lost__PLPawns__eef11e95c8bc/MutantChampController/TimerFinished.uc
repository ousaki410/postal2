Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.MutantChampController.TimerFinished'
function TimerFinished()
{
	local name ID;

	switch(ID)
	{
		// End:0x18
		case 'FindPostalDude':
			FindPostalDude();
			// End:0x7A
			break;
		// End:0x2B
		case 'EnableFireball':
			bCanUseFireball = true;
			// End:0x7A
			break;
		// End:0x3E
		case 'EnableFlamethrower':
			bCanUseFlamethrower = true;
			// End:0x7A
			break;
		// End:0x51
		case 'EnableNapalmPiss':
			bCanUseNapalmPiss = true;
			// End:0x7A
			break;
		// End:0x64
		case 'EnableFlail':
			bCanUseFlail = true;
			// End:0x7A
			break;
		// End:0x77
		case 'EnableStomp':
			bCanUseStomp = true;
			// End:0x7A
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}

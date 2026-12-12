Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.LabMonkeyController.TimerFinished'
function TimerFinished()
{
	local name ID;

	switch(ID)
	{
		// End:0x1A
		case 'AllowPistolRefire':
			bCanFirePistol = true;
			// End:0x45
			break;
		// End:0x2B
		case 'PlayIdleSound':
			PlayIdleSound();
			// End:0x45
			break;
		// End:0x42
		case 'UnpauseIdleSoundTimer':
			SetTimerPauseByID('PlayIdleSound', false);
			// End:0x45
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}

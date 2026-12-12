Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2310 Names Offset:64 Exports Count:1316 Exports Offset:431068 Imports Count:953 Imports Offset:422504
GUID:0CF5F0CE449FB538E19E01A0D676A120
Generations Count:1
Performing command: 'obj decompile PLGame.MountedWeaponPawnController.TimerFinished'
function TimerFinished()
{
	local name ID;

	switch(ID)
	{
		// End:0x1E
		case 'GetPlayerPawn':
			Enemy = GetPlayer();
			// End:0x32
			break;
		// End:0x2F
		case 'DecideNextMove':
			DecideNextMove();
			// End:0x32
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}

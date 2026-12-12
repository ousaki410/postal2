Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2310 Names Offset:64 Exports Count:1316 Exports Offset:431068 Imports Count:953 Imports Offset:422504
GUID:0CF5F0CE449FB538E19E01A0D676A120
Generations Count:1
Performing command: 'obj decompile PLGame.MountedWeaponPawnController.UpdateStrafeDelta'
function UpdateStrafeDelta()
{
	OldStrafeLoc = NewStrafeLoc;
	NewStrafeLoc = Pawn.Location;
	StrafeDelta = __NFUN_225__(__NFUN_216__(NewStrafeLoc, OldStrafeLoc));
	bOldStrafing = bNewStrafing;
	bNewStrafing = __NFUN_177__(StrafeDelta, float(0));
	// End:0xA0
	if(__NFUN_243__(bOldStrafing, bNewStrafing))
	{
		// End:0x87
		if(bNewStrafing)
		{
			MountedWeaponPawn.LoopIfNeeded('Minigun_Idle', 1.0000000);			
		}
		else
		{
			MountedWeaponPawn.LoopIfNeeded('Minigun_Idle', 1.0000000);
		}
	}
	return;
}

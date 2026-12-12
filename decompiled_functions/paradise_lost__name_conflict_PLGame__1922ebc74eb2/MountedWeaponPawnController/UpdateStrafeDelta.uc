Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2109 Names Offset:64 Exports Count:961 Exports Offset:312745 Imports Count:874 Imports Offset:304892
GUID:3E7D40B949F5872DF3822F818FEC0F3F
Generations Count:1
Performing command: 'obj decompile (name_conflict)_PLGame.MountedWeaponPawnController.UpdateStrafeDelta'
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

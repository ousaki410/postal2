Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.MapScreen.PreShowTrail'
function PreShowTrail()
{
	local @NULL PlayerLoc;

	bDrawTrail = false;
	PlayerLoc = GetPlayer().GetMapLocation();
	PlayerYaw = GetPlayer().GetMapDirection();
	// End:0x4F
	if(__NFUN_154__(TrailCount, 0))
	{
		AddToTrail(PlayerLoc, PlayerYaw);
	}
	TrailSaveHead.Loc = Trail[TrailHead].Loc;
	TrailSaveHead.Yaw = Trail[TrailHead].Yaw;
	Trail[TrailHead].Loc = PlayerLoc;
	Trail[TrailHead].Yaw = PlayerYaw;
	return;
}

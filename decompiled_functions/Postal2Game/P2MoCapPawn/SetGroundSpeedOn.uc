Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2MoCapPawn.SetGroundSpeedOn'
function SetGroundSpeedOn()
{
	local byte NewST;

	i = 0;
	J0x07:

	// End:0x86 [Loop If]
	if(__NFUN_150__(i, SurfaceTypeTensions.Length))
	{
		// End:0x7C
		if(__NFUN_154__(int(SurfaceTypeTensions[i].SurfaceType), int(NewST)))
		{
			GroundSpeedMax = __NFUN_171__(__NFUN_171__(default.GroundSpeed, GroundSpeedMult), SurfaceTypeTensions[i].GroundSpeedMult);
			GroundSpeed = GroundSpeedMax;
			WalkFriction = SurfaceTypeTensions[i].GroundFriction;
			return;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	GroundSpeedMax = __NFUN_171__(default.GroundSpeed, GroundSpeedMult);
	GroundSpeed = GroundSpeedMax;
	WalkFriction = default.WalkFriction;
	return;
}

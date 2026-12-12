Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.GrenadeExplosion.CheckForHitType'
function CheckForHitType()
{
	local @NULL Other;

	// End:0x19
	if(__NFUN_119__(Pawn(Other), none))
	{
		ClientMakeBlood();		
	}
	else
	{
		endpt = Location;
		__NFUN_185__(endpt.Z, CollisionRadius);
		// End:0x4B
		if(__NFUN_548__(endpt, Location))
		{
			ClientMakeAir();
		}
	}
	return;
}

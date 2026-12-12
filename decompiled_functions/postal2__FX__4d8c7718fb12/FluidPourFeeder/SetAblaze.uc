Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FluidPourFeeder.SetAblaze'
function SetAblaze()
{
	local @NULL StartPos;

	// End:0x117
	if(__NFUN_130__(__NFUN_129__(bOnFire), bCanBeDamaged))
	{
		StartPos = LastHitPos;
		EndPos = Location;
		// End:0x62
		if(__NFUN_130__(__NFUN_119__(Next, none), __NFUN_129__(Next.bOnFire)))
		{
			Next.SetAblaze(StartPos, false);
		}
		v1 = __NFUN_216__(EndPos, StartPos);
		fsf = __NFUN_278__(Class'FX.FireStarterFeeder',,, StartPos);
		fsf.Instigator = Instigator;
		fsf.ArcIndex = i;
		fsf.Velocity = __NFUN_213__(float(fsf.900), __NFUN_226__(v1));
		fsf.SpawnClass = none;
		fsf.GasSource = self;
		fsf.bGoingToEnd = bGoingToEnd;
		bOnFire = true;
	}
	return;
}

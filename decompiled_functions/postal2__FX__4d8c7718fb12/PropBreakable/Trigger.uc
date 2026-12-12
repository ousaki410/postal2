Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.PropBreakable.Trigger'
function Trigger()
{
	local @NULL Other;

	super(Actor).Trigger(Other, EventInstigator);
	TempF = __NFUN_172__(CollisionRadius, float(2));
	HitLocation.X = __NFUN_174__(Location.X, __NFUN_175__(__NFUN_171__(CollisionRadius, __NFUN_195__()), TempF));
	HitLocation.Y = __NFUN_174__(Location.Y, __NFUN_175__(__NFUN_171__(CollisionRadius, __NFUN_195__()), TempF));
	HitLocation.Z = Location.Z;
	Instigator = EventInstigator;
	BlowThisUp(1, HitLocation, Momentum);
	return;
	return;
}

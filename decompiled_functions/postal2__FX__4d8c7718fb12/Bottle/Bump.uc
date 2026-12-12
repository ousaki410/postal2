Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.Bottle.Bump'
function Bump()
{
	local @NULL Other;

	projbumper = Projectile(Other);
	// End:0x67
	if(__NFUN_119__(projbumper, none))
	{
		Damage = int(__NFUN_172__(__NFUN_225__(projbumper.Velocity), float(10)));
		TakeDamage(Damage, none, Location, __NFUN_211__(__NFUN_214__(projbumper.Velocity, float(4))), Class'BaseFX.KickingDamage');
		return;
	}
	return;
}

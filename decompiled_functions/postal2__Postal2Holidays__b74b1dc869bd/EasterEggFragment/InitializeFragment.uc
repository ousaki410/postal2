Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.EasterEggFragment.InitializeFragment'
function InitializeFragment()
{
	local @NULL FragmentMesh;

	SetStaticMesh(FragmentMesh);
	Skins[0] = FragmentSkin;
	__NFUN_3970__(2);
	Velocity.X = __NFUN_175__(__NFUN_171__(__NFUN_195__(), BreakVelocity), __NFUN_171__(__NFUN_195__(), BreakVelocity));
	Velocity.Y = __NFUN_175__(__NFUN_171__(__NFUN_195__(), BreakVelocity), __NFUN_171__(__NFUN_195__(), BreakVelocity));
	Velocity.Z = BreakVelocity;
	LifeSpan = FragmentLifespan;
	return;
}

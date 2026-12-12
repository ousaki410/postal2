Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:419 Names Offset:64 Exports Count:241 Exports Offset:71915 Imports Count:134 Imports Offset:70757
GUID:9D588C1345378DD43ECD38BEEB3320DA
Generations Count:1
Performing command: 'obj decompile AWEffects.FootFireBurn.Touch'
function Touch()
{
	local @NULL Other;

	// End:0x5C
	if(__NFUN_130__(__NFUN_119__(Other, Owner), __NFUN_129__(bDestroying)))
	{
		Other.TakeDamage(int(Dam), Pawn(Owner), Other.Location, vect(0.0000000, 0.0000000, 1.0000000), mydam);
	}
	return;
}

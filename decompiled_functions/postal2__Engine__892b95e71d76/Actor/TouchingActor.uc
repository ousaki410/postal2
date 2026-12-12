Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Actor.TouchingActor'
final simulated function TouchingActor()
{
	local @NULL A;

	Dir = __NFUN_216__(Location, A.Location);
	// End:0x43
	if(__NFUN_177__(__NFUN_186__(Dir.Z), __NFUN_174__(CollisionHeight, A.CollisionHeight)))
	{
		return false;
	}
	Dir.Z = 0.0000000;
	return __NFUN_178__(__NFUN_225__(Dir), __NFUN_174__(CollisionRadius, A.CollisionRadius));
	return;
}

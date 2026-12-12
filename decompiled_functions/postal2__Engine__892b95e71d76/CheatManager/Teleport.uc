Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.CheatManager.Teleport'
exec function Teleport()
{
	local @NULL HitActor;

	HitActor = Outer.__NFUN_277__(HitLocation, HitNormal, __NFUN_215__(Outer.ViewTarget.Location, __NFUN_213__(float(10000), Vector(Outer.Rotation))), Outer.ViewTarget.Location, true);
	// End:0xAC
	if(__NFUN_114__(HitActor, none))
	{
		HitLocation = __NFUN_215__(Outer.ViewTarget.Location, __NFUN_213__(float(10000), Vector(Outer.Rotation)));		
	}
	else
	{
		HitLocation = __NFUN_215__(HitLocation, __NFUN_213__(Outer.ViewTarget.CollisionRadius, HitNormal));
	}
	Outer.ViewTarget.__NFUN_267__(HitLocation);
	return;
}

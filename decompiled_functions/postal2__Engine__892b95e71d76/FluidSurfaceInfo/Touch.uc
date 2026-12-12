Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.FluidSurfaceInfo.Touch'
function Touch()
{
	local @NULL Other;

	super(Actor).Touch(Other);
	// End:0x22
	if(__NFUN_242__(Other.bDisturbFluidSurface, false))
	{
		return;
	}
	touchLocation = Other.Location;
	touchLocation.Z = Location.Z;
	Pling(touchLocation, TouchStrength, Other.CollisionRadius);
	// End:0xAE
	if(__NFUN_119__(ShootEffect, none))
	{
		// End:0x9F
		if(OrientTouchEffect)
		{
			__NFUN_278__(TouchEffect, self,, touchLocation, Rotator(Other.Velocity));			
		}
		else
		{
			__NFUN_278__(TouchEffect, self,, touchLocation);
		}
	}
	return;
}

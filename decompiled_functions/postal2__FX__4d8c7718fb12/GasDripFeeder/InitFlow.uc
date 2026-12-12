Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.GasDripFeeder.InitFlow'
function InitFlow()
{
	local @NULL newhit;

	endpt = Location;
	__NFUN_185__(endpt.Z, float(3000));
	// End:0xC9
	if(__NFUN_119__(__NFUN_277__(newhit, newnormal, endpt, Location, false), none))
	{
		DistToGround = __NFUN_225__(__NFUN_216__(newhit, Location));
		// End:0x67
		if(__NFUN_119__(FSplash, none))
		{
			FSplash.__NFUN_279__();
		}
		// End:0x87
		if(__NFUN_176__(DistToGround, float(250)))
		{
			FSplash = __NFUN_278__(Class'FX.GasSplashEmitterSmall', self);			
		}
		else
		{
			// End:0xAA
			if(__NFUN_176__(DistToGround, float(1000)))
			{
				FSplash = __NFUN_278__(Class'FX.GasSplashEmitterMed', self);				
			}
			else
			{
				FSplash = __NFUN_278__(Class'FX.GasSplashEmitterLarge', self);
			}
		}
		FSplash.EnableSpawnAll(false);
	}
	super(FluidPosFeeder).InitFlow();
	return;
}

Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FluidPuddle.TraceNearEdge'
function TraceNearEdge()
{
	local float RadiusAddition;

	// End:0x51
	if(__NFUN_114__(__NFUN_277__(newhit, newnormal, EndPos, StartPos, false), none))
	{
		IsLeaking = true;
		ForceDripMake = true;
		newhit = StartPos;
		newhit.Z = Location.Z;		
	}
	else
	{
		Dist = __NFUN_175__(Location.Z, newhit.Z);
		// End:0xC6
		if(__NFUN_176__(Dist, __NFUN_169__(0.1000000)))
		{
			Dir = __NFUN_216__(newhit, Location);
			Dir.Z = 0.0000000;
			Dir = __NFUN_226__(Dir);
			__NFUN_267__(__NFUN_216__(Location, __NFUN_213__(RadiusAddition, Dir)));			
		}
		else
		{
			// End:0x10B
			if(__NFUN_177__(Dist, 0.1000000))
			{
				IsLeaking = true;
				// End:0x10B
				if(__NFUN_177__(Dist, float(30)))
				{
					newhit.Z = Location.Z;
					ForceDripMake = true;					
				}
			}
		}
	}
	// End:0x2AB
	if(__NFUN_130__(IsLeaking, __NFUN_114__(Next, none)))
	{
		// End:0x18D
		if(__NFUN_130__(__NFUN_129__(ForceDripMake), __NFUN_119__(TrailStarterClass, none)))
		{
			FStarter = __NFUN_278__(TrailStarterClass, self,, newhit);
			FStarter.SetFluidType(MyType);
			FFlowTrail = FluidFlowTrail(FStarter.StartFirstTrail(newnormal, __NFUN_216__(EndPos, StartPos)));
		}
		// End:0x290
		if(__NFUN_114__(FFlowTrail, none))
		{
			// End:0x1CB
			if(__NFUN_119__(FStarter, none))
			{
				// End:0x1C4
				if(__NFUN_242__(FStarter.bDeleteMe, false))
				{
					FStarter.__NFUN_279__();
				}
				FStarter = none;
			}
			Dir = __NFUN_226__(__NFUN_216__(newhit, Location));
			FDrip = __NFUN_278__(DripFeederClass,,, newhit);
			FDrip.SetFluidType(MyType);
			FDrip.__NFUN_267__(__NFUN_215__(FDrip.Location, __NFUN_213__(float(5), Dir)));
			FDrip.InitFlow();
			FDrip.SetDir(__NFUN_215__(FDrip.Location, __NFUN_213__(float(5), Dir)), Dir, 15.0000000);
			FDrip.Prev = self;
			Next = FDrip;			
		}
		else
		{
			FFlowTrail.Prev = self;
			Next = FFlowTrail;
		}
	}
	return;
}

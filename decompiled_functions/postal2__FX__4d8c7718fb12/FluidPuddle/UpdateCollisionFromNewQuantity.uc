Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FluidPuddle.UpdateCollisionFromNewQuantity'
function UpdateCollisionFromNewQuantity()
{
	local float MoreQ;

	InputFeeder = FluidFeeder(InputFluid);
	// End:0x8A
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(RippleClass, none), __NFUN_119__(InputFeeder, none)), InputFeeder.bAllowPuddleRipples), __NFUN_132__(__NFUN_114__(Ripples, none), __NFUN_254__(Ripples.__NFUN_284__(), 'FinishingUp'))))
	{
		Ripples = __NFUN_278__(RippleClass, self,, Location);
		Ripples.SetFluidType(MyType);
	}
	// End:0xB3
	if(__NFUN_119__(Ripples, none))
	{
		Ripples.Reposition(InputPoint, Location, UseColRadius);
	}
	// End:0xC4
	if(__NFUN_179__(UseColRadius, RadMax))
	{
		return;
	}
	// End:0x271
	if(__NFUN_129__(IsLeaking))
	{
		RadiusAddition = __NFUN_171__(MoreQ, __NFUN_174__(__NFUN_172__(__NFUN_175__(RadMax, UseColRadius), RadMax), 0.2000000));
		__NFUN_184__(UseColRadius, RadiusAddition);
		// End:0x11C
		if(__NFUN_177__(UseColRadius, RadMax))
		{
			UseColRadius = RadMax;
		}
		__NFUN_283__(UseColRadius, CollisionHeight);
		useangle = CollisionAngle;
		CheckRad = UseColRadius;
		StartPos.Z = __NFUN_174__(Location.Z, float(10));
		EndPos.Z = __NFUN_175__(Location.Z, float(1000));
		i = 0;
		J0x17F:

		// End:0x23D [Loop If]
		if(__NFUN_130__(__NFUN_150__(i, 4), __NFUN_129__(IsLeaking)))
		{
			StartPos.X = __NFUN_174__(Location.X, __NFUN_171__(CheckRad, __NFUN_188__(useangle)));
			StartPos.Y = __NFUN_174__(Location.Y, __NFUN_171__(CheckRad, __NFUN_187__(useangle)));
			EndPos.X = StartPos.X;
			EndPos.Y = StartPos.Y;
			TraceNearEdge(RadiusAddition, StartPos, EndPos);
			__NFUN_184__(useangle, __NFUN_171__(float(90), 0.0174600));
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x17F;
		}
		__NFUN_184__(CollisionAngle, __NFUN_171__(float(10), 0.0174600));
		// End:0x26A
		if(__NFUN_179__(CollisionAngle, 6.2800002))
		{
			__NFUN_185__(CollisionAngle, 6.2800002);
		}
		__NFUN_113__('WaitingToDie');
	}
	return;
}

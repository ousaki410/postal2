Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Teleporter.SpecialHandling'
function SpecialHandling()
{
	local @NULL Other;

	// End:0xF3
	if(__NFUN_130__(__NFUN_130__(bEnabled, __NFUN_119__(Teleporter(Other.Controller.RouteCache[1]), none)), __NFUN_124__(string(Other.Controller.RouteCache[1].Tag), URL)))
	{
		// End:0xF1
		if(__NFUN_176__(__NFUN_186__(__NFUN_175__(Location.Z, Other.Location.Z)), __NFUN_174__(CollisionHeight, Other.CollisionHeight)))
		{
			Dist2D = __NFUN_216__(Location, Other.Location);
			Dist2D.Z = 0.0000000;
			// End:0xF1
			if(__NFUN_176__(__NFUN_225__(Dist2D), __NFUN_174__(CollisionRadius, Other.CollisionRadius)))
			{
				Touch(Other);
			}
		}
		return self;
	}
	// End:0x111
	if(__NFUN_114__(TriggerActor, none))
	{
		FindTriggerActor();
		// End:0x111
		if(__NFUN_114__(TriggerActor, none))
		{
			return none;
		}
	}
	// End:0x169
	if(__NFUN_130__(__NFUN_119__(TriggerActor2, none), __NFUN_176__(__NFUN_225__(__NFUN_216__(TriggerActor2.Location, Other.Location)), __NFUN_225__(__NFUN_216__(TriggerActor.Location, Other.Location)))))
	{
		return TriggerActor2;
	}
	return TriggerActor;
	return;
}

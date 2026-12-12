Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2TriggerVolume.SpecialHandling'
function SpecialHandling()
{
	local @NULL Other;

	// End:0x18
	if(__NFUN_130__(bTriggerOnceOnly, __NFUN_129__(bCollideActors)))
	{
		return none;
	}
	// End:0x40
	if(__NFUN_130__(__NFUN_154__(int(TriggerType), int(5)), __NFUN_129__(Other.IsHumanControlled())))
	{
		return none;
	}
	// End:0x68
	if(__NFUN_130__(__NFUN_154__(int(TriggerType), int(0)), __NFUN_129__(Other.IsPlayerPawn())))
	{
		return none;
	}
	// End:0xF2
	if(__NFUN_129__(bInitiallyActive))
	{
		// End:0x84
		if(__NFUN_114__(TriggerActor, none))
		{
			FindTriggerActor();
		}
		// End:0x91
		if(__NFUN_114__(TriggerActor, none))
		{
			return none;
		}
		// End:0xEC
		if(__NFUN_130__(__NFUN_119__(TriggerActor2, none), __NFUN_176__(__NFUN_225__(__NFUN_216__(TriggerActor2.Location, Other.Location)), __NFUN_225__(__NFUN_216__(TriggerActor.Location, Other.Location)))))
		{
			return TriggerActor2;			
		}
		else
		{
			return TriggerActor;
		}
	}
	// End:0x113
	if(__NFUN_154__(int(TriggerType), int(4)))
	{
		return Other.ShootSpecial(self);
	}
	// End:0x14F
	if(IsRelevant(Other))
	{
		// End:0x14C
		foreach __NFUN_307__(Class'Engine.Actor', A)
		{
			// End:0x14B
			if(__NFUN_114__(A, Other))
			{
				Touch(Other);
			}			
		}		
		return self;
	}
	return self;
	return;
}

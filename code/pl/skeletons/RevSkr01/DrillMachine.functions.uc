// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/RevSkr01.u

// obj decompile RevSkr01.DrillMachine.Tick

function Tick()
{
	local float DeltaTime;

	super.Tick(DeltaTime);
	// End:0x73
	if(__NFUN_130__(__NFUN_130__(Drilling, __NFUN_176__(Drate, DMaxRate)), __NFUN_177__(Level.TimeSeconds, __NFUN_174__(DlastTime, 0.1000000))))
	{
		__NFUN_184__(Drate, 0.0500000);
		__NFUN_260__('Drilling', Drate);
		DlastTime = Level.TimeSeconds;
	}
	// End:0xE6
	if(Drilling)
	{
		// End:0xE5
		foreach __NFUN_310__(Class'Engine.Actor', A, CollisionRadius)
		{
			// End:0xE4
			if(__NFUN_130__(__NFUN_119__(A, none), __NFUN_119__(Pawn(A), none)))
			{
				A.TakeDamage(10, Instigator, A.Location, vect(0.0000000, 0.0000000, 0.0000000), Class'Engine.Crushed');
			}			
		}		
	}
	return;
}

// obj decompile RevSkr01.DrillMachine.Trigger

function Trigger()
{
	local @NULL Other;

	Drilling = true;
	return;
}

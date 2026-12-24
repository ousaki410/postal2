// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLBase.u

// obj decompile PLBase.NowServingBoard.PostBeginPlay

event PostBeginPlay()
{
	SetValue(StartingNumber);
	super.PostBeginPlay();
	UpdateTimer();
	return;
}

// obj decompile PLBase.NowServingBoard.SetValue

function SetValue()
{
	local int NewValue;

	super.SetValue(NewValue);
	// End:0x2B
	if(__NFUN_255__(Event, 'None'))
	{
		TriggerEvent(Event, self, Instigator);
	}
	i = 0;
	J0x32:

	// End:0x9E [Loop If]
	if(__NFUN_150__(i, NumberEvents.Length))
	{
		// End:0x94
		if(__NFUN_130__(__NFUN_154__(NumberEvents[i].TriggerNumber, NewValue), __NFUN_255__(NumberEvents[i].TriggerEvent, 'None')))
		{
			TriggerEvent(NumberEvents[i].TriggerEvent, self, Instigator);
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x32;
	}
	return;
}

// obj decompile PLBase.NowServingBoard.Timer

event Timer()
{
	// End:0x75
	if(__NFUN_130__(bTimerStarted, __NFUN_150__(GetValue(), DudeNumber)))
	{
		// End:0x42
		if(__NFUN_119__(TickSound, none))
		{
			__NFUN_264__(TickSound,,,,, __NFUN_174__(0.9600000, __NFUN_171__(__NFUN_195__(), 0.0800000)));
		}
		SetValue(__NFUN_146__(GetValue(), 1));
		// End:0x6C
		if(__NFUN_153__(GetValue(), DudeNumber))
		{
			bTimerStarted = false;			
		}
		else
		{
			UpdateTimer();
		}		
	}
	else
	{
		UpdateTimer();
	}
	return;
}

// obj decompile PLBase.NowServingBoard.Touch

event Touch()
{
	local @NULL Other;

	super(Actor).Touch(Other);
	// End:0x7C
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(Pawn(Other), none), __NFUN_119__(Pawn(Other).Controller, none)), __NFUN_119__(PlayerController(Pawn(Other).Controller), none)))
	{
		DudeWaiting = Pawn(Other);
		Instigator = Pawn(Other);
		UpdateTimer();
	}
	return;
}

// obj decompile PLBase.NowServingBoard.UnTouch

event UnTouch()
{
	local @NULL Other;

	super(Actor).UnTouch(Other);
	// End:0x63
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(Pawn(Other), none), __NFUN_119__(Pawn(Other).Controller, none)), __NFUN_119__(PlayerController(Pawn(Other).Controller), none)))
	{
		DudeWaiting = none;
		UpdateTimer();
	}
	return;
}

// obj decompile PLBase.NowServingBoard.UpdateTimer

function UpdateTimer()
{
	// End:0x58
	if(__NFUN_130__(__NFUN_119__(DudeWaiting, none), __NFUN_119__(DudeWaiting.FindInventoryType(RequiredInventoryClass), none)))
	{
		bTimerStarted = true;
		__NFUN_280__(__NFUN_171__(TimeBetweenTicks, __NFUN_175__(__NFUN_174__(float(1), __NFUN_171__(__NFUN_171__(__NFUN_195__(), TimeVariance), float(2))), TimeVariance)), false);		
	}
	else
	{
		bTimerStarted = false;
		__NFUN_280__(1.0000000, false);
	}
	return;
}

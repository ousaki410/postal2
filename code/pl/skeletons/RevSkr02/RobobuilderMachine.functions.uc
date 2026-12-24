// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/RevSkr02.u

// obj decompile RevSkr02.RobobuilderMachine.Timer

function Timer()
{
	// End:0x141
	if(__NFUN_119__(CorpActor, none))
	{
		// End:0x21
		if(__NFUN_154__(BuildMode, 0))
		{
			__NFUN_259__('HandsAdd');			
		}
		else
		{
			// End:0x37
			if(__NFUN_154__(BuildMode, 1))
			{
				__NFUN_259__('HeadAdd');				
			}
			else
			{
				// End:0x4B
				if(__NFUN_154__(BuildMode, 2))
				{
					__NFUN_259__('WhellAdd');
				}
			}
		}
		StopAnimating();
		DetachFromBone(CorpActor);
		CorpActor.__NFUN_267__(__NFUN_215__(Location, ResultLocation));
		CorpActor.AttachmentH = __NFUN_278__(Class'FPSGame.Prop',,, CorpActor.Location, CorpActor.Rotation);
		CorpActor.AttachmentH.__NFUN_262__(false, false, false);
		CorpActor.AttachmentH.SetDrawType(8);
		// End:0x120
		if(__NFUN_154__(BuildMode, 0))
		{
			CorpActor.AttachmentH.SetStaticMesh(SM1);
			CorpActor.AttachmentH.__NFUN_298__(CorpActor);			
		}
		else
		{
			// End:0x12E
			if(__NFUN_154__(BuildMode, 1))
			{				
			}
			else
			{
				// End:0x13A
				if(__NFUN_154__(BuildMode, 2))
				{
				}
			}
		}
		CorpActor = none;
	}
	return;
}

// obj decompile RevSkr02.RobobuilderMachine.Trigger

function Trigger()
{
	local @NULL Other;

	// End:0xAB
	if(__NFUN_119__(FactoryGarbage(Other), none))
	{
		CorpActor = FactoryGarbage(Other);
		// End:0x49
		if(__NFUN_119__(CorpActor.AttachmentH, none))
		{
			CorpActor.AttachmentH.__NFUN_279__();
		}
		AttachToBone(CorpActor, CorpActor.AttachAliasH);
		// End:0x78
		if(__NFUN_154__(BuildMode, 0))
		{
			__NFUN_259__('HandsAdd');			
		}
		else
		{
			// End:0x8E
			if(__NFUN_154__(BuildMode, 1))
			{
				__NFUN_259__('HeadAdd');				
			}
			else
			{
				// End:0xA2
				if(__NFUN_154__(BuildMode, 2))
				{
					__NFUN_259__('WhellAdd');
				}
			}
		}
		__NFUN_280__(BuildTime, false);
	}
	return;
}

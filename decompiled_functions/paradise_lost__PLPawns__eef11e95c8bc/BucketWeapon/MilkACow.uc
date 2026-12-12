Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.BucketWeapon.MilkACow'
function MilkACow()
{
	local float DeltaTime;

	// End:0x60
	if(__NFUN_114__(MilkingCow, none))
	{
		// End:0x5C
		foreach __NFUN_312__(Class'PLPawns.PLCowPawn', MilkingCow, 224.0000000, Instigator.Location)
		{
			// End:0x5B
			if(CanMilkCow(MilkingCow))
			{
				bCanMilk = true;
				MilkingCow.BeingMilkedBy(Instigator);
				// End:0x5C
				break;
			}			
		}				
	}
	else
	{
		// End:0x76
		if(CanMilkCow(MilkingCow))
		{
			bCanMilk = true;
		}
	}
	// End:0x9C
	if(__NFUN_130__(__NFUN_114__(MilkingCow, none), __NFUN_155__(HintStatus, 2)))
	{
		HintStatus = 1;
		UpdateHudHints();
	}
	// End:0x118
	if(bCanMilk)
	{
		PlayMilkingSound(DeltaTime);
		// End:0xF4
		if(__NFUN_176__(MilkingCow.CowMilk, DeltaTime))
		{
			__NFUN_184__(MilkMilked, MilkingCow.CowMilk);
			MilkingCow.CowMilk = 0.0000000;			
		}
		else
		{
			__NFUN_184__(MilkMilked, DeltaTime);
			__NFUN_185__(MilkingCow.CowMilk, DeltaTime);
		}		
	}
	else
	{
		// End:0x133
		if(__NFUN_119__(MilkingCow, none))
		{
			MilkingCow.BeingMilkedBy(none);
		}
		MilkingCow = none;
	}
	J0x13A:

	// End:0x209 [Loop If]
	if(__NFUN_179__(MilkMilked, 0.9900000))
	{
		AmmoType.AddAmmo(1);
		__NFUN_185__(MilkMilked, float(1));
		// End:0x1A6
		if(__NFUN_130__(__NFUN_153__(AmmoType.AmmoAmount, AmmoType.MaxAmmo), __NFUN_255__(Event, 'None')))
		{
			TriggerEvent(Event, self, Instigator);
		}
		// End:0x206
		if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_181__(SecondaryMilkRequired, float(0)), __NFUN_255__(SecondaryEvent, 'None')), __NFUN_129__(bSecondaryEventTriggered)), __NFUN_179__(float(AmmoType.AmmoAmount), SecondaryMilkRequired)))
		{
			bSecondaryEventTriggered = true;
			TriggerEvent(SecondaryEvent, self, Instigator);
		}
		// [Loop Continue]
		goto J0x13A;
	}
	return;
}

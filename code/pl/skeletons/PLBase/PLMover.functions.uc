// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLBase.u

// obj decompile PLBase.PLMover.AddRider

function AddRider()
{
	local @NULL Rider;

	// End:0x0D
	if(__NFUN_114__(Rider, none))
	{
		return;
	}
	Riders.Insert(Riders.Length, 1);
	Riders[__NFUN_147__(Riders.Length, 1)] = Rider;
	BindOffset = __NFUN_147__(Riders.Length, 1);
	BindOffset = __NFUN_251__(BindOffset, 0, __NFUN_147__(RiderBindOffsets.Length, 1));
	BindLocation = __NFUN_215__(Location, Class'Postal2Extras.P2EMath'.static.GetOffset(Rotation, RiderBindOffsets[BindOffset]));
	return;
}

// obj decompile PLBase.PLMover.GetPlayer

function GetPlayer()
{
	local @NULL ReturnValue;

	// End:0x49
	foreach __NFUN_313__(Class'Engine.Pawn', Player)
	{
		// End:0x48
		if(__NFUN_130__(__NFUN_119__(Player.Controller, none), Player.Controller.bIsPlayer))
		{			
			return Player;
		}		
	}	
	return none;
	return;
}

// obj decompile PLBase.PLMover.IsRider

function IsRider()
{
	local @NULL Rider;

	// End:0x0D
	if(__NFUN_114__(Rider, none))
	{
		return false;
	}
	i = 0;
	J0x14:

	// End:0x45 [Loop If]
	if(__NFUN_150__(i, Riders.Length))
	{
		// End:0x3B
		if(__NFUN_114__(Riders[i], Rider))
		{
			return true;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x14;
	}
	return false;
	return;
}

// obj decompile PLBase.PLMover.RemoveRider

function RemoveRider()
{
	local @NULL Rider;

	// End:0x0D
	if(__NFUN_114__(Rider, none))
	{
		return;
	}
	i = 0;
	J0x14:

	// End:0x4F [Loop If]
	if(__NFUN_150__(i, Riders.Length))
	{
		// End:0x45
		if(__NFUN_114__(Riders[i], Rider))
		{
			Riders.Remove(i, 1);
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x14;
	}
	return;
}

// obj decompile PLBase.PLMover.Tick

function Tick()
{
	local float DeltaTime;

	i = 0;
	J0x07:

	// End:0x7B [Loop If]
	if(__NFUN_150__(i, Riders.Length))
	{
		BindOffset = __NFUN_251__(i, 0, __NFUN_147__(RiderBindOffsets.Length, 1));
		BindLocation = __NFUN_215__(Location, Class'Postal2Extras.P2EMath'.static.GetOffset(Rotation, RiderBindOffsets[BindOffset]));
		Riders[i].__NFUN_267__(BindLocation);
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	return;
}

// obj decompile PLBase.PLMover.Trigger

function Trigger()
{
	local @NULL Other;

	Player = GetPlayer();
	// End:0x2A
	if(__NFUN_129__(IsRider(Player)))
	{
		AddRider(Player);		
	}
	else
	{
		RemoveRider(Player);
	}
	return;
}

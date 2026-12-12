Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.MutantChampController.UpdateSizeInterpolation'
function UpdateSizeInterpolation()
{
	local float DeltaTime;

	InterpSizeTime = __NFUN_244__(__NFUN_174__(InterpSizeTime, DeltaTime), InterpSizeEndTime);
	switch(ShrinkInterpStyle)
	{
		// End:0x3A
		case 0:
			InterpPct = __NFUN_172__(InterpSizeTime, InterpSizeEndTime);
			// End:0xFB
			break;
		// End:0x61
		case 1:
			InterpPct = Class'Postal2Extras.P2EMath'.static.SineEaseIn(InterpSizeTime, InterpSizeEndTime);
			// End:0xFB
			break;
		// End:0x88
		case 2:
			InterpPct = Class'Postal2Extras.P2EMath'.static.SineEaseOut(InterpSizeTime, InterpSizeEndTime);
			// End:0xFB
			break;
		// End:0xC0
		case 3:
			InterpPct = Class'Postal2Extras.P2EMath'.static.FInterpEaseIn(0.0000000, 1.0000000, __NFUN_172__(InterpSizeTime, InterpSizeEndTime), InterpSpeedExponent);
			// End:0xFB
			break;
		// End:0xF8
		case 4:
			InterpPct = Class'Postal2Extras.P2EMath'.static.FInterpEaseOut(0.0000000, 1.0000000, __NFUN_172__(InterpSizeTime, InterpSizeEndTime), InterpSpeedExponent);
			// End:0xFB
			break;
		// End:0xFFFF
		default:
			break;
	}
	Pawn.PrePivot.Z = GetShrinkZPivot(InterpPct);
	Pawn.SetDrawScale(GetShrinkScale(InterpPct));
	UpdateCollisionBoltonSize(InterpPct);
	// End:0x191
	if(__NFUN_180__(InterpSizeTime, InterpSizeEndTime))
	{
		bInterpSize = false;
		// End:0x168
		if(__NFUN_129__(IsAtFinalCureStage()))
		{
			__NFUN_165__(CurrentStage);
		}
		// End:0x191
		if(IsAtFinalCureStage())
		{
			DestroyCollisionBoltons();
			TriggerEvent(Pawn.Event, self, PostalDude);
		}
	}
	return;
}

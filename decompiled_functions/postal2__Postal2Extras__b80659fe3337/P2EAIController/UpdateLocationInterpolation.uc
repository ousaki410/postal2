Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:991 Names Offset:64 Exports Count:1029 Exports Offset:253596 Imports Count:348 Imports Offset:250515
GUID:0AFCB55D4A6AEA1DD7124CBFA233A405
Generations Count:1
Performing command: 'obj decompile Postal2Extras.P2EAIController.UpdateLocationInterpolation'
function UpdateLocationInterpolation()
{
	local float DeltaTime;

	InterpLocTime = __NFUN_244__(__NFUN_174__(InterpLocTime, DeltaTime), InterpLocEndTime);
	switch(InterpLocStyle)
	{
		// End:0x3A
		case 0:
			InterpPct = __NFUN_172__(InterpLocTime, InterpLocEndTime);
			// End:0xFB
			break;
		// End:0x61
		case 1:
			InterpPct = Class'Postal2Extras.P2EMath'.static.SineEaseIn(InterpLocTime, InterpLocEndTime);
			// End:0xFB
			break;
		// End:0x88
		case 2:
			InterpPct = Class'Postal2Extras.P2EMath'.static.SineEaseOut(InterpLocTime, InterpLocEndTime);
			// End:0xFB
			break;
		// End:0xC0
		case 3:
			InterpPct = Class'Postal2Extras.P2EMath'.static.FInterpEaseIn(0.0000000, 1.0000000, __NFUN_172__(InterpLocTime, InterpLocEndTime), InterpLocExponent);
			// End:0xFB
			break;
		// End:0xF8
		case 4:
			InterpPct = Class'Postal2Extras.P2EMath'.static.FInterpEaseOut(0.0000000, 1.0000000, __NFUN_172__(InterpLocTime, InterpLocEndTime), InterpLocExponent);
			// End:0xFB
			break;
		// End:0xFFFF
		default:
			break;
	}
	InterpLoc = __NFUN_215__(InterpLocStart, __NFUN_212__(__NFUN_216__(InterpLocEnd, InterpLocStart), InterpPct));
	__NFUN_184__(InterpLoc.Z, __NFUN_171__(__NFUN_187__(__NFUN_171__(InterpPct, 3.1415927)), InterpLocHeight));
	Pawn.__NFUN_267__(InterpLoc);
	// End:0x16A
	if(__NFUN_180__(InterpLocTime, InterpLocEndTime))
	{
		bInterpLoc = false;
		LocationInterpolationFinished();
	}
	return;
}

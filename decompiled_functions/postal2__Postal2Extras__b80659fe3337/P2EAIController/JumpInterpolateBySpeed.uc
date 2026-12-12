Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:991 Names Offset:64 Exports Count:1029 Exports Offset:253596 Imports Count:348 Imports Offset:250515
GUID:0AFCB55D4A6AEA1DD7124CBFA233A405
Generations Count:1
Performing command: 'obj decompile Postal2Extras.P2EAIController.JumpInterpolateBySpeed'
function JumpInterpolateBySpeed()
{
	local float speed;

	bInterpLoc = true;
	InterpLocTime = 0.0000000;
	InterpLocEndTime = __NFUN_244__(0.0100000, __NFUN_172__(__NFUN_225__(__NFUN_216__(Pawn.Location, Dest)), speed));
	InterpLocHeight = Height;
	InterpLocStart = Pawn.Location;
	InterpLocEnd = Dest;
	InterpLocStyle = Style;
	// End:0x8E
	if(__NFUN_180__(Exp, float(0)))
	{
		InterpLocExponent = 2.0000000;		
	}
	else
	{
		InterpLocExponent = Exp;
	}
	return;
}

Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.ObeseBitchController.SendPawnFlying'
function SendPawnFlying()
{
	local @NULL Other;

	// End:0x1B
	if(__NFUN_154__(int(Other.Physics), int(14)))
	{
		return;
	}
	OtherLocation = Other.Location;
	OtherLocation.Z = 0.0000000;
	PawnLocation = Pawn.Location;
	PawnLocation.Z = 0.0000000;
	OffGround = Other.Location;
	__NFUN_184__(OffGround.Z, float(32));
	FlyDir = __NFUN_226__(__NFUN_216__(OtherLocation, PawnLocation));
	VelocityPct = __NFUN_175__(1.0000000, __NFUN_172__(__NFUN_225__(__NFUN_216__(Other.Location, Pawn.Location)), Radius));
	// End:0x159
	if(__NFUN_154__(int(Other.Physics), int(1)))
	{
		Other.__NFUN_267__(OffGround);
		Other.__NFUN_3970__(2);
		Other.Velocity = __NFUN_212__(__NFUN_226__(__NFUN_216__(Other.Location, Pawn.Location)), FlyVelocity);
		Other.Velocity.Z = FlyVelocity;		
	}
	else
	{
		Other.__NFUN_3970__(2);
		__NFUN_223__(Other.Velocity, __NFUN_212__(__NFUN_212__(__NFUN_226__(__NFUN_216__(Other.Location, Pawn.Location)), FlyVelocity), VelocityPct));
		__NFUN_184__(Other.Velocity.Z, __NFUN_171__(FlyVelocity, VelocityPct));
	}
	return;
}

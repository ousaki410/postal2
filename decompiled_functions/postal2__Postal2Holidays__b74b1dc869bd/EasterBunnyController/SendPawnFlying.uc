Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.EasterBunnyController.SendPawnFlying'
function SendPawnFlying()
{
	local @NULL Other;

	// End:0x2D
	if(__NFUN_132__(__NFUN_154__(int(Other.Physics), int(14)), __NFUN_119__(EasterBunny(Other), none)))
	{
		return;
	}
	OtherLocation = Other.Location;
	OtherLocation.Z = 0.0000000;
	PawnLocation = Pawn.Location;
	PawnLocation.Z = 0.0000000;
	FlyDir = __NFUN_226__(__NFUN_216__(OtherLocation, PawnLocation));
	Other.__NFUN_3970__(2);
	Other.Velocity = __NFUN_212__(__NFUN_226__(__NFUN_216__(Other.Location, Pawn.Location)), FlyVelocity);
	Other.Velocity.Z = FlyVelocity;
	return;
}

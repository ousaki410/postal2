Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2MoCapPawn.CheckBob'
function CheckBob()
{
	local float DeltaTime;

	// End:0x4B
	if(__NFUN_132__(__NFUN_114__(P2Player(Controller), none), __NFUN_129__(P2Player(Controller).bWeaponBob)))
	{
		bobtime = 0.0000000;
		WalkBob = vect(0.0000000, 0.0000000, 0.0000000);
		return;
	}
	Bob = __NFUN_246__(Bob, -0.0100000, 0.0100000);
	// End:0x1BB
	if(__NFUN_154__(int(Physics), int(1)))
	{
		Speed2D = __NFUN_225__(Velocity);
		// End:0xA3
		if(__NFUN_176__(Speed2D, float(10)))
		{
			__NFUN_184__(bobtime, __NFUN_171__(0.2000000, DeltaTime));			
		}
		else
		{
			__NFUN_184__(bobtime, __NFUN_171__(DeltaTime, __NFUN_174__(0.3000000, __NFUN_172__(__NFUN_171__(0.7000000, Speed2D), GroundSpeedMax))));
		}
		WalkBob = __NFUN_212__(__NFUN_212__(__NFUN_212__(Y, Bob), Speed2D), __NFUN_187__(__NFUN_171__(8.0000000, bobtime)));
		AppliedBob = __NFUN_171__(AppliedBob, __NFUN_175__(float(1), __NFUN_244__(1.0000000, __NFUN_171__(16.0000000, DeltaTime))));
		WalkBob.Z = AppliedBob;
		// End:0x171
		if(__NFUN_177__(Speed2D, float(10)))
		{
			WalkBob.Z = __NFUN_174__(WalkBob.Z, __NFUN_171__(__NFUN_171__(__NFUN_171__(0.7500000, Bob), Speed2D), __NFUN_187__(__NFUN_171__(16.0000000, bobtime))));
		}
		// End:0x1B8
		if(__NFUN_177__(LandBob, 0.0100000))
		{
			__NFUN_184__(AppliedBob, __NFUN_171__(__NFUN_244__(1.0000000, __NFUN_171__(16.0000000, DeltaTime)), LandBob));
			__NFUN_182__(LandBob, __NFUN_175__(float(1), __NFUN_171__(float(8), DeltaTime)));
		}		
	}
	else
	{
		// End:0x274
		if(__NFUN_154__(int(Physics), int(3)))
		{
			Speed2D = __NFUN_193__(__NFUN_174__(__NFUN_171__(Velocity.X, Velocity.X), __NFUN_171__(Velocity.Y, Velocity.Y)));
			WalkBob = __NFUN_212__(__NFUN_212__(__NFUN_212__(__NFUN_212__(Y, Bob), 0.5000000), Speed2D), __NFUN_187__(__NFUN_171__(4.0000000, Level.TimeSeconds)));
			WalkBob.Z = __NFUN_171__(__NFUN_171__(__NFUN_171__(Bob, 1.5000000), Speed2D), __NFUN_187__(__NFUN_171__(8.0000000, Level.TimeSeconds)));			
		}
		else
		{
			bobtime = 0.0000000;
			WalkBob = __NFUN_212__(WalkBob, __NFUN_175__(float(1), __NFUN_244__(1.0000000, __NFUN_171__(8.0000000, DeltaTime))));
		}
	}
	return;
}

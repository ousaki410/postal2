Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.AWPostalDude.TossEmptyWeapon'
function TossEmptyWeapon()
{
	local @NULL EmptyWeapon;

	// End:0x0D
	if(__NFUN_114__(EmptyWeapon, none))
	{
		return;
	}
	// End:0x54
	if(__NFUN_119__(P2Player(Controller), none))
	{
		P2Player(Controller).ClientMessage("Your empty weapon was tossed out.");
	}
	// End:0x9F
	if(__NFUN_132__(__NFUN_129__(EmptyWeapon.bCanThrow), __NFUN_130__(__NFUN_129__(EmptyWeapon.bCanThrowMP), __NFUN_129__(Level.Game.bIsSingleplayer))))
	{
		return;
	}
	TossVel = Vector(Rotation);
	TossVel = __NFUN_213__(__NFUN_171__(__NFUN_195__(), float(127)), __NFUN_226__(TossVel));
	__NFUN_184__(TossVel.Z, __NFUN_171__(__NFUN_195__(), float(255)));
	EmptyWeapon.Velocity = TossVel;
	__NFUN_229__(Rotation, X, Y, Z);
	EmptyWeapon.__NFUN_299__(Rotation);
	EmptyWeapon.DropFrom(__NFUN_215__(__NFUN_215__(Location, __NFUN_213__(__NFUN_171__(0.3000000, CollisionRadius), X)), __NFUN_213__(CollisionRadius, Z)));
	return;
}

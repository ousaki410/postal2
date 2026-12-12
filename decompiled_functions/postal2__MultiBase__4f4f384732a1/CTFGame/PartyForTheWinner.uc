Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.CTFGame.PartyForTheWinner'
function PartyForTheWinner()
{
	local @NULL Focus;

	// End:0x3F7
	if(__NFUN_119__(CTFBase(Focus), none))
	{
		// End:0x32
		foreach __NFUN_313__(Class'MultiBase.CTFFlag', checkflag)
		{
			checkflag.bHidden = true;			
		}		
		// End:0x55
		foreach __NFUN_313__(Class'MultiBase.CTFBase', checkbase)
		{
			checkbase.bHidden = true;			
		}		
		// End:0xFD
		foreach __NFUN_310__(Class'MultiBase.MpPawn', checkpawn, 100.0000000, Focus.Location)
		{
			checkpawn.bHidden = true;
			// End:0xC3
			if(__NFUN_119__(checkpawn.Weapon, none))
			{
				checkpawn.Weapon.__NFUN_279__();
				checkpawn.Weapon = none;
			}
			// End:0xFC
			if(__NFUN_119__(checkpawn.myHead, none))
			{
				checkpawn.myHead.__NFUN_279__();
				checkpawn.myHead = none;
			}			
		}		
		// End:0x133
		foreach __NFUN_310__(Class'Postal2Game.PeoplePart', checkpart, 100.0000000, Focus.Location)
		{
			checkpart.bHidden = true;			
		}		
		// End:0x15B
		if(__NFUN_123__(ExplosionClassName, ""))
		{
			ExplosionClass = Class<Actor>(DynamicLoadObject(ExplosionClassName, Class'Core.Class'));
		}
		girl1rot = Focus.Rotation;
		__NFUN_161__(girl1rot.Yaw, 16384);
		gloc1 = __NFUN_215__(__NFUN_215__(__NFUN_215__(Focus.Location, __NFUN_212__(Vector(girl1rot), float(-17))), __NFUN_212__(Vector(Focus.Rotation), float(10))), __NFUN_212__(Vector(Focus.Rotation), float(45)));
		girl2rot = girl1rot;
		__NFUN_162__(girl2rot.Yaw, 32768);
		gloc2 = __NFUN_215__(__NFUN_216__(__NFUN_215__(Focus.Location, __NFUN_212__(Vector(girl2rot), float(-17))), __NFUN_212__(Vector(Focus.Rotation), float(10))), __NFUN_212__(Vector(Focus.Rotation), float(45)));
		uptest = gloc1;
		downtest = gloc1;
		__NFUN_184__(uptest.Z, float(75));
		__NFUN_185__(downtest.Z, float(75));
		// End:0x2B7
		if(__NFUN_119__(__NFUN_277__(Loc, newnormal, downtest, uptest, false), none))
		{
			gloc1 = Loc;
			__NFUN_184__(gloc1.Z, float(75));
		}
		__NFUN_278__(CheerleaderClass1, EndGameFocus,, __NFUN_215__(gloc1, vect(0.0000000, 0.0000000, 0.0000000)), girl1rot);
		// End:0x310
		if(__NFUN_119__(ExplosionClass, none))
		{
			__NFUN_278__(ExplosionClass, EndGameFocus,, __NFUN_215__(gloc1, vect(0.0000000, 0.0000000, -50.0000000)), girl1rot);
		}
		uptest = gloc2;
		downtest = gloc2;
		__NFUN_184__(uptest.Z, float(75));
		__NFUN_185__(downtest.Z, float(75));
		// End:0x37F
		if(__NFUN_119__(__NFUN_277__(Loc, newnormal, downtest, uptest, false), none))
		{
			gloc2 = Loc;
			__NFUN_184__(gloc2.Z, float(75));
		}
		__NFUN_278__(CheerleaderClass2, EndGameFocus,, __NFUN_215__(gloc2, vect(0.0000000, 0.0000000, 0.0000000)), girl2rot);
		// End:0x3D8
		if(__NFUN_119__(ExplosionClass, none))
		{
			__NFUN_278__(ExplosionClass, EndGameFocus,, __NFUN_215__(gloc2, vect(0.0000000, 0.0000000, -50.0000000)), girl2rot);
		}
		__NFUN_278__(Class'MultiBase.CheerLeaderMusic', EndGameFocus,, Focus.Location);		
	}
	else
	{
		super(DeathMatch).PartyForTheWinner(Focus);
	}
	return;
}

Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.DeathMatch.PartyForTheWinner'
function PartyForTheWinner()
{
	local @NULL Focus;

	// End:0x443
	if(__NFUN_119__(Focus, none))
	{
		Rot = Focus.Rotation;
		// End:0x46
		if(__NFUN_123__(ExplosionClassName, ""))
		{
			ExplosionClass = Class<Actor>(DynamicLoadObject(ExplosionClassName, Class'Core.Class'));
		}
		bgirl1 = true;
		bgirl2 = true;
		__NFUN_161__(Rot.Yaw, 16384);
		endtest = __NFUN_215__(Focus.Location, __NFUN_212__(Vector(Rot), float(120)));
		// End:0xC9
		if(__NFUN_548__(Focus.Location, endtest))
		{
			gloc1 = __NFUN_215__(Focus.Location, __NFUN_212__(Vector(Rot), float(60)));			
		}
		else
		{
			bfail = true;
		}
		// End:0x156
		if(bfail)
		{
			Loc = __NFUN_215__(Focus.Location, __NFUN_212__(Vector(Focus.Rotation), float(160)));
			// End:0x14E
			if(__NFUN_548__(Focus.Location, Loc))
			{
				gloc1 = __NFUN_215__(Focus.Location, __NFUN_212__(Vector(Focus.Rotation), float(100)));				
			}
			else
			{
				bgirl1 = false;
			}
		}
		bfail = false;
		__NFUN_162__(Rot.Yaw, 32768);
		endtest = __NFUN_215__(Focus.Location, __NFUN_212__(Vector(Rot), float(120)));
		// End:0x1D1
		if(__NFUN_548__(Focus.Location, endtest))
		{
			gloc2 = __NFUN_215__(Focus.Location, __NFUN_212__(Vector(Rot), float(60)));			
		}
		else
		{
			bfail = true;
		}
		// End:0x271
		if(bfail)
		{
			Rot = Focus.Rotation;
			__NFUN_161__(Rot.Yaw, 32768);
			Loc = __NFUN_215__(Focus.Location, __NFUN_212__(Vector(Rot), float(120)));
			// End:0x269
			if(__NFUN_548__(Focus.Location, Loc))
			{
				gloc2 = __NFUN_215__(Focus.Location, __NFUN_212__(Vector(Rot), float(60)));				
			}
			else
			{
				bgirl2 = false;
			}
		}
		// End:0x35A
		if(bgirl1)
		{
			starttest = gloc1;
			endtest = gloc1;
			__NFUN_184__(starttest.Z, float(75));
			__NFUN_185__(endtest.Z, float(75));
			// End:0x2E9
			if(__NFUN_119__(__NFUN_277__(Loc, newnormal, endtest, starttest, false), none))
			{
				gloc1 = Loc;
				__NFUN_184__(gloc1.Z, float(75));
			}
			temp = __NFUN_278__(CheerleaderClass1, EndGameFocus,, __NFUN_215__(gloc1, vect(0.0000000, 0.0000000, 0.0000000)), Focus.Rotation);
			// End:0x35A
			if(__NFUN_119__(ExplosionClass, none))
			{
				__NFUN_278__(ExplosionClass, EndGameFocus,, __NFUN_215__(gloc1, vect(0.0000000, 0.0000000, -50.0000000)), Focus.Rotation);
			}
		}
		// End:0x443
		if(bgirl2)
		{
			starttest = gloc2;
			endtest = gloc2;
			__NFUN_184__(starttest.Z, float(75));
			__NFUN_185__(endtest.Z, float(75));
			// End:0x3D2
			if(__NFUN_119__(__NFUN_277__(Loc, newnormal, endtest, starttest, false), none))
			{
				gloc2 = Loc;
				__NFUN_184__(gloc2.Z, float(75));
			}
			temp = __NFUN_278__(CheerleaderClass2, EndGameFocus,, __NFUN_215__(gloc2, vect(0.0000000, 0.0000000, 0.0000000)), Focus.Rotation);
			// End:0x443
			if(__NFUN_119__(ExplosionClass, none))
			{
				__NFUN_278__(ExplosionClass, EndGameFocus,, __NFUN_215__(gloc2, vect(0.0000000, 0.0000000, -50.0000000)), Focus.Rotation);
			}
		}
	}
	return;
}

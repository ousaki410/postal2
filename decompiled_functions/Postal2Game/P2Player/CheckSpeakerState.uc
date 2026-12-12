Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.CheckSpeakerState'
function CheckSpeakerState()
{
	local @NULL A;

	// End:0x2D9
	if(__NFUN_119__(A, none))
	{
		P = P2Pawn(Pawn);
		S = P2Pawn(A);
		// End:0x3B
		if(__NFUN_114__(S, none))
		{
			return 0;			
		}
		else
		{
			// End:0x4D
			if(__NFUN_114__(S, P))
			{
				return 5;
			}
		}
		// End:0x87
		if(__NFUN_130__(__NFUN_119__(S, none), __NFUN_119__(S.Controller, none)))
		{
			PC = PersonController(S.Controller);
		}
		SC = ScriptedController(S.Controller);
		// End:0xB9
		if(__NFUN_119__(ViewTarget, none))
		{
			VT = ViewTarget;			
		}
		else
		{
			VT = self;
		}
		// End:0xE6
		if(__NFUN_130__(__NFUN_119__(SC, none), __NFUN_119__(SC.SequenceScript, none)))
		{
			return 1;			
		}
		else
		{
			// End:0x2D9
			if(__NFUN_119__(VT, none))
			{
				pdist = __NFUN_225__(__NFUN_216__(P.Location, S.Location));
				Dist = __NFUN_225__(__NFUN_216__(VT.Location, S.Location));
				StartTrace = S.Location;
				EndTerace.X = __NFUN_246__(pdist, 0.0000000, 50000.0000000);
				EndTerace = __NFUN_215__(S.Location, __NFUN_276__(EndTerace, S.Rotation));
				EndTerace.Z = P.Location.Z;
				HitActor = __NFUN_277__(HitLocation, HitNormal, EndTerace, StartTrace, true);
				// End:0x21E
				if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(PC, none), __NFUN_119__(P, none)), __NFUN_114__(HitActor, P)), __NFUN_114__(PC.Attacker, P)))
				{
					return 2;					
				}
				else
				{
					// End:0x262
					if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(PC, none), __NFUN_119__(P, none)), __NFUN_114__(HitActor, P)), __NFUN_114__(PC.Attacker, none)))
					{
						return 1;						
					}
					else
					{
						// End:0x2D9
						if(__NFUN_177__(Dist, float(1000)))
						{
							StartTrace = S.Location;
							EndTerace = VT.Location;
							HitActor = __NFUN_277__(HitLocation, HitNormal, EndTerace, StartTrace, false);
							// End:0x2D6
							if(__NFUN_217__(HitLocation, vect(0.0000000, 0.0000000, 0.0000000)))
							{
								return 3;								
							}
							else
							{
								return 4;
							}
						}
					}
				}
			}
		}
	}
	return 0;
	return;
}

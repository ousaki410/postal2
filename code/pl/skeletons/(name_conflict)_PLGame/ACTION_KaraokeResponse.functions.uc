// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/(name_conflict)_PLGame.u

// obj decompile (name_conflict)_PLGame.ACTION_KaraokeResponse.InitActionFor

function InitActionFor()
	{
		local @NULL C;

		MaxWeight = 0;
		i = 0;
		J0x0E:

		// End:0x3F [Loop If]
		if(__NFUN_150__(i, Reactions.Length))
		{
			__NFUN_161__(MaxWeight, Reactions[i].Weight);
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x0E;
		}
		// End:0x367
		foreach C.__NFUN_313__(Class'Postal2Game.P2MoCapPawn', P, AffectTag)
		{
			__NFUN_231__(__NFUN_168__("Check", string(P)));
			// End:0x366
			if(__NFUN_130__(__NFUN_119__(P.Controller, none), __NFUN_119__(PersonController(P.Controller), none)))
			{
				PC = PersonController(P.Controller);
				__NFUN_231__(__NFUN_168__("Check", string(PC)));
				// End:0x15B
				foreach P.__NFUN_304__(Class'Engine.PathNode', EscapeNode)
				{
					__NFUN_231__(__NFUN_168__("Node", string(EscapeNode)));
					// End:0x15A
					if(__NFUN_130__(__NFUN_130__(__NFUN_176__(__NFUN_195__(), 0.2500000), __NFUN_177__(__NFUN_225__(__NFUN_216__(P.Location, EscapeNode.Location)), MinFleeDist)), __NFUN_176__(__NFUN_225__(__NFUN_216__(P.Location, EscapeNode.Location)), MaxFleeDist)))
					{
						// End:0x15B
						break;
					}					
				}				
				__NFUN_231__(__NFUN_168__("End goal", string(EscapeNode)));
				PC.SetEndGoal(EscapeNode, 512.0000000);
				PC.SetNextState('Thinking');
				PC.InterestPawn = FPSPawn(GetPlayer(C).Pawn);
				PC.Focus = GetPlayer(C).Pawn;
				PC.FocalPoint = GetPlayer(C).Pawn.Location;
				PC.InterestActor = GetPlayer(C).Pawn;
				Seed = __NFUN_167__(MaxWeight);
				j = 0;
				J0x24C:

				// End:0x366 [Loop If]
				if(__NFUN_150__(j, Reactions.Length))
				{
					__NFUN_162__(Seed, Reactions[j].Weight);
					// End:0x35C
					if(__NFUN_152__(Seed, 0))
					{
						switch(Reactions[j].ReactionType)
						{
							// End:0x2AC
							case 0:
								PC.GotoStateSave('WalkToTargetNoInterest');
								// End:0x359
								break;
							// End:0x2C8
							case 1:
								PC.GotoStateSave('AwfulKaraoke');
								// End:0x359
								break;
							// End:0x2E4
							case 2:
								PC.GotoStateSave('LaughKaraoke');
								// End:0x359
								break;
							// End:0x300
							case 3:
								PC.GotoStateSave('InsultKaraoke');
								// End:0x359
								break;
							// End:0x321
							case 4:
								PC.GotoStateSave('PanicKaraoke', 'TheHorror');
								// End:0x359
								break;
							// End:0x33D
							case 5:
								PC.GotoStateSave('PanicKaraokeScream');
								// End:0x359
								break;
							// End:0x356
							case 6:
								PC.CheckToPuke(, true);
								// End:0x359
								break;
							// End:0xFFFF
							default:
								break;
						}
						// End:0x366
						continue;
					}
					__NFUN_165__(j);
					// [Loop Continue]
					goto J0x24C;
				}
			}			
		}		
		return false;
		return;
	}

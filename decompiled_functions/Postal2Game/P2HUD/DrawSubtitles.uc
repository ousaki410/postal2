Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2HUD.DrawSubtitles'
function DrawSubtitles()
{
	local @NULL Canvas;

	SubAlp = 100;
	Delta = __NFUN_175__(Level.TimeSecondsAlways, TimerDelta);
	// End:0x49
	if(__NFUN_177__(Delta, 0.0100000))
	{
		TimerDelta = Level.TimeSecondsAlways;		
	}
	else
	{
		Delta = 0.0000000;
	}
	// End:0x86
	if(__NFUN_181__(SubBoxSize, OurPlayer.SubtitlesSize))
	{
		ClearSubtitles();
		SubBoxSize = OurPlayer.SubtitlesSize;
	}
	// End:0xDD
	if(__NFUN_130__(__NFUN_130__(__NFUN_181__(Delta, float(0)), __NFUN_151__(Subtitles.Length, 0)), __NFUN_176__(SubBoxAlpha, float(SubAlp))))
	{
		SubBoxAlpha = __NFUN_246__(__NFUN_174__(SubBoxAlpha, __NFUN_171__(float(300), Delta)), 1.0000000, float(SubAlp));
	}
	// End:0xA9E
	if(__NFUN_177__(SubBoxAlpha, float(1)))
	{
		// End:0x17E
		if(__NFUN_181__(SubBoxSize, float(1)))
		{
			iL = int(__NFUN_172__(float(indentL), SubBoxSize));
			iT = int(__NFUN_172__(float(indentT), SubBoxSize));
			SBW = int(__NFUN_172__(float(SubBoxW), SubBoxSize));
			SLH = int(__NFUN_172__(float(SubLineH), SubBoxSize));
			BH = int(__NFUN_172__(float(BorderH), SubBoxSize));
			FonSize = int(__NFUN_172__(float(1000), SubBoxSize));			
		}
		else
		{
			iL = indentL;
			iT = indentT;
			SBW = SubBoxW;
			SLH = SubLineH;
			BH = BorderH;
			FonSize = 1000;
		}
		// End:0x1E1
		if(__NFUN_154__(SubBoxH, 0))
		{
			SubBoxH = __NFUN_146__(__NFUN_144__(iT, 2), SubLineH);
		}
		ClearOldLines();
		SubBL = __NFUN_147__(__NFUN_145__(Canvas.SizeX, 2), __NFUN_145__(SBW, 2));
		SubBT = __NFUN_147__(__NFUN_147__(Canvas.SizeY, SubBoxBottom), SubBoxH);
		SubBoxDH = __NFUN_144__(iT, 2);
		xT = __NFUN_146__(SubBL, iL);
		i = 0;
		J0x254:

		// End:0x307 [Loop If]
		if(__NFUN_150__(i, Subtitles.Length))
		{
			LineCoords.Insert(i, 1);
			LineCoords[i] = lineH;
			__NFUN_161__(lineH, int(Subtitles[i].pos));
			// End:0x2BC
			if(__NFUN_153__(SubBoxH, SubBoxDH))
			{
				Subtitles[i].bAct = true;
			}
			__NFUN_161__(SubBoxDH, SLH);
			// End:0x2FD
			if(__NFUN_130__(__NFUN_155__(i, __NFUN_147__(Subtitles.Length, 1)), Subtitles[i].Border))
			{
				__NFUN_161__(SubBoxDH, BH);
			}
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x254;
		}
		yT = __NFUN_146__(__NFUN_147__(__NFUN_147__(Canvas.SizeY, SubBoxBottom), lineH), iT);
		// End:0x383
		if(__NFUN_130__(__NFUN_130__(__NFUN_181__(Delta, float(0)), __NFUN_154__(Subtitles.Length, 0)), __NFUN_177__(SubBoxAlpha, float(1))))
		{
			SubBoxAlpha = __NFUN_246__(__NFUN_175__(SubBoxAlpha, __NFUN_171__(float(300), Delta)), 1.0000000, float(SubAlp));
		}
		Canvas.Style = 5;
		Canvas.SetDrawColor(255, 255, 255, byte(SubBoxAlpha));
		Canvas.SetPos(float(SubBL), float(__NFUN_147__(SubBT, 16)));
		Canvas.__NFUN_466__(SubBoxBGCorner, 16.0000000, 16.0000000, 0.0000000, 0.0000000, 16.0000000, 16.0000000);
		Canvas.SetPos(float(__NFUN_147__(__NFUN_146__(SubBL, SBW), 16)), float(__NFUN_147__(SubBT, 16)));
		Canvas.__NFUN_466__(SubBoxBGCorner, 16.0000000, 16.0000000, -16.0000000, 0.0000000, 16.0000000, 16.0000000);
		Canvas.SetPos(float(SubBL), float(__NFUN_146__(SubBT, SubBoxH)));
		Canvas.__NFUN_466__(SubBoxBGCorner, 16.0000000, 16.0000000, 0.0000000, -16.0000000, 16.0000000, 16.0000000);
		Canvas.SetPos(float(__NFUN_147__(__NFUN_146__(SubBL, SBW), 16)), float(__NFUN_146__(SubBT, SubBoxH)));
		Canvas.__NFUN_466__(SubBoxBGCorner, 16.0000000, 16.0000000, -16.0000000, -16.0000000, 16.0000000, 16.0000000);
		Canvas.SetPos(float(__NFUN_146__(SubBL, 16)), float(__NFUN_146__(SubBT, SubBoxH)));
		Canvas.__NFUN_466__(SubBoxBG, float(__NFUN_147__(SBW, 32)), 16.0000000, 0.0000000, 0.0000000, 64.0000000, 64.0000000);
		Canvas.SetPos(float(__NFUN_146__(SubBL, 16)), float(__NFUN_147__(SubBT, 16)));
		Canvas.__NFUN_466__(SubBoxBG, float(__NFUN_147__(SBW, 32)), 16.0000000, 0.0000000, 0.0000000, 64.0000000, 64.0000000);
		Canvas.SetPos(float(SubBL), float(SubBT));
		Canvas.__NFUN_466__(SubBoxBG, float(SBW), float(SubBoxH), 0.0000000, 0.0000000, 64.0000000, 64.0000000);
		i = 0;
		J0x61A:

		// End:0x79A [Loop If]
		if(__NFUN_150__(i, Subtitles.Length))
		{
			// End:0x790
			if(Subtitles[i].bAct)
			{
				Sh = MyFont.ShadowColor;
				MyFont.ShadowColor = nSh;
				SubColor = Subtitles[i].TextColor;
				MyFont.DrawTextEx(Canvas, float(FonSize), float(xT), float(__NFUN_146__(yT, LineCoords[i])), Subtitles[i].Text, 1, true, 0, SubColor);
				// End:0x77C
				if(__NFUN_123__(Subtitles[i].Name, ""))
				{
					Subtitles[i].NameColor.A = Subtitles[i].TextColor.A;
					SubColor = Subtitles[i].NameColor;
					MyFont.DrawTextEx(Canvas, float(FonSize), float(xT), float(__NFUN_146__(yT, LineCoords[i])), __NFUN_112__(__NFUN_112__("", Subtitles[i].Name), ": "), 1, true, 0, SubColor);
				}
				MyFont.ShadowColor = Sh;
			}
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x61A;
		}
		// End:0xA22
		if(__NFUN_181__(Delta, float(0)))
		{
			i = 0;
			J0x7AE:

			// End:0xA22 [Loop If]
			if(__NFUN_150__(i, Subtitles.Length))
			{
				// End:0x92D
				if(__NFUN_130__(Subtitles[i].bAct, __NFUN_129__(Subtitles[i].bDel)))
				{
					// End:0x869
					if(__NFUN_130__(Subtitles[i].Border, __NFUN_176__(Subtitles[i].pos, float(__NFUN_146__(SLH, BH)))))
					{
						Subtitles[i].pos = __NFUN_246__(__NFUN_174__(Subtitles[i].pos, __NFUN_171__(float(200), Delta)), 0.0000000, float(__NFUN_146__(SLH, BH)));						
					}
					else
					{
						// End:0x8C1
						if(__NFUN_176__(Subtitles[i].pos, float(SLH)))
						{
							Subtitles[i].pos = __NFUN_246__(__NFUN_174__(Subtitles[i].pos, __NFUN_171__(float(200), Delta)), 0.0000000, float(SLH));
						}
					}
					// End:0x92A
					if(__NFUN_150__(int(Subtitles[i].TextColor.A), 255))
					{
						Subtitles[i].TextColor.A = byte(__NFUN_246__(__NFUN_174__(float(Subtitles[i].TextColor.A), __NFUN_171__(float(500), Delta)), 0.0000000, 255.0000000));
					}
					// [Explicit Continue]
					goto J0xA18;
				}
				// End:0xA18
				if(Subtitles[i].bDel)
				{
					// End:0x9AC
					if(__NFUN_151__(int(Subtitles[i].TextColor.A), 1))
					{
						Subtitles[i].TextColor.A = byte(__NFUN_246__(__NFUN_175__(float(Subtitles[i].TextColor.A), __NFUN_171__(float(500), Delta)), 1.0000000, 255.0000000));
						// [Explicit Continue]
						goto J0xA18;
					}
					// End:0xA0C
					if(__NFUN_177__(Subtitles[i].pos, float(0)))
					{
						Subtitles[i].pos = __NFUN_246__(__NFUN_175__(Subtitles[i].pos, __NFUN_171__(float(200), Delta)), 0.0000000, Subtitles[i].pos);
						// [Explicit Continue]
						goto J0xA18;
					}
					Subtitles.Remove(i, 1);
				}
				J0xA18:

				__NFUN_165__(i);
				// [Loop Continue]
				goto J0x7AE;
			}
		}
		// End:0xA38
		if(__NFUN_155__(SubBoxOldH, SubBoxDH))
		{
			SubBoxVel = 1;
		}
		// End:0xA70
		if(__NFUN_154__(SubBoxVel, 1))
		{
			AddAnimProp("SubBox", 'Smooth in out', float(SubBoxH), float(SubBoxDH), 0.5000000);
			SubBoxVel = 0;
		}
		// End:0xA93
		if(GetAnimPropProgress("SubBox", SBProgress))
		{
			SubBoxH = int(SBProgress);
		}
		SubBoxOldH = SubBoxDH;
	}
	return;
}

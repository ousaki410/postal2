Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2HUD.DrawRadar'
simulated function DrawRadar()
{
	local @NULL Canvas;

	// End:0x44C
	if(OurPlayer.RadarTargetStats())
	{
		Canvas.SetPos(0.0000000, 0.0000000);
		Canvas.Style = 5;
		Canvas.SetDrawColor(255, 255, 255, 100);
		Canvas.__NFUN_466__(BlackBox, float(Canvas.SizeX), float(Canvas.SizeY), 0.0000000, 0.0000000, float(BlackBox.USize), float(BlackBox.VSize));
		sy = 0.4000000;
		// End:0x112
		if(__NFUN_151__(OurPlayer.RadarTargetKills, 0))
		{
			MyFont.DrawTextEx(Canvas, CanvasWidth, __NFUN_174__(UltraWideOffsetX, __NFUN_171__(0.5000000, CanvasWidth)), __NFUN_171__(sy, CanvasHeight), RadarStatsHint1, 2, false, 2);			
		}
		else
		{
			MyFont.DrawTextEx(Canvas, CanvasWidth, __NFUN_174__(UltraWideOffsetX, __NFUN_171__(0.5000000, CanvasWidth)), __NFUN_171__(sy, CanvasHeight), RadarStatsHint0, 2, false, 2);
		}
		__NFUN_184__(sy, 0.0500000);
		MyFont.DrawTextEx(Canvas, CanvasWidth, __NFUN_174__(UltraWideOffsetX, __NFUN_171__(0.5000000, CanvasWidth)), __NFUN_171__(sy, CanvasHeight), __NFUN_112__(RadarStatsHint2, string(OurPlayer.RadarTargetKills)), 2, false, 2);
		// End:0x20D
		if(__NFUN_151__(TargetPrizes.Length, 0))
		{
			sy = 0.7000000;
			MyFont.DrawTextEx(Canvas, CanvasWidth, __NFUN_174__(UltraWideOffsetX, __NFUN_171__(0.5000000, CanvasWidth)), __NFUN_171__(sy, CanvasHeight), RadarStatsHint3, 2, false, 2);
		}
		// End:0x26B
		if(OurPlayer.RadarTargetStatsGetInput())
		{
			sy = 0.9000000;
			MyFont.DrawTextEx(Canvas, CanvasWidth, __NFUN_174__(UltraWideOffsetX, __NFUN_171__(0.5000000, CanvasWidth)), __NFUN_171__(sy, CanvasHeight), RadarStatsHint4, 1, false, 2);
		}
		Canvas.DrawColor = RedColor;
		targetx = 0.5000000;
		targety = 0.6000000;
		Canvas.SetPos(__NFUN_175__(__NFUN_174__(UltraWideOffsetX, __NFUN_171__(targetx, CanvasWidth)), __NFUN_171__(Scale, float(__NFUN_145__(RadarPlayer.USize, 2)))), __NFUN_175__(__NFUN_171__(targety, CanvasHeight), __NFUN_171__(Scale, float(__NFUN_145__(RadarPlayer.VSize, 2)))));
		Canvas.Style = 2;
		Canvas.DrawIcon(RadarTarget[OurPlayer.GetRadarTargetFrame()], Scale);
		targetx = 0.2000000;
		targety = 0.8000000;
		Canvas.DrawColor = WhiteColor;
		i = 0;
		J0x368:

		// End:0x449 [Loop If]
		if(__NFUN_150__(i, TargetPrizes.Length))
		{
			Canvas.SetPos(__NFUN_175__(__NFUN_174__(UltraWideOffsetX, __NFUN_171__(targetx, CanvasWidth)), __NFUN_171__(Scale, float(__NFUN_145__(RadarPlayer.USize, 2)))), __NFUN_175__(__NFUN_171__(targety, CanvasHeight), __NFUN_171__(Scale, float(__NFUN_145__(RadarPlayer.VSize, 2)))));
			UseTex = Texture(TargetPrizes[i]);
			UseScale = __NFUN_172__(64.0000000, float(UseTex.VSize));
			Canvas.DrawIcon(UseTex, __NFUN_171__(UseScale, Scale));
			__NFUN_184__(targetx, 0.1000000);
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x368;
		}		
	}
	else
	{
		// End:0x6D7
		if(OurPlayer.RadarTargetKilling())
		{
			sy = 0.0500000;
			switch(OurPlayer.RadarTargetKillHint())
			{
				// End:0x4CB
				case 0:
					MyFont.DrawTextEx(Canvas, CanvasWidth, __NFUN_174__(UltraWideOffsetX, __NFUN_171__(0.5000000, CanvasWidth)), __NFUN_171__(sy, CanvasHeight), RadarKillHint0, 2, false, 2);
					bShowMouseHint = true;
					// End:0x5C0
					break;
				// End:0x4CF
				case 1:
				// End:0x521
				case 2:
					MyFont.DrawTextEx(Canvas, CanvasWidth, __NFUN_174__(UltraWideOffsetX, __NFUN_171__(0.5000000, CanvasWidth)), __NFUN_171__(sy, CanvasHeight), RadarKillHint1, 2, false, 2);
					bShowMouseHint = true;
					// End:0x5C0
					break;
				// End:0x573
				case 3:
					MyFont.DrawTextEx(Canvas, CanvasWidth, __NFUN_174__(UltraWideOffsetX, __NFUN_171__(0.5000000, CanvasWidth)), __NFUN_171__(sy, CanvasHeight), RadarKillHint2, 2, false, 2);
					bShowMouseHint = true;
					// End:0x5C0
					break;
				// End:0x5BD
				case 4:
					MyFont.DrawTextEx(Canvas, CanvasWidth, __NFUN_174__(UltraWideOffsetX, __NFUN_171__(0.5000000, CanvasWidth)), __NFUN_171__(sy, CanvasHeight), RadarDeadHint, 2, false, 2);
					// End:0x5C0
					break;
				// End:0xFFFF
				default:
					break;
			}
			sy = 0.9000000;
			MyFont.DrawTextEx(Canvas, CanvasWidth, __NFUN_174__(UltraWideOffsetX, __NFUN_171__(0.5000000, CanvasWidth)), __NFUN_171__(sy, CanvasHeight), RadarMouseHint, 1, false, 2);
			Canvas.DrawColor = RedColor;
			Canvas.SetPos(__NFUN_175__(__NFUN_174__(UltraWideOffsetX, __NFUN_171__(OurPlayer.RadarTargetX, CanvasWidth)), __NFUN_171__(Scale, float(__NFUN_145__(RadarPlayer.USize, 2)))), __NFUN_175__(__NFUN_171__(OurPlayer.RadarTargetY, CanvasHeight), __NFUN_171__(Scale, float(__NFUN_145__(RadarPlayer.VSize, 2)))));
			Canvas.Style = 2;
			Canvas.DrawIcon(RadarTarget[OurPlayer.GetRadarTargetFrame()], Scale);			
		}
		else
		{
			// End:0xA26
			if(OurPlayer.RadarTargetReady())
			{
				P2Player(PlayerOwner).HideWeaponSelector();
				Canvas.SetPos(0.0000000, 0.0000000);
				Canvas.Style = 5;
				Canvas.SetDrawColor(255, 255, 255, 100);
				Canvas.__NFUN_466__(BlackBox, float(Canvas.SizeX), float(Canvas.SizeY), 0.0000000, 0.0000000, float(BlackBox.USize), float(BlackBox.VSize));
				sy = 0.3000000;
				// End:0x7FB
				if(OurPlayer.RadarTargetNotStartedYet())
				{
					MyFont.DrawTextEx(Canvas, CanvasWidth, __NFUN_174__(UltraWideOffsetX, __NFUN_171__(0.5000000, CanvasWidth)), __NFUN_171__(sy, CanvasHeight), RadarHint0, 2, false, 2);					
				}
				else
				{
					MyFont.DrawTextEx(Canvas, CanvasWidth, __NFUN_174__(UltraWideOffsetX, __NFUN_171__(0.5000000, CanvasWidth)), __NFUN_171__(sy, CanvasHeight), RadarHint6, 2, false, 2);
				}
				__NFUN_184__(sy, 0.0500000);
				// End:0x89D
				if(OurPlayer.RadarTargetWaiting())
				{
					MyFont.DrawTextEx(Canvas, CanvasWidth, __NFUN_174__(UltraWideOffsetX, __NFUN_171__(0.5000000, CanvasWidth)), __NFUN_171__(sy, CanvasHeight), RadarHint1, 2, false, 2);
				}
				__NFUN_184__(sy, 0.1000000);
				RadarTimer = OurPlayer.GetRadarTargetTimer();
				MyFont.DrawTextEx(Canvas, CanvasWidth, __NFUN_174__(UltraWideOffsetX, __NFUN_171__(0.5000000, CanvasWidth)), __NFUN_171__(sy, CanvasHeight), __NFUN_112__(RadarHint2, string(RadarTimer)), 2, false, 2);
				__NFUN_184__(sy, 0.0500000);
				MyFont.DrawTextEx(Canvas, CanvasWidth, __NFUN_174__(UltraWideOffsetX, __NFUN_171__(0.5000000, CanvasWidth)), __NFUN_171__(sy, CanvasHeight), RadarHint3, 1, false, 2);
				__NFUN_184__(sy, 0.0500000);
				MyFont.DrawTextEx(Canvas, CanvasWidth, __NFUN_174__(UltraWideOffsetX, __NFUN_171__(0.5000000, CanvasWidth)), __NFUN_171__(sy, CanvasHeight), RadarHint4, 1, false, 2);
				__NFUN_184__(sy, 0.0500000);
				MyFont.DrawTextEx(Canvas, CanvasWidth, __NFUN_174__(UltraWideOffsetX, __NFUN_171__(0.5000000, CanvasWidth)), __NFUN_171__(sy, CanvasHeight), RadarHint5, 1, false, 2);
				targetx = __NFUN_171__(OurPlayer.RadarTargetX, CanvasWidth);
				targety = __NFUN_171__(OurPlayer.RadarTargetY, CanvasHeight);
			}
			Canvas.Style = 1;
			Canvas.DrawColor = DefaultIconColor;
			UseSize = __NFUN_171__(OurPlayer.RadarSize, Scale);
			Canvas.SetPos(__NFUN_175__(Canvas.ClipX, __NFUN_171__(UseSize, 1.5000000)), __NFUN_175__(__NFUN_171__(OurPlayer.RadarBackY, CanvasHeight), __NFUN_172__(__NFUN_171__(UseSize, 1.5000000), float(2))));
			Canvas.__NFUN_466__(RadarBackground, __NFUN_171__(UseSize, 1.5000000), __NFUN_171__(UseSize, 1.5000000), 0.0000000, 0.0000000, float(RadarBackground.USize), float(RadarBackground.VSize));
			// End:0xB48
			if(__NFUN_132__(__NFUN_114__(Level.Game, none), __NFUN_129__(Level.Game.bIsSingleplayer)))
			{
				bIsMP = true;
			}
			// End:0x154F
			if(__NFUN_129__(OurPlayer.ShowRadarBackOnly()))
			{
				// End:0x1431
				if(OurPlayer.ShowRadarFull())
				{
					radarx = __NFUN_175__(Canvas.ClipX, __NFUN_172__(__NFUN_171__(UseSize, 1.5000000), float(2)));
					radary = __NFUN_175__(Canvas.ClipY, __NFUN_172__(__NFUN_171__(UseSize, 1.5000000), float(2)));
					i = 0;
					J0xBC5:

					// End:0x1043 [Loop If]
					if(__NFUN_150__(i, OurPlayer.RadarPawns.Length))
					{
						radarp = OurPlayer.RadarPawns[i];
						// End:0x1039
						if(__NFUN_119__(radarp, none))
						{
							Dir = __NFUN_216__(radarp.Location, PawnOwner.Location);
							pheight = Dir.Z;
							// End:0x1039
							if(__NFUN_132__(__NFUN_132__(__NFUN_176__(__NFUN_186__(pheight), OurPlayer.RadarMaxZ), __NFUN_154__(int(OurPlayer.RadarInDoors), 0)), bIsMP))
							{
								CalcRadarDists(bIsMP, Dir, Dist);
								// End:0x1039
								if(__NFUN_132__(__NFUN_130__(bIsMP, __NFUN_176__(Dist, float(88))), __NFUN_176__(Dist, OurPlayer.RadarShowRadius)))
								{
									RadarFindFishLoc(Dist, Scale, pheight, bIsMP, Dir, fishx, fishy, iconsize);
									Canvas.SetPos(__NFUN_174__(radarx, fishx), __NFUN_175__(__NFUN_174__(radary, fishy), __NFUN_171__(Scale, float(RadarNPC.VSize))));
									// End:0xE12
									if(__NFUN_119__(PersonController(radarp.Controller), none))
									{
										// End:0xDBE
										if(__NFUN_130__(__NFUN_132__(__NFUN_114__(PersonController(radarp.Controller).Attacker, PawnOwner), __NFUN_114__(PersonController(radarp.Controller).PlayerAttackedMe, PawnOwner)), radarp.bHasViolentWeapon))
										{
											Canvas.DrawColor = RedColor;											
										}
										else
										{
											// End:0xDFB
											if(__NFUN_114__(PersonController(radarp.Controller).InterestPawn, PawnOwner))
											{
												Canvas.DrawColor = YellowColor;												
											}
											else
											{
												Canvas.DrawColor = WhiteColor;
											}
										}										
									}
									else
									{
										Canvas.DrawColor = WhiteColor;
									}
									Canvas.DrawIcon(RadarNPC, iconsize);
									Canvas.Style = 5;
									Canvas.DrawColor = WhiteColor;
									// End:0xF00
									if(radarp.bAuthorityFigure)
									{
										// End:0xEFD
										if(OurPlayer.bRadarShowCops)
										{
											Canvas.SetPos(__NFUN_174__(__NFUN_174__(radarx, fishx), __NFUN_171__(-0.0020000, CanvasWidth)), __NFUN_175__(__NFUN_174__(__NFUN_174__(radary, fishy), __NFUN_171__(-0.0100000, CanvasHeight)), __NFUN_171__(Scale, float(RadarCopHat.VSize))));
											Canvas.DrawIcon(RadarCopHat, iconsize);
										}										
									}
									else
									{
										// End:0xF9B
										if(__NFUN_130__(OurPlayer.bRadarShowGuns, radarp.bHasViolentWeapon))
										{
											Canvas.SetPos(__NFUN_174__(__NFUN_174__(radarx, fishx), __NFUN_171__(-0.0055000, CanvasWidth)), __NFUN_175__(__NFUN_174__(__NFUN_174__(radary, fishy), __NFUN_171__(0.0065000, CanvasHeight)), __NFUN_171__(Scale, float(RadarGun.VSize))));
											Canvas.DrawIcon(RadarGun, iconsize);
										}
									}
									Canvas.Style = 1;
									// End:0x1039
									if(__NFUN_130__(__NFUN_130__(OurPlayer.RadarTargetIsOn(), __NFUN_151__(radarp.Health, 0)), __NFUN_129__(radarp.bNoRadarTarget)))
									{
										// End:0x1039
										if(__NFUN_130__(__NFUN_176__(__NFUN_186__(__NFUN_175__(targetx, fishx)), __NFUN_172__(9.0000000, AspectRatio)), __NFUN_176__(__NFUN_186__(__NFUN_175__(targety, fishy)), 9.0000000)))
										{
											OurPlayer.TargetKillsPawn(radarp);
											return;
										}
									}
								}
							}
						}
						__NFUN_165__(i);
						// [Loop Continue]
						goto J0xBC5;
					}
					i = 0;
					J0x104A:

					// End:0x1212 [Loop If]
					if(__NFUN_150__(i, RadarAnimalPawns.Length))
					{
						radarap = RadarAnimalPawns[i];
						// End:0x11FC
						if(__NFUN_130__(__NFUN_119__(radarap, none), __NFUN_177__(float(radarap.Health), 0.0000000)))
						{
							Dir = __NFUN_216__(radarap.Location, PawnOwner.Location);
							pheight = Dir.Z;
							// End:0x11F9
							if(__NFUN_132__(__NFUN_132__(__NFUN_176__(__NFUN_186__(pheight), OurPlayer.RadarMaxZ), __NFUN_154__(int(OurPlayer.RadarInDoors), 0)), bIsMP))
							{
								CalcRadarDists(bIsMP, Dir, Dist);
								// End:0x11F9
								if(__NFUN_132__(__NFUN_130__(bIsMP, __NFUN_176__(Dist, float(88))), __NFUN_176__(Dist, OurPlayer.RadarShowRadius)))
								{
									RadarFindFishLoc(Dist, Scale, pheight, bIsMP, Dir, fishx, fishy, iconsize);
									Canvas.SetPos(__NFUN_174__(radarx, fishx), __NFUN_175__(__NFUN_174__(radary, fishy), __NFUN_171__(Scale, float(RadarNPC.VSize))));
									Canvas.DrawColor = WhiteColor;
									Canvas.DrawIcon(RadarNPC, iconsize);
									Canvas.Style = 1;
								}
							}
							// [Explicit Continue]
							goto J0x1208;
						}
						RadarAnimalPawns.Remove(i, 1);
						J0x1208:

						__NFUN_165__(i);
						// [Loop Continue]
						goto J0x104A;
					}
					DrawRadarFlags(Canvas, radarx, radary);
					DrawRadarBags(Canvas, radarx, radary);
					// End:0x137A
					if(OurPlayer.RadarTargetReady())
					{
						Canvas.DrawColor = RedColor;
						targetx = __NFUN_171__(Scale, __NFUN_171__(OurPlayer.RadarTargetX, float(900)));
						targety = __NFUN_171__(Scale, __NFUN_171__(OurPlayer.RadarTargetY, float(900)));
						Canvas.SetPos(__NFUN_174__(__NFUN_175__(__NFUN_175__(Canvas.ClipX, __NFUN_171__(Scale, float(RadarPlayer.USize))), __NFUN_172__(__NFUN_171__(UseSize, 1.5000000), float(2))), targetx), __NFUN_174__(__NFUN_175__(__NFUN_175__(Canvas.ClipY, __NFUN_171__(Scale, float(RadarPlayer.VSize))), __NFUN_172__(__NFUN_171__(UseSize, 1.5000000), float(2))), targety));
						Canvas.Style = 2;
						Canvas.DrawIcon(RadarTarget[OurPlayer.GetRadarTargetFrame()], Scale);						
					}
					else
					{
						Canvas.DrawColor = WhiteColor;
						Canvas.SetPos(__NFUN_175__(__NFUN_175__(Canvas.ClipX, __NFUN_172__(__NFUN_171__(Scale, float(RadarPlayer.USize)), float(2))), __NFUN_172__(__NFUN_171__(UseSize, 1.5000000), float(2))), __NFUN_175__(__NFUN_171__(0.7800000, CanvasHeight), __NFUN_171__(Scale, float(__NFUN_145__(RadarPlayer.VSize, 2)))));
						Canvas.Style = 1;
						Canvas.DrawIcon(RadarPlayer, Scale);
					}
				}
				Canvas.Style = 3;
				// End:0x146A
				if(OurPlayer.ShowRadarFlicker())
				{
					glowalpha = __NFUN_175__(100.0000000, float(__NFUN_167__(40)));					
				}
				else
				{
					glowalpha = __NFUN_174__(__NFUN_175__(60.0000000, float(__NFUN_167__(10))), OurPlayer.PulseGlow);
				}
				Canvas.SetDrawColor(byte(glowalpha), byte(glowalpha), byte(glowalpha));
				Canvas.SetPos(__NFUN_175__(Canvas.ClipX, __NFUN_171__(UseSize, 1.5000000)), __NFUN_175__(__NFUN_171__(0.7800000, CanvasHeight), __NFUN_172__(__NFUN_171__(UseSize, 1.5000000), float(2))));
				Canvas.__NFUN_466__(RadarGlow, __NFUN_171__(UseSize, 1.5000000), __NFUN_171__(UseSize, 1.5000000), 0.0000000, 0.0000000, float(RadarGlow.USize), float(RadarGlow.VSize));
			}
		}
	}
	return;
}

Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.MapScreen.DrawTrailMarker'
function DrawTrailMarker()
{
	local @NULL Canvas;

	// End:0x687
	if(__NFUN_130__(__NFUN_119__(ViewportOwner, none), __NFUN_119__(ViewportOwner.Actor, none)))
	{
		// End:0x226
		foreach ViewportOwner.Actor.__NFUN_304__(Class'Postal2Game.MapPoint', mp)
		{
			mp.Distance = __NFUN_193__(__NFUN_174__(__NFUN_171__(__NFUN_175__(PlayerLoc.X, mp.Location.X), __NFUN_175__(PlayerLoc.X, mp.Location.X)), __NFUN_171__(__NFUN_175__(PlayerLoc.Y, mp.Location.Y), __NFUN_175__(PlayerLoc.Y, mp.Location.Y))));
			i = 0;
			J0xDD:

			// End:0x1B9 [Loop If]
			if(__NFUN_150__(i, 2))
			{
				// End:0x1AF
				if(__NFUN_132__(__NFUN_114__(Points[i], none), __NFUN_130__(__NFUN_119__(Points[i], none), __NFUN_176__(mp.Distance, Points[i].Distance))))
				{
					j = __NFUN_147__(2, 1);
					J0x141:

					// End:0x174 [Loop If]
					if(__NFUN_151__(j, i))
					{
						Points[j] = Points[__NFUN_147__(j, 1)];
						__NFUN_166__(j);
						// [Loop Continue]
						goto J0x141;
					}
					Points[i] = mp;
					Points[i].pos = FindMapPointPos(mp);
					__NFUN_165__(MapPointCount);
					// [Explicit Break]
					goto J0x1B9;
				}
				__NFUN_165__(i);
				// [Loop Continue]
				goto J0xDD;
			}
			J0x1B9:

			// End:0x225
			if(__NFUN_130__(__NFUN_151__(0, 0), __NFUN_114__(Marker, HeadMarker)))
			{
				DrawScaled(Canvas, DebugTex1, Points[i].pos.X, Points[i].pos.Y, true);
				mp.bHidden = false;
			}			
		}		
		// End:0x643
		if(__NFUN_153__(MapPointCount, 2))
		{
			// End:0x2BC
			if(__NFUN_130__(__NFUN_151__(0, 0), __NFUN_114__(Marker, HeadMarker)))
			{
				i = 0;
				J0x252:

				// End:0x2BC [Loop If]
				if(__NFUN_150__(i, 2))
				{
					// End:0x2B2
					if(__NFUN_119__(Points[i], none))
					{
						DrawScaled(Canvas, DebugTex2, Points[i].pos.X, Points[i].pos.Y, true);
					}
					__NFUN_165__(i);
					// [Loop Continue]
					goto J0x252;
				}
			}
			i = 0;
			J0x2C3:

			// End:0x5C6 [Loop If]
			if(__NFUN_150__(i, 2))
			{
				j = __NFUN_146__(i, 1);
				// End:0x2F0
				if(__NFUN_154__(j, 2))
				{
					j = 0;
				}
				CalcLineInfo(Points[i].Location.X, Points[i].Location.Y, Points[j].Location.X, Points[j].Location.Y, WorldLen, WorldDeg);
				CalcLineInfo(Points[i].pos.X, Points[i].pos.Y, Points[j].pos.X, Points[j].pos.Y, MapLen, MapDeg);
				CalcLineInfo(Points[i].Location.X, Points[i].Location.Y, PlayerLoc.X, PlayerLoc.Y, PlayerLen, PlayerDeg);
				DiffDeg = __NFUN_175__(MapDeg, WorldDeg);
				// End:0x465
				if(__NFUN_177__(DiffDeg, float(135)))
				{
					DiffDeg = __NFUN_175__(DiffDeg, float(360));					
				}
				else
				{
					// End:0x489
					if(__NFUN_176__(DiffDeg, float(__NFUN_143__(135))))
					{
						DiffDeg = __NFUN_174__(DiffDeg, float(360));
					}
				}
				PlayerDeg = __NFUN_174__(PlayerDeg, DiffDeg);
				// End:0x4BD
				if(__NFUN_176__(PlayerDeg, float(0)))
				{
					PlayerDeg = __NFUN_174__(360.0000000, PlayerDeg);					
				}
				else
				{
					// End:0x4E2
					if(__NFUN_179__(PlayerDeg, float(360)))
					{
						PlayerDeg = __NFUN_175__(PlayerDeg, float(360));
					}
				}
				PlayerLen = __NFUN_171__(PlayerLen, __NFUN_172__(MapLen, WorldLen));
				PlayerMapX = __NFUN_174__(Points[i].pos.X, __NFUN_171__(__NFUN_188__(__NFUN_171__(PlayerDeg, 0.0174500)), PlayerLen));
				PlayerMapY = __NFUN_174__(Points[i].pos.Y, __NFUN_171__(__NFUN_187__(__NFUN_171__(PlayerDeg, 0.0174500)), PlayerLen));
				// End:0x59A
				if(__NFUN_130__(__NFUN_151__(0, 0), __NFUN_114__(Marker, HeadMarker)))
				{
					DrawScaled(Canvas, DebugTex1, PlayerMapX, PlayerMapY, true);
				}
				__NFUN_184__(AverageX, __NFUN_171__(float(__NFUN_145__(4, 3)), PlayerMapX));
				__NFUN_184__(AverageY, PlayerMapY);
				__NFUN_165__(i);
				// [Loop Continue]
				goto J0x2C3;
			}
			__NFUN_183__(AverageX, float(2));
			__NFUN_183__(AverageY, float(2));
			DrawMarkerOnMap(Canvas, AverageX, AverageY, PlayerYaw, DiffDeg, Marker, MarkerScale);
			// End:0x638
			if(__NFUN_130__(__NFUN_151__(0, 0), __NFUN_114__(Marker, HeadMarker)))
			{
				DrawScaled(Canvas, DebugTex2, AverageX, AverageY, true);
			}
			bDudeIsLost = false;			
		}
		else
		{
			// End:0x67F
			if(__NFUN_129__(bDudeIsLost))
			{
				__NFUN_231__(__NFUN_112__(string(self), "		I'm lost! There's no arrow on the map!"));
			}
			bDudeIsLost = true;
		}
	}
	return;
}

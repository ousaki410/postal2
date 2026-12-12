Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.DudePlayer.UpdateRotation'
function UpdateRotation()
{
	local float DeltaTime;

	// End:0x2A
	if(__NFUN_132__(__NFUN_129__(ThirdPersonView), __NFUN_129__(bBehindView)))
	{
		super(P2Player).UpdateRotation(DeltaTime, maxPitch);
		return;
	}
	// End:0x61
	if(__NFUN_132__(bInterpolating, __NFUN_130__(__NFUN_119__(Pawn, none), Pawn.bInterpolating)))
	{
		ViewShake(DeltaTime);
		return;
	}
	ViewRotation = Rotation;
	DesiredRotation = ViewRotation;
	// End:0x8D
	if(__NFUN_155__(int(bTurnToNearest), 0))
	{
		TurnTowardNearestEnemy();		
	}
	else
	{
		// End:0xA3
		if(__NFUN_155__(int(bTurn180), 0))
		{
			TurnAround();			
		}
		else
		{
			TurnTarget = none;
			bRotateToDesired = false;
			bSetTurnRot = false;
			// End:0x2A9
			if(InputTracker.bUsingJoystick)
			{
				// End:0x144
				if(__NFUN_177__(__NFUN_186__(aTurn), __NFUN_186__(UseaTurn)))
				{
					// End:0x127
					if(__NFUN_132__(__NFUN_130__(__NFUN_176__(aTurn, float(0)), __NFUN_177__(UseaTurn, float(0))), __NFUN_130__(__NFUN_177__(aTurn, float(0)), __NFUN_176__(UseaTurn, float(0)))))
					{
						UseaTurn = 0.0000000;						
					}
					else
					{
						__NFUN_184__(UseaTurn, __NFUN_171__(__NFUN_171__(DeltaTime, LookSensitivityX), aTurn));
					}					
				}
				else
				{
					UseaTurn = aTurn;
				}
				OldaTurn = aTurn;
				// End:0x1D2
				if(__NFUN_177__(__NFUN_186__(aLookUp), __NFUN_186__(UseaLookUp)))
				{
					// End:0x1B5
					if(__NFUN_132__(__NFUN_130__(__NFUN_176__(aLookUp, float(0)), __NFUN_177__(UseaLookUp, float(0))), __NFUN_130__(__NFUN_177__(aLookUp, float(0)), __NFUN_176__(UseaLookUp, float(0)))))
					{
						UseaLookUp = 0.0000000;						
					}
					else
					{
						__NFUN_184__(UseaLookUp, __NFUN_171__(__NFUN_171__(DeltaTime, LookSensitivityY), aLookUp));
					}					
				}
				else
				{
					UseaLookUp = aLookUp;
				}
				OldaLookUp = aLookUp;
				// End:0x20F
				if(__NFUN_176__(aTurn, float(0)))
				{
					UseaTurn = __NFUN_246__(UseaTurn, aTurn, 0.0000000);					
				}
				else
				{
					UseaTurn = __NFUN_246__(UseaTurn, 0.0000000, aTurn);
				}
				// End:0x24D
				if(__NFUN_176__(aLookUp, float(0)))
				{
					UseaLookUp = __NFUN_246__(UseaLookUp, aLookUp, 0.0000000);					
				}
				else
				{
					UseaLookUp = __NFUN_246__(UseaLookUp, 0.0000000, aLookUp);
				}
				__NFUN_161__(ViewRotation.Yaw, int(__NFUN_171__(__NFUN_171__(32.0000000, DeltaTime), UseaTurn)));
				__NFUN_161__(ViewRotation.Pitch, int(__NFUN_171__(__NFUN_171__(32.0000000, DeltaTime), UseaLookUp)));				
			}
			else
			{
				__NFUN_161__(ViewRotation.Yaw, int(__NFUN_171__(__NFUN_171__(32.0000000, DeltaTime), aTurn)));
				__NFUN_161__(ViewRotation.Pitch, int(__NFUN_171__(__NFUN_171__(32.0000000, DeltaTime), aLookUp)));
			}
		}
	}
	ViewRotation.Pitch = LimitPitch(ViewRotation.Pitch);
	__NFUN_299__(ViewRotation);
	ViewShake(DeltaTime);
	ViewFlash(DeltaTime);
	NewRotation = ViewRotation;
	NewRotation.Roll = Rotation.Roll;
	// End:0x393
	if(__NFUN_130__(__NFUN_130__(__NFUN_129__(bRotateToDesired), __NFUN_119__(Pawn, none)), __NFUN_132__(__NFUN_132__(__NFUN_129__(bFreeCamera), __NFUN_129__(ThirdPersonView)), __NFUN_129__(bBehindView))))
	{
		FaceRotationEx(NewRotation, DeltaTime);
	}
	return;
}

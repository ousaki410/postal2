Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.UpdateRotation'
function UpdateRotation()
{
	local float DeltaTime;

	// End:0x37
	if(__NFUN_132__(bInterpolating, __NFUN_130__(__NFUN_119__(Pawn, none), Pawn.bInterpolating)))
	{
		ViewShake(DeltaTime);
		return;
	}
	ViewRotation = Rotation;
	DesiredRotation = ViewRotation;
	// End:0x63
	if(__NFUN_155__(int(bTurnToNearest), 0))
	{
		TurnTowardNearestEnemy();		
	}
	else
	{
		// End:0x79
		if(__NFUN_155__(int(bTurn180), 0))
		{
			TurnAround();			
		}
		else
		{
			TurnTarget = none;
			bRotateToDesired = false;
			bSetTurnRot = false;
			// End:0x27F
			if(InputTracker.bUsingJoystick)
			{
				// End:0x11A
				if(__NFUN_177__(__NFUN_186__(aTurn), __NFUN_186__(UseaTurn)))
				{
					// End:0xFD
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
				// End:0x1A8
				if(__NFUN_177__(__NFUN_186__(aLookUp), __NFUN_186__(UseaLookUp)))
				{
					// End:0x18B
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
				// End:0x1E5
				if(__NFUN_176__(aTurn, float(0)))
				{
					UseaTurn = __NFUN_246__(UseaTurn, aTurn, 0.0000000);					
				}
				else
				{
					UseaTurn = __NFUN_246__(UseaTurn, 0.0000000, aTurn);
				}
				// End:0x223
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
	// End:0x365
	if(__NFUN_130__(__NFUN_130__(__NFUN_129__(bRotateToDesired), __NFUN_119__(Pawn, none)), __NFUN_132__(__NFUN_129__(bFreeCamera), __NFUN_129__(bBehindView))))
	{
		Pawn.FaceRotation(NewRotation, DeltaTime);
	}
	return;
}

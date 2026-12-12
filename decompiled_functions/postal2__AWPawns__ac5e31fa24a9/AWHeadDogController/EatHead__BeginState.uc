Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWHeadDogController.EatHead.BeginState'
function BeginState()
{
	local @NULL rel;

	// End:0x2D
	if(__NFUN_132__(__NFUN_114__(HeadToEat, none), HeadToEat.bDeleteMe))
	{
		GotoStateSave('Thinking');		
	}
	else
	{
		PrintThisState();
		FocalPoint = HeadToEat.Location;
		HeadToEat.bBlockZeroExtentTraces = false;
		HeadToEat.bBlockNonZeroExtentTraces = false;
		HeadToEat.bCollideWorld = false;
		HeadToEat.__NFUN_262__(false, false, false);
		HeadToEat.Acceleration = vect(0.0000000, 0.0000000, 0.0000000);
		HeadToEat.Velocity = vect(0.0000000, 0.0000000, 0.0000000);
		HeadToEat.__NFUN_3970__(0);
		HeadToEat.SetDrawScale(0.0001000);
		HeadToEat.__NFUN_113__('None');
		Focus = HeadToEat;
		MyBone = __NFUN_278__(Class'FPSGame.AnimNotifyActor', MyPawn);
		// End:0x1DD
		if(__NFUN_119__(Focus.Mesh, none))
		{
			MyBone.SetDrawType(2);
			MyBone.LinkMesh(Focus.Mesh);
			// End:0x1DA
			if(__NFUN_151__(Focus.Skins.Length, 0))
			{
				MyBone.Skins.Insert(0, Focus.Skins.Length);
				i = 0;
				J0x18E:

				// End:0x1DA [Loop If]
				if(__NFUN_150__(i, Focus.Skins.Length))
				{
					MyBone.Skins[i] = Focus.Skins[i];
					__NFUN_165__(i);
					// [Loop Continue]
					goto J0x18E;
				}
			}			
		}
		else
		{
			MyBone.SetStaticMesh(Focus.StaticMesh);
			// End:0x281
			if(__NFUN_151__(Focus.Skins.Length, 0))
			{
				MyBone.Skins.Insert(0, Focus.Skins.Length);
				i = 0;
				J0x235:

				// End:0x281 [Loop If]
				if(__NFUN_150__(i, Focus.Skins.Length))
				{
					MyBone.Skins[i] = Focus.Skins[i];
					__NFUN_165__(i);
					// [Loop Continue]
					goto J0x235;
				}
			}
		}
		MyPawn.AttachToBone(MyBone, MouthBone);
		rel.Pitch = 16000;
		MyBone.SetRelativeRotation(rel);
		MyPawn.PlayAttack1();
		MyPawn.StopAcc();
		bHurtTarget = false;
	}
	return;
}

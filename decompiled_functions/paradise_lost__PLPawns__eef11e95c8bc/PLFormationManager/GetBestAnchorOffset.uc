Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.PLFormationManager.GetBestAnchorOffset'
function GetBestAnchorOffset()
{
	local @NULL Anchor;

	ClosestDistance = 340279993879014836217935005603367747584.0000000;
	i = 0;
	J0x12:

	// End:0x2DB [Loop If]
	if(__NFUN_150__(i, FormationOffsets.Length))
	{
		AnchorUser = Anchor.FormationUser;
		AnchorTarget = Anchor.FormationTarget;
		// End:0x65
		if(__NFUN_132__(__NFUN_114__(AnchorUser, none), __NFUN_114__(AnchorTarget, none)))
		{
			// [Explicit Continue]
			goto J0x2D1;
		}
		// End:0x13C
		if(__NFUN_119__(PlayerController(AnchorTarget.Controller), none))
		{
			FormationDir = AnchorTarget.GetViewRotation();
			FormationDir.Pitch = 0;
			StartTrace = __NFUN_215__(AnchorTarget.Location, AnchorTarget.EyePosition());
			EndTrace = __NFUN_215__(StartTrace, __NFUN_212__(Vector(FormationDir), FormationDirOffset));
			Other = __NFUN_277__(HitLocation, HitNormal, EndTrace, StartTrace, false);
			// End:0x116
			if(__NFUN_119__(Other, none))
			{
				PlayerDirectedLocation = HitLocation;				
			}
			else
			{
				PlayerDirectedLocation = EndTrace;
			}
			StartTrace = __NFUN_215__(PlayerDirectedLocation, FormationOffsets[i]);			
		}
		else
		{
			// End:0x177
			if(__NFUN_177__(__NFUN_225__(FormationOffsets[i]), MinNPCFormationRadius))
			{
				StartTrace = __NFUN_215__(AnchorTarget.Location, FormationOffsets[i]);				
			}
			else
			{
				// [Explicit Continue]
				goto J0x2D1;
			}
		}
		// End:0x1F7
		if(HasLineOfSightToTarget(StartTrace, Anchor))
		{
			EndTrace = StartTrace;
			__NFUN_185__(EndTrace.Z, FormationDropHeight);
			Other = __NFUN_277__(HitLocation, HitNormal, EndTrace, StartTrace, false);
			// End:0x1F1
			if(__NFUN_119__(Other, none))
			{
				FormationPosition = HitLocation;
				__NFUN_184__(FormationPosition.Z, FormationGroundOffset);				
			}
			else
			{
				// [Explicit Continue]
				goto J0x2D1;
			}			
		}
		else
		{
			// [Explicit Continue]
			goto J0x2D1;
		}
		// End:0x22A
		if(__NFUN_119__(PlayerController(AnchorTarget.Controller), none))
		{
			Distance = __NFUN_225__(__NFUN_216__(FormationPosition, PlayerDirectedLocation));			
		}
		else
		{
			Distance = __NFUN_174__(__NFUN_225__(__NFUN_216__(FormationPosition, AnchorTarget.Location)), __NFUN_225__(__NFUN_216__(FormationPosition, AnchorUser.Location)));
		}
		// End:0x2D1
		if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_176__(Distance, ClosestDistance), IsClearOfGeometry(FormationPosition)), HasLineOfSightToTarget(FormationPosition, Anchor)), __NFUN_129__(IsNearAnotherAnchor(FormationPosition, Anchor))))
		{
			ClosestDistance = Distance;
			FinalFormationOffset = __NFUN_216__(FormationPosition, AnchorTarget.Location);
		}
		J0x2D1:

		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x12;
	}
	return FinalFormationOffset;
	return;
}

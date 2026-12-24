// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u

// obj decompile PLPawns.PLFormationManager.AddAnchor

function AddAnchor()
{
	local @NULL NewAnchor;

	FormationAnchors.Insert(FormationAnchors.Length, 1);
	FormationAnchors[__NFUN_147__(FormationAnchors.Length, 1)] = NewAnchor;
	return;
}

// obj decompile PLPawns.PLFormationManager.AddFormationOffset

function AddFormationOffset()
{
	local @NULL FormationOffset;

	NewFormationOffset = FormationOffset;
	FormationOffsets.Insert(FormationOffsets.Length, 1);
	FormationOffsets[__NFUN_147__(FormationOffsets.Length, 1)] = NewFormationOffset;
	return;
}

// obj decompile PLPawns.PLFormationManager.CalculateFormationOffsets

function CalculateFormationOffsets()
{
	local int i;

	// End:0x4A
	if(__NFUN_152__(PreCalFormationOffsets, 0))
	{
		__NFUN_231__("ERROR: Cannot calculate 0 or negative formation positions");
		return;
	}
	J0x4A:

	// End:0xE7 [Loop If]
	if(__NFUN_150__(FormationOffsets.Length, PreCalFormationOffsets))
	{
		i = 0;
		J0x61:

		// End:0xDD [Loop If]
		if(__NFUN_150__(i, PreCalRadials))
		{
			TraceRot.Yaw = int(__NFUN_171__(65536.0000000, __NFUN_172__(float(i), float(PreCalRadials))));
			FormationOffset = __NFUN_212__(Vector(TraceRot), __NFUN_174__(MinFormationRadius, __NFUN_171__(FormationRadius, float(Row))));
			// End:0xD3
			if(__NFUN_129__(IsNearAnotherPosition(FormationOffset)))
			{
				AddFormationOffset(FormationOffset);
			}
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x61;
		}
		__NFUN_165__(Row);
		// [Loop Continue]
		goto J0x4A;
	}
	return;
}

// obj decompile PLPawns.PLFormationManager.GetBestAnchorOffset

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

// obj decompile PLPawns.PLFormationManager.GetFormationAnchor

function GetFormationAnchor()
{
	local @NULL User;

	Anchor = __NFUN_278__(Class'PLPawns.PLFormationAnchor');
	// End:0x71
	if(__NFUN_119__(Anchor, none))
	{
		Anchor.InitializeAnchor(FormationGroundOffset, User, Target);
		Anchor.SetFormationOffset(GetBestAnchorOffset(Anchor));
		Anchor.UpdateLocation();
		AddAnchor(Anchor);
		return Anchor;
	}
	return none;
	return;
}

// obj decompile PLPawns.PLFormationManager.HasLineOfSightToTarget

function HasLineOfSightToTarget()
{
	local @NULL Position;

	// End:0x37
	if(__NFUN_119__(Anchor.FormationTarget, none))
	{
		return __NFUN_548__(Anchor.FormationTarget.Location, Position);		
	}
	else
	{
		return false;
	}
	return;
}

// obj decompile PLPawns.PLFormationManager.IsClearOfGeometry

function IsClearOfGeometry()
{
	local @NULL Position;

	i = 0;
	J0x07:

	// End:0x73 [Loop If]
	if(__NFUN_150__(i, GeometryCheckTraces))
	{
		TraceRot.Yaw = int(__NFUN_171__(65536.0000000, __NFUN_172__(float(i), float(GeometryCheckTraces))));
		EndTrace = __NFUN_215__(Position, __NFUN_212__(Vector(TraceRot), FormationRadius));
		// End:0x69
		if(__NFUN_129__(__NFUN_548__(EndTrace, Position)))
		{
			return false;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	return true;
	return;
}

// obj decompile PLPawns.PLFormationManager.IsNearAnotherAnchor

function IsNearAnotherAnchor()
{
	local @NULL Position;

	i = 0;
	J0x07:

	// End:0x61 [Loop If]
	if(__NFUN_150__(i, FormationAnchors.Length))
	{
		// End:0x57
		if(__NFUN_130__(__NFUN_119__(FormationAnchors[i], IgnoreAnchor), __NFUN_176__(__NFUN_225__(__NFUN_216__(FormationAnchors[i].Location, Position)), FormationRadius)))
		{
			return true;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	return false;
	return;
}

// obj decompile PLPawns.PLFormationManager.IsNearAnotherPosition

function IsNearAnotherPosition()
{
	local @NULL Position;

	i = 0;
	J0x07:

	// End:0x47 [Loop If]
	if(__NFUN_150__(i, FormationOffsets.Length))
	{
		// End:0x3D
		if(__NFUN_176__(__NFUN_225__(__NFUN_216__(Position, FormationOffsets[i])), __NFUN_171__(FormationRadius, float(2))))
		{
			return true;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	return false;
	return;
}

// obj decompile PLPawns.PLFormationManager.PopulateBlockingVolumes

function PopulateBlockingVolumes()
{
	local @NULL FormationBlockingVolume;

	// End:0x33
	foreach __NFUN_304__(Class'PLPawns.PLFormationBlockingVolume', FormationBlockingVolume)
	{
		FormationBlockingVolumes.Insert(FormationBlockingVolumes.Length, 1);
		FormationBlockingVolumes[__NFUN_147__(FormationBlockingVolumes.Length, 1)] = FormationBlockingVolume;		
	}	
	return;
}

// obj decompile PLPawns.PLFormationManager.PostBeginPlay

simulated function PostBeginPlay()
{
	super.PostBeginPlay();
	CalculateFormationOffsets();
	PopulateBlockingVolumes();
	__NFUN_280__(FormationUpdateInterval, true);
	return;
}

// obj decompile PLPawns.PLFormationManager.RemoveAnchor

function RemoveAnchor()
{
	local @NULL Anchor;

	i = 0;
	J0x07:

	// End:0x42 [Loop If]
	if(__NFUN_150__(i, FormationAnchors.Length))
	{
		// End:0x38
		if(__NFUN_114__(FormationAnchors[i], Anchor))
		{
			FormationAnchors.Remove(i, 1);
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	Anchor.__NFUN_279__();
	return;
}

// obj decompile PLPawns.PLFormationManager.SetBlockingVolumeCollision

function SetBlockingVolumeCollision()
{
	local bool bNewBlock;

	i = 0;
	J0x07:

	// End:0x3C [Loop If]
	if(__NFUN_150__(i, FormationBlockingVolumes.Length))
	{
		FormationBlockingVolumes[i].SetBlocksTraces(bNewBlock);
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	return;
}

// obj decompile PLPawns.PLFormationManager.Timer

function Timer()
{
	UpdateAnchors();
	return;
}

// obj decompile PLPawns.PLFormationManager.UpdateAnchors

function UpdateAnchors()
{
	local int i;

	SetBlockingVolumeCollision(true);
	i = 0;
	J0x0E:

	// End:0x62 [Loop If]
	if(__NFUN_150__(i, FormationAnchors.Length))
	{
		Anchor = FormationAnchors[i];
		Anchor.SetFormationOffset(GetBestAnchorOffset(Anchor));
		Anchor.UpdateLocation();
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x0E;
	}
	SetBlockingVolumeCollision(false);
	return;
}

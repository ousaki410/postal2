Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.Limb.CutInHalf'
function CutInHalf()
{
	local @NULL instigatedBy;

	// End:0x3C3
	if(bCanCutInHalf)
	{
		// End:0x37
		if(__NFUN_119__(AWDude(instigatedBy), none))
		{
			AWDude(instigatedBy).CutLimb(AWPerson(Owner));
		}
		OrigSkin = Skins[0];
		__NFUN_229__(Rotation, X, Y, Z);
		__NFUN_278__(Class'BasePeople.LimbExplode', self,, Location);
		__NFUN_267__(__NFUN_215__(Location, __NFUN_213__(__NFUN_171__(float(2), CollisionRadius), X)));
		FirstHalf = __NFUN_278__(Class, Owner,, __NFUN_216__(Location, __NFUN_213__(__NFUN_171__(float(2), CollisionRadius), X)), Rotation);
		GiveMomentum(__NFUN_215__(__NFUN_213__(SplitMag, __NFUN_215__(X, vect(0.0000000, 0.0000000, 0.5000000))), __NFUN_212__(Velocity, Mass)));
		// End:0x116
		if(__NFUN_119__(FirstHalf, none))
		{
			FirstHalf.bCanCutInHalf = false;
			FirstHalf.SetLimbToDissolve(TimeTillDissolve);
		}
		bCanCutInHalf = false;
		// End:0x179
		if(__NFUN_114__(StaticMesh, Meshes[int(LeftArmI)]))
		{
			// End:0x15F
			if(__NFUN_119__(FirstHalf, none))
			{
				FirstHalf.SetStaticMesh(Meshes[__NFUN_146__(int(LeftArmI), 1)]);
			}
			SetStaticMesh(Meshes[__NFUN_146__(int(LeftArmI), 2)]);			
		}
		else
		{
			// End:0x1D4
			if(__NFUN_114__(StaticMesh, Meshes[int(RightArmI)]))
			{
				// End:0x1BA
				if(__NFUN_119__(FirstHalf, none))
				{
					FirstHalf.SetStaticMesh(Meshes[__NFUN_146__(int(RightArmI), 1)]);
				}
				SetStaticMesh(Meshes[__NFUN_146__(int(RightArmI), 2)]);				
			}
			else
			{
				// End:0x22F
				if(__NFUN_114__(StaticMesh, Meshes[int(LeftLegI)]))
				{
					// End:0x215
					if(__NFUN_119__(FirstHalf, none))
					{
						FirstHalf.SetStaticMesh(Meshes[__NFUN_146__(int(LeftLegI), 1)]);
					}
					SetStaticMesh(Meshes[__NFUN_146__(int(LeftLegI), 2)]);					
				}
				else
				{
					// End:0x28A
					if(__NFUN_114__(StaticMesh, Meshes[int(RightLegI)]))
					{
						// End:0x270
						if(__NFUN_119__(FirstHalf, none))
						{
							FirstHalf.SetStaticMesh(Meshes[__NFUN_146__(int(RightLegI), 1)]);
						}
						SetStaticMesh(Meshes[__NFUN_146__(int(RightLegI), 2)]);						
					}
					else
					{
						// End:0x2E5
						if(__NFUN_114__(StaticMesh, SleeveMeshes[int(LeftLegI)]))
						{
							// End:0x2CB
							if(__NFUN_119__(FirstHalf, none))
							{
								FirstHalf.SetStaticMesh(SleeveMeshes[__NFUN_146__(int(LeftLegI), 1)]);
							}
							SetStaticMesh(SleeveMeshes[__NFUN_146__(int(LeftLegI), 2)]);							
						}
						else
						{
							// End:0x33D
							if(__NFUN_114__(StaticMesh, SleeveMeshes[int(RightLegI)]))
							{
								// End:0x326
								if(__NFUN_119__(FirstHalf, none))
								{
									FirstHalf.SetStaticMesh(SleeveMeshes[__NFUN_146__(int(RightLegI), 1)]);
								}
								SetStaticMesh(SleeveMeshes[__NFUN_146__(int(RightLegI), 2)]);
							}
						}
					}
				}
			}
		}
		// End:0x3B4
		if(__NFUN_119__(FirstHalf, none))
		{
			FirstHalf.SetupLimb(Skins[0], AmbientGlow, Rotation, bFat, bFemale, bPants);
			FirstHalf.GiveMomentum(__NFUN_215__(__NFUN_213__(SplitMag, __NFUN_215__(__NFUN_211__(X), vect(0.0000000, 0.0000000, 0.5000000))), __NFUN_212__(Velocity, Mass)));
		}
		Skins[0] = OrigSkin;
		return true;
	}
	return false;
	return;
}

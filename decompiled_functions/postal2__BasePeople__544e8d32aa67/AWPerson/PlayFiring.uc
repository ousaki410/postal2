Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWPerson.PlayFiring'
simulated function PlayFiring()
{
	local float Rate;

	StandingStill = __NFUN_130__(NoLegMotion(), __NFUN_132__(__NFUN_129__(bPlayer), __NFUN_130__(__NFUN_119__(Controller, none), __NFUN_142__(Controller.DesiredRotation, Controller.Rotation))));
	wstyle = GetWeaponFiringStyle();
	// End:0x259
	if(__NFUN_254__(FiringMode, 'FISTS'))
	{
		// End:0x95
		if(StandingStill)
		{
			AnimBlendParams(13, 1.0000000, 0.0000000, 0.0000000, 'MALE01 spine1');
			WeaponBlendTime = 0.0500000;
		}
		// End:0x256
		if(__NFUN_119__(FistsWeapon(Weapon), none))
		{
			// End:0x137
			if(bIsFat)
			{
				switch(FistsWeapon(Weapon).ThirdAnimUsed)
				{
					// End:0xDE
					case 0:
						__NFUN_259__('fat_fist_left_jab', Rate, 0.1000000, 13);
						// End:0x134
						break;
					// End:0xF9
					case 1:
						__NFUN_259__('fat_fist_left_hook', Rate, 0.1000000, 13);
						// End:0x134
						break;
					// End:0x115
					case 2:
						__NFUN_259__('fat_fist_right_jab', Rate, 0.1000000, 13);
						// End:0x134
						break;
					// End:0x131
					case 3:
						__NFUN_259__('fat_fist_right_hook', Rate, 0.1000000, 13);
						// End:0x134
						break;
					// End:0xFFFF
					default:
						break;
				}				
			}
			else
			{
				// End:0x1D0
				if(__NFUN_154__(int(CharacterType), int(4)))
				{
					switch(FistsWeapon(Weapon).ThirdAnimUsed)
					{
						// End:0x177
						case 0:
							__NFUN_259__('mini_fist_left_jab', Rate, 0.1000000, 13);
							// End:0x1CD
							break;
						// End:0x192
						case 1:
							__NFUN_259__('mini_fist_left_hook', Rate, 0.1000000, 13);
							// End:0x1CD
							break;
						// End:0x1AE
						case 2:
							__NFUN_259__('mini_fist_right_jab', Rate, 0.1000000, 13);
							// End:0x1CD
							break;
						// End:0x1CA
						case 3:
							__NFUN_259__('mini_fist_right_hook', Rate, 0.1000000, 13);
							// End:0x1CD
							break;
						// End:0xFFFF
						default:
							break;
					}					
				}
				else
				{
					switch(FistsWeapon(Weapon).ThirdAnimUsed)
					{
						// End:0x200
						case 0:
							__NFUN_259__('fist_left_jab', Rate, 0.1000000, 13);
							// End:0x256
							break;
						// End:0x21B
						case 1:
							__NFUN_259__('fist_left_hook', Rate, 0.1000000, 13);
							// End:0x256
							break;
						// End:0x237
						case 2:
							__NFUN_259__('fist_right_jab', Rate, 0.1000000, 13);
							// End:0x256
							break;
						// End:0x253
						case 3:
							__NFUN_259__('fist_right_hook', Rate, 0.1000000, 13);
							// End:0x256
							break;
						// End:0xFFFF
						default:
							break;
					}
				}
			}
		}
		else
		{			
		}/* !MISMATCHING REMOVE, tried If got Type:Else Position:0x256! */
		else
		{
			super(P2MoCapPawn).PlayFiring(Rate, FiringMode);
		}
		return;
	}/* !MISMATCHING REMOVE, tried Else got Type:If Position:0x056! */
}

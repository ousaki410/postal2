Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWPerson.PlayWeaponDown'
function PlayWeaponDown()
{
	local byte wstyle;

	wstyle = GetWeaponSwitchStyle();
	// End:0x25
	if(__NFUN_119__(MyWeapAttach, none))
	{
		wpattach = MyWeapAttach;		
	}
	else
	{
		// End:0x49
		if(__NFUN_119__(Weapon, none))
		{
			wpattach = WeaponAttachment(Weapon.ThirdPersonActor);
		}
	}
	// End:0xF9
	if(__NFUN_130__(__NFUN_119__(wpattach, none), __NFUN_254__(wpattach.FiringMode, 'FISTS')))
	{
		AnimEndSwitch();
		AnimBlendParams(13, 1.0000000, 0.1000000, 0.0000000, 'MALE01 spine1');
		WeaponBlendTime = 0.1000000;
		// End:0xBB
		if(bIsFat)
		{
			__NFUN_259__('fat_fist_unload', 1.5000000, 0.1000000, 13);			
		}
		else
		{
			// End:0xE2
			if(__NFUN_154__(int(CharacterType), int(4)))
			{
				__NFUN_259__('mini_fist_unload', 1.5000000, 0.1000000, 13);				
			}
			else
			{
				__NFUN_259__('fist_unload', 1.5000000, 0.1000000, 13);
			}
		}		
	}
	else
	{
		super(P2MoCapPawn).PlayWeaponDown();
	}
	return;
}

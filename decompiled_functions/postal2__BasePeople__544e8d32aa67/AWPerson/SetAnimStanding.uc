Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWPerson.SetAnimStanding'
simulated function SetAnimStanding()
{
	local byte hold;

	// End:0x2B
	if(__NFUN_130__(__NFUN_119__(PlayerController(Controller), none), PlayerController(Controller).bIsTyping))
	{
		return;
	}
	hold = GetWeaponHoldStyle();
	// End:0x50
	if(__NFUN_119__(MyWeapAttach, none))
	{
		wpattach = MyWeapAttach;		
	}
	else
	{
		// End:0x74
		if(__NFUN_119__(Weapon, none))
		{
			wpattach = WeaponAttachment(Weapon.ThirdPersonActor);
		}
	}
	// End:0xEB
	if(__NFUN_130__(__NFUN_119__(wpattach, none), __NFUN_254__(wpattach.FiringMode, 'FISTS')))
	{
		// End:0xB5
		if(bIsFat)
		{
			LoopIfNeeded('fat_fist_Idle', 1.0000000);			
		}
		else
		{
			// End:0xD8
			if(__NFUN_154__(int(CharacterType), int(4)))
			{
				LoopIfNeeded('mini_fist_idle', 1.0000000);				
			}
			else
			{
				LoopIfNeeded('fist_idle', 1.0000000);
			}
		}		
	}
	else
	{
		super(P2MoCapPawn).SetAnimStanding();
	}
	return;
}

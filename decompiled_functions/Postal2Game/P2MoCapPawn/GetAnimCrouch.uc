Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2MoCapPawn.GetAnimCrouch'
simulated function GetAnimCrouch()
{
	local name ReturnValue;

	hold = GetWeaponHoldStyle();
	// End:0xEF
	if(__NFUN_130__(__NFUN_155__(int(hold), int(0)), __NFUN_154__(int(mood), int(2))))
	{
		switch(GetWeaponHoldStyle())
		{
			// End:0x49
			case 1:
				nameAnim = 'cs_shoot_loop';
				// End:0xEC
				break;
			// End:0x5C
			case 2:
				nameAnim = 'cb2_base_singleframe';
				// End:0xEC
				break;
			// End:0x6F
			case 3:
				nameAnim = 'cb3_base_singleframe';
				// End:0xEC
				break;
			// End:0x74
			case 4:
			// End:0x87
			case 5:
				nameAnim = 'cd_base_singleframe';
				// End:0xEC
				break;
			// End:0x8C
			case 6:
			// End:0x9F
			case 7:
				nameAnim = 'cs_shoot_loop';
				// End:0xEC
				break;
			// End:0xB2
			case 8:
				nameAnim = 'c_base_pose';
				// End:0xEC
				break;
			// End:0xC5
			case 9:
				nameAnim = 'c_base_pose';
				// End:0xEC
				break;
			// End:0xCA
			case 0:
			// End:0xFFFF
			default:
				__NFUN_232__("Unknown EWeaponHoldStyle");
				// End:0xEC
				break;
				break;
		}		
	}
	else
	{
		// End:0x127
		if(__NFUN_130__(__NFUN_119__(PersonController(Controller), none), PersonController(Controller).IsBegging()))
		{
			nameAnim = GetAnimCrouchBeggingIdle();			
		}
		else
		{
			nameAnim = 'c_base_pose';
		}
	}
	return nameAnim;
	return;
}

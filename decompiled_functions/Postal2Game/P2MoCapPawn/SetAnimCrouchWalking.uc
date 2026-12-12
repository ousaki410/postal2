Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2MoCapPawn.SetAnimCrouchWalking'
simulated function SetAnimCrouchWalking()
{
	local byte hold;

	WalkingPct = default.WalkingPct;
	MovementPct = default.MovementPct;
	hold = GetWeaponHoldStyle();
	// End:0x32B
	if(__NFUN_130__(__NFUN_155__(int(hold), int(0)), __NFUN_154__(int(mood), int(2))))
	{
		switch(GetWeaponHoldStyle())
		{
			// End:0xA2
			case 1:
				TurnLeftAnim = GetAnimCrouch();
				TurnRightAnim = GetAnimCrouch();
				MovementAnims[0] = 'cs_walk';
				MovementAnims[1] = 'cs_walk';
				MovementAnims[2] = 'cs_strafel';
				MovementAnims[3] = 'cs_strafer';
				// End:0x328
				break;
			// End:0xF8
			case 2:
				TurnLeftAnim = GetAnimCrouch();
				TurnRightAnim = GetAnimCrouch();
				MovementAnims[0] = 'cb2_walk';
				MovementAnims[1] = 'cb2_walk';
				MovementAnims[2] = 'cb2_strafel';
				MovementAnims[3] = 'cb2_strafer';
				// End:0x328
				break;
			// End:0x14E
			case 3:
				TurnLeftAnim = GetAnimCrouch();
				TurnRightAnim = GetAnimCrouch();
				MovementAnims[0] = 'cb3_walk';
				MovementAnims[1] = 'cb3_walk';
				MovementAnims[2] = 'cb3_strafel';
				MovementAnims[3] = 'cb3_strafer';
				// End:0x328
				break;
			// End:0x153
			case 4:
			// End:0x1A9
			case 5:
				TurnLeftAnim = GetAnimCrouch();
				TurnRightAnim = GetAnimCrouch();
				MovementAnims[0] = 'cd_walk';
				MovementAnims[1] = 'cd_walk';
				MovementAnims[2] = 'cd_strafel';
				MovementAnims[3] = 'cd_strafer';
				// End:0x328
				break;
			// End:0x1FF
			case 6:
				TurnLeftAnim = GetAnimCrouch();
				TurnRightAnim = GetAnimCrouch();
				MovementAnims[0] = 'cs_walk';
				MovementAnims[1] = 'cs_walk';
				MovementAnims[2] = 'cs_strafel';
				MovementAnims[3] = 'cs_strafer';
				// End:0x328
				break;
			// End:0x255
			case 7:
				TurnLeftAnim = GetAnimCrouch();
				TurnRightAnim = GetAnimCrouch();
				MovementAnims[0] = 'cs_walk';
				MovementAnims[1] = 'cs_walk';
				MovementAnims[2] = 'cs_strafel';
				MovementAnims[3] = 'cs_strafer';
				// End:0x328
				break;
			// End:0x2AB
			case 8:
				TurnLeftAnim = GetAnimCrouch();
				TurnRightAnim = GetAnimCrouch();
				MovementAnims[0] = 'c_walk';
				MovementAnims[1] = 'c_walk';
				MovementAnims[2] = 'cs_strafel';
				MovementAnims[3] = 'cs_strafer';
				// End:0x328
				break;
			// End:0x301
			case 9:
				TurnLeftAnim = GetAnimCrouch();
				TurnRightAnim = GetAnimCrouch();
				MovementAnims[0] = 'c_walk';
				MovementAnims[1] = 'c_walk';
				MovementAnims[2] = 'cs_strafel';
				MovementAnims[3] = 'cs_strafer';
				// End:0x328
				break;
			// End:0x306
			case 0:
			// End:0xFFFF
			default:
				__NFUN_232__("Unknown EWeaponHoldStyle");
				// End:0x328
				break;
				break;
		}		
	}
	else
	{
		TurnLeftAnim = 'c_walk';
		TurnRightAnim = 'c_walk';
		MovementAnims[0] = 'c_walk';
		MovementAnims[1] = 'c_walk';
		MovementAnims[2] = 'c_strafel';
		MovementAnims[3] = 'c_strafer';
	}
	return;
}

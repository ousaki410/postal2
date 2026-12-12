Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.AWPostalDude.SetAnimRunning'
simulated function SetAnimRunning()
{
	local byte hold;

	bUseSuper = true;
	// End:0xD0
	if(__NFUN_114__(MyBodyFire, none))
	{
		hold = GetWeaponHoldStyle();
		// End:0xD0
		if(__NFUN_130__(__NFUN_155__(int(hold), int(0)), __NFUN_154__(int(mood), int(2))))
		{
			switch(GetWeaponHoldStyle())
			{
				// End:0xCD
				case 1:
					useanim1 = 'ss_run3';
					TurnLeftAnim = 'ss_base_singleframe';
					TurnRightAnim = 'ss_base_singleframe';
					MovementAnims[0] = useanim1;
					// End:0x99
					if(__NFUN_129__(AllowBackpeddle()))
					{
						MovementAnims[1] = MovementAnims[0];						
					}
					else
					{
						MovementAnims[1] = 'ss_runback';
					}
					MovementAnims[2] = 'ss_strafel';
					MovementAnims[3] = 'ss_strafer';
					bUseSuper = false;
					// End:0xD0
					break;
				// End:0xFFFF
				default:
					break;
			}
		}
		else
		{
		}/* !MISMATCHING REMOVE, tried If got Type:Else Position:0x0D0! */
		// End:0xDF
		if(bUseSuper)
		{
			super(P2MoCapPawn).SetAnimRunning();
		}
		return;
	}/* !MISMATCHING REMOVE, tried Else got Type:If Position:0x008! */
}

Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.EasterBunny.SetAnimRunning'
simulated function SetAnimRunning()
{
	TurnLeftAnim = 'None';
	TurnRightAnim = 'None';
	// End:0x18C
	if(__NFUN_119__(EasterBunnyController, none))
	{
		// End:0xB6
		if(EasterBunnyController.bGrappleAttack)
		{
			BaseMovementRate = __NFUN_171__(default.GroundSpeed, GrappleRunAnimCoef);
			MovementAnims[0] = EasterBunnyController.GrappleRunAnim.Anim;
			MovementAnims[1] = EasterBunnyController.GrappleRunAnim.Anim;
			MovementAnims[2] = EasterBunnyController.GrappleRunAnim.Anim;
			MovementAnims[3] = EasterBunnyController.GrappleRunAnim.Anim;			
		}
		else
		{
			// End:0x14B
			if(EasterBunnyController.bFinisherAttack)
			{
				BaseMovementRate = __NFUN_171__(default.GroundSpeed, FinisherRunAnimCoef);
				MovementAnims[0] = EasterBunnyController.FinisherRunAnim.Anim;
				MovementAnims[1] = EasterBunnyController.FinisherRunAnim.Anim;
				MovementAnims[2] = EasterBunnyController.FinisherRunAnim.Anim;
				MovementAnims[3] = EasterBunnyController.FinisherRunAnim.Anim;				
			}
			else
			{
				BaseMovementRate = default.GroundSpeed;
				MovementAnims[0] = 's_run2';
				MovementAnims[1] = 's_run2';
				MovementAnims[2] = 's_run2';
				MovementAnims[3] = 's_run2';
			}
		}
	}
	return;
}

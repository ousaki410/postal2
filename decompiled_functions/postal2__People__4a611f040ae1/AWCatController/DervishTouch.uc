Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1144 Names Offset:64 Exports Count:1301 Exports Offset:263546 Imports Count:594 Imports Offset:258245
GUID:F920C55D48D6FE3516F41C9FF715B4F8
Generations Count:1
Performing command: 'obj decompile People.AWCatController.DervishTouch'
function DervishTouch()
{
	local @NULL Other;

	// End:0x293
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(Pawn, none), __NFUN_129__(Pawn.bDeleteMe)), __NFUN_129__(bDeleteMe)))
	{
		// End:0x221
		if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_114__(AttachPawn, none), __NFUN_114__(PreciousLimb, none)), __NFUN_119__(Pawn(Other), none)), __NFUN_151__(Pawn(Other).Health, 0)), __NFUN_114__(CatPawn(Other), none)), __NFUN_132__(__NFUN_132__(__NFUN_129__(MyPawn.bPlayerIsFriend), __NFUN_114__(Dude(Other), none)), __NFUN_114__(AWDude(Other), none))))
		{
			SetAttacker(FPSPawn(Other));
			// End:0x14A
			if(__NFUN_130__(__NFUN_130__(__NFUN_130__(CanHackLegs(), __NFUN_176__(__NFUN_195__(), CatPawn(MyPawn).HackLegFreq)), __NFUN_119__(AWPerson(Other), none)), __NFUN_114__(P2Player(AWPerson(Other).Controller), none)))
			{
				TurnOnDervish();
				HackPersonLimb(AWPerson(Other));
				GotoStateSave('DervishThink');				
			}
			else
			{
				AttachPawn = FPSPawn(Other);
				// End:0x1AC
				if(__NFUN_130__(AttachPawn.IsPlayerPawn(), __NFUN_119__(P2Player(AttachPawn.Controller), none)))
				{
					P2Player(AttachPawn.Controller).AttachedCat = MyPawn;					
				}
				else
				{
					// End:0x1F9
					if(__NFUN_130__(__NFUN_119__(Bystanders(AttachPawn), none), __NFUN_119__(BystanderController(AttachPawn.Controller), none)))
					{
						BystanderController(AttachPawn.Controller).DervishAttack(MyPawn);
					}
				}
				TurnOnDervish();
				CatPawn(MyPawn).StartAttachDervish();
				GotoStateSave('DervishAttach');
			}			
		}
		else
		{
			// End:0x293
			if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_176__(__NFUN_195__(), CatPawn(MyPawn).GrindLimbFreq), __NFUN_119__(Limb(Other), none)), __NFUN_129__(Other.bDeleteMe)), __NFUN_114__(AttachPawn, none)), __NFUN_114__(PreciousLimb, none)))
			{
				TurnOnDervish();
				SetupGrindLimb(Limb(Other));
			}
		}
	}
	return;
}

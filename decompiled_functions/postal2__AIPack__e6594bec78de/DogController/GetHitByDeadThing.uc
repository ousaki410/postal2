Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.DogController.GetHitByDeadThing'
function GetHitByDeadThing()
{
	local @NULL DeadThing;

	// End:0x93
	if(__NFUN_132__(__NFUN_114__(Pawn(DeadThing), none), __NFUN_114__(Hero, none)))
	{
		// End:0x72
		if(__NFUN_132__(__NFUN_132__(__NFUN_176__(__NFUN_195__(), 0.6000000), __NFUN_119__(AnimalPawn(KickerPawn), none)), __NFUN_130__(__NFUN_114__(Hero, KickerPawn), __NFUN_151__(HeroLove, 0))))
		{
			Focus = KickerPawn;
			GotoStateSave('Growling');			
		}
		else
		{
			// End:0x93
			if(__NFUN_119__(KickerPawn, none))
			{
				SetAttacker(KickerPawn);
				GotoStateSave('AttackTarget');
			}
		}
	}
	return;
}

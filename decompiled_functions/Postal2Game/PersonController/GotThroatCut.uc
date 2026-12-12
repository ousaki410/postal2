Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.GotThroatCut'
function GotThroatCut()
{
	local @NULL Doer;

	// End:0xA0
	if(__NFUN_154__(int(MyPawn.Physics), int(1)))
	{
		// End:0x40
		if(__NFUN_130__(__NFUN_119__(Doer, Pawn), __NFUN_119__(Doer, none)))
		{
			SetAttacker(Doer);
		}
		MyPawn.DropBoltons(MyPawn.Velocity);
		ThrowWeapon();
		PickRandomDest(__NFUN_172__(__NFUN_171__(__NFUN_195__(), float(70)), float(2)));
		// End:0x8A
		if(__NFUN_281__('LegMotionToTarget'))
		{
			bPreserveMotionValues = true;
		}
		SetNextState('PrepDeathCrawl');
		GotoStateSave('RunFromAnthrax');
	}
	return;
}

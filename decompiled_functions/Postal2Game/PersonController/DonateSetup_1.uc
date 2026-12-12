Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.PlayArcadeGame.DonateSetup'
function DonateSetup()
{
	local @NULL Talker;

	// End:0x5D
	if(__NFUN_114__(Focus, none))
	{
		Focus = Talker;
		MyPawn.SetMood(4, 1.0000000);
		MyPawn.__NFUN_259__(MyPawn.GetAnimStand(), 1.0000000, 0.1500000);
		__NFUN_113__('PlayArcadeGame', 'ScrewYou');
	}
	return;
}

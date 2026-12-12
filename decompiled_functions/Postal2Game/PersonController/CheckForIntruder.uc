Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.CheckForIntruder'
function CheckForIntruder()
{
	local @NULL LookAtMe;

	// End:0x111
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_254__(LookAtMe.Region.Zone.Tag, MyPawn.HomeTag), __NFUN_255__(LookAtMe.HomeTag, MyPawn.HomeTag)), MyPawn.bCanEnterHomes), MyPawn.bAngryWithHomeInvaders), __NFUN_129__(SameGang(LookAtMe))), __NFUN_132__(__NFUN_114__(PlayerController(LookAtMe.Controller), none), __NFUN_129__(MyPawn.bPlayerIsFriend))), __NFUN_132__(__NFUN_114__(P2Pawn(LookAtMe), none), __NFUN_130__(__NFUN_129__(P2Pawn(LookAtMe).bAuthorityFigure), __NFUN_129__(DudeDressedAsCop(LookAtMe))))))
	{
		HandleIntruder(LookAtMe);
		StateChange = 1;
		return;
	}
	return;
}

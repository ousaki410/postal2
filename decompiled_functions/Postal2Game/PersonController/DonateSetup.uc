Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.DonateSetup'
function DonateSetup()
{
	local @NULL Talker;

	// End:0x103
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_154__(int(MyPawn.Physics), int(1)), __NFUN_119__(Attacker, Talker)), __NFUN_114__(FPSPawn(Talker).MyBodyFire, none)), __NFUN_129__(MyPawn.bMissingLimbs)))
	{
		bPreserveMotionValues = true;
		Focus = Talker;
		p2p = P2Player(Talker.Controller);
		// End:0xBD
		if(__NFUN_119__(p2p, none))
		{
			CurrentFloat = p2p.SayTime;
			p2p.InterestPawn = MyPawn;			
		}
		else
		{
			PrintStateError(__NFUN_112__(" Talker was bad in DonateSetup! ", string(Talker)));
			return;
		}
		GotoStateSave('CheckToDonate');
		StateChange = 1;
	}
	return;
}

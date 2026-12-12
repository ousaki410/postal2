Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.PatOutFire.AnimEnd'
function AnimEnd()
{
	local int Channel;

	MyPawn.AnimEnd(Channel);
	// End:0xB6
	if(__NFUN_154__(Channel, 0))
	{
		__NFUN_231__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(string(MyPawn), " done with fire anim "), string(MyPawn.MyBodyFire)), " delete "), string(MyPawn.MyBodyFire.bDeleteMe)));
		MyPawn.MyBodyFire = none;
		MyPawn.ChangeAnimation();
		// End:0xAF
		if(__NFUN_119__(Attacker, none))
		{
			__NFUN_113__('AssessAttacker');			
		}
		else
		{
			__NFUN_113__('LookAroundForTrouble');
		}
	}
	return;
}

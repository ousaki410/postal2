Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.DoKickingDamage'
function DoKickingDamage()
{
	local @NULL KickTarget;

	// End:0x16
	if(__NFUN_119__(Attacker, none))
	{
		KickTarget = Attacker;
	}
	// End:0x39
	if(__NFUN_130__(__NFUN_114__(KickTarget, none), __NFUN_119__(InterestPawn, none)))
	{
		KickTarget = InterestPawn;
	}
	// End:0x75
	if(__NFUN_119__(KickTarget, none))
	{
		// End:0x75
		if(__NFUN_177__(__NFUN_225__(__NFUN_216__(KickTarget.Location, MyPawn.Location)), KickingRadius))
		{
			KickTarget = none;
		}
	}
	return;
}

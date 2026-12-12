Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Pawn.AddHealth'
function AddHealth()
{
	local float NewHealth;

	// End:0xAC
	if(__NFUN_132__(__NFUN_176__(float(Health), HealthMax), bCanSurpassMax))
	{
		__NFUN_161__(Health, int(NewHealth));
		// End:0x69
		if(__NFUN_130__(__NFUN_177__(float(Health), HealthMax), __NFUN_129__(bCanSurpassMax)))
		{
			LeftOver = __NFUN_175__(float(Health), HealthMax);
			Health = int(HealthMax);
		}
		// End:0xAA
		if(__NFUN_119__(P2Player(Controller), none))
		{
			P2Player(Controller).AddedHealth(__NFUN_175__(NewHealth, LeftOver), bIsAddictive, Tainted, bIsFood);
		}
		return true;
	}
	return false;
	return;
}

Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.IncDeathMessageNum'
function IncDeathMessageNum()
{
	local int MaxDeathMessages;

	// End:0x135
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_177__(DamageRate, 18.0000000), __NFUN_177__(DamageTotal, float(30))), __NFUN_129__(bCommitedSuicide)), __NFUN_119__(MyPawn.DyingDamageType, Class'BaseFX.OnFireDamage')))
	{
		// End:0x71
		if(P2GameInfoSingle(Level.Game).InLudicrousMode())
		{
			MaxDeathMessages = 6;			
		}
		else
		{
			MaxDeathMessages = 3;
		}
		__NFUN_165__(P2GameInfo(Level.Game).DeathMessageUseNum);
		// End:0xDB
		if(__NFUN_153__(P2GameInfo(Level.Game).DeathMessageUseNum, MaxDeathMessages))
		{
			P2GameInfo(Level.Game).DeathMessageUseNum = 0;
		}
		ConsoleCommand(__NFUN_168__(__NFUN_168__("set ", "Postal2Game.P2GameInfo DeathMessageUseNum"), string(P2GameInfo(Level.Game).DeathMessageUseNum)));
	}
	return;
}

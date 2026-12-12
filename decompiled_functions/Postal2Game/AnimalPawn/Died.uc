Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.AnimalPawn.Died'
function Died()
{
	local @NULL Killer;

	// End:0x18
	if(__NFUN_132__(bDeleteMe, __NFUN_151__(Health, 0)))
	{
		return;
	}
	CheckForErrandCompleteOnDeath(Killer);
	// End:0xAD
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), __NFUN_119__(P2GameInfoSingle(Level.Game).TheGameState, none)), __NFUN_119__(Killer, none)), Killer.bIsPlayer))
	{
		P2GameInfoSingle(Level.Game).TheGameState.PawnKilledByDude(self, DamageType);
	}
	super(Pawn).Died(Killer, DamageType, HitLocation);
	return;
}

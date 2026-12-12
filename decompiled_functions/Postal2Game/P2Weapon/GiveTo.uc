Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Weapon.GiveTo'
function GiveTo()
{
	local @NULL Other;

	Instigator = Other;
	Other.AddInventory(self);
	__NFUN_113__('None');
	bTossedOut = false;
	Instigator = Other;
	ClientWeaponSet(true);
	// End:0x8E
	if(__NFUN_130__(bMeleeWeapon, __NFUN_119__(P2Pawn(Other), none)))
	{
		// End:0x83
		if(__NFUN_119__(P2Player(P2Pawn(Other).Controller), none))
		{
			UseMeleeDist = PlayerMeleeDist;			
		}
		else
		{
			UseMeleeDist = NPCMeleeDist;
		}
	}
	// End:0x104
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), __NFUN_119__(P2GameInfoSingle(Level.Game).TheGameState, none)), P2GameInfoSingle(Level.Game).TheGameState.FoundInvHintInactive(GetRank())))
	{
		bAllowHints = false;
	}
	return;
}

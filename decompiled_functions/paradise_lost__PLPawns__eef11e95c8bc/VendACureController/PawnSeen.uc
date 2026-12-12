Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.VendACureController.PawnSeen'
function PawnSeen()
{
	local @NULL Other;

	// End:0x35
	if(__NFUN_132__(__NFUN_132__(__NFUN_114__(VendACure, none), __NFUN_119__(VendACurePawn(Other), none)), __NFUN_152__(Other.Health, 0)))
	{
		return;
	}
	bAttackOther = false;
	bOtherIsPlayer = __NFUN_130__(__NFUN_119__(Other.Controller, none), Other.Controller.bIsPlayer);
	// End:0x8C
	if(VendACure.bRiotMode)
	{
		bAttackOther = true;
	}
	// End:0xB1
	if(__NFUN_130__(VendACure.bPlayerIsEnemy, bOtherIsPlayer))
	{
		bAttackOther = true;
	}
	// End:0xD6
	if(__NFUN_130__(VendACure.bPlayerIsFriend, bOtherIsPlayer))
	{
		bAttackOther = false;
	}
	// End:0x130
	if(__NFUN_130__(bAttackOther, __NFUN_132__(__NFUN_114__(Enemy, none), IsCloserThanEnemy(Other))))
	{
		Enemy = Other;
		// End:0x12A
		if(__NFUN_154__(int(VendACure.PawnInitialState), int(12)))
		{
			__NFUN_113__('WatchEnemy');			
		}
		else
		{
			GotoAttackState();
		}
	}
	// End:0x13D
	if(__NFUN_119__(Enemy, none))
	{
		return;
	}
	// End:0x191
	if(__NFUN_130__(__NFUN_130__(__NFUN_114__(InterestPawn, none), __NFUN_129__(HasTalkedTo(Other))), __NFUN_176__(__NFUN_225__(__NFUN_216__(Other.Location, Pawn.Location)), TalkAbandonRadius)))
	{
		GotoTalkState(Other);
	}
	return;
}

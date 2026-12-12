Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWCowBossPawn.PlayTakeHit'
function PlayTakeHit()
{
	local @NULL HitLoc;

	// End:0x35
	if(__NFUN_132__(__NFUN_132__(__NFUN_258__(DamageType, Class'BaseFX.BurnedDamage'), __NFUN_114__(DamageType, Class'BaseFX.OnFireDamage')), __NFUN_258__(DamageType, Class'BaseFX.AnthDamage')))
	{
		return;
	}
	BlendAlpha = 0.2000000;
	BlendTime = 0.2000000;
	AnimBlendParams(12, BlendAlpha);
	switch(__NFUN_167__(3))
	{
		// End:0x75
		case 0:
			__NFUN_294__(GetAnimStand(), 0.1000000, 12);
			// End:0xA5
			break;
		// End:0x8B
		case 1:
			__NFUN_294__('cb_takehit1', 0.1000000, 12);
			// End:0xA5
			break;
		// End:0xA2
		case 2:
			__NFUN_294__('cb_takehit2', 0.1000000, 12);
			// End:0xA5
			break;
		// End:0xFFFF
		default:
			break;
	}
	super(Pawn).PlayTakeHit(HitLoc, Damage, DamageType);
	return;
}

Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.PartnerController.AdjustAim'
function AdjustAim()
{
	local @NULL FiredAmmunition;

	// End:0xB0
	if(__NFUN_119__(AttackTarget, none))
	{
		// End:0x95
		if(__NFUN_130__(__NFUN_130__(__NFUN_132__(__NFUN_119__(ShotGunWeapon(Pawn.Weapon), none), __NFUN_119__(RifleWeapon(Pawn.Weapon), none)), __NFUN_119__(P2MoCapPawn(AttackTarget), none)), __NFUN_119__(P2MoCapPawn(AttackTarget).myHead, none)))
		{
			return Rotator(__NFUN_216__(P2MoCapPawn(AttackTarget).myHead.Location, projStart));			
		}
		else
		{
			return Rotator(__NFUN_216__(AttackTarget.Location, projStart));
		}		
	}
	else
	{
		return Pawn.Rotation;
	}
	return;
}

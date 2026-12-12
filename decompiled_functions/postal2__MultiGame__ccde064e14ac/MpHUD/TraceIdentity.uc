Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1334 Names Offset:64 Exports Count:1313 Exports Offset:230623 Imports Count:422 Imports Offset:226841
GUID:01D2E5AD449C698CC8F428BCC8627B0E
Generations Count:1
Performing command: 'obj decompile MultiGame.MpHUD.TraceIdentity'
simulated function TraceIdentity()
{
	local @NULL Canvas;

	// End:0x27
	if(__NFUN_132__(__NFUN_114__(PawnOwner, none), __NFUN_119__(PawnOwner, PlayerOwner.Pawn)))
	{
		return false;
	}
	StartTrace = PawnOwner.Location;
	__NFUN_184__(StartTrace.Z, PawnOwner.BaseEyeHeight);
	EndTrace = __NFUN_215__(StartTrace, __NFUN_212__(Vector(PlayerOwner.Rotation), 2048.0000000));
	Other = __NFUN_277__(HitLocation, HitNormal, EndTrace, StartTrace, true);
	// End:0xAD
	if(__NFUN_180__(IdentityFadeTime, 0.0000000))
	{
		IdentityTarget = none;
	}
	// End:0x118
	if(__NFUN_119__(Pawn(Other), none))
	{
		// End:0x115
		if(__NFUN_130__(__NFUN_119__(Pawn(Other).PlayerReplicationInfo, none), __NFUN_129__(Other.bHidden)))
		{
			IdentityTarget = MpPlayerReplicationInfo(Pawn(Other).PlayerReplicationInfo);
			IdentityFadeTime = IdentityFadeDuration;
		}		
	}
	else
	{
		// End:0x13A
		if(__NFUN_130__(__NFUN_119__(Other, none), SpecialIdentity(Canvas, Other)))
		{
			return false;
		}
	}
	// End:0x16F
	if(__NFUN_132__(__NFUN_132__(__NFUN_180__(IdentityFadeTime, 0.0000000), __NFUN_114__(IdentityTarget, none)), __NFUN_122__(IdentityTarget.PlayerName, "")))
	{
		return false;
	}
	return true;
	return;
}

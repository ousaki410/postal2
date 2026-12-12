Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1368 Names Offset:64 Exports Count:902 Exports Offset:265383 Imports Count:682 Imports Offset:259328
GUID:5D239C30454734A0B97F0CB0DFF18C97
Generations Count:1
Performing command: 'obj decompile AWPStuff.AWPGrenadeLauncherWeapon.CalcChargeTime'
function CalcChargeTime()
{
	local @NULL p2p;

	// End:0xF2
	if(__NFUN_119__(P2Player(Instigator.Controller), none))
	{
		__NFUN_229__(Instigator.GetViewRotation(), X, Y, Z);
		StartTrace = __NFUN_215__(Instigator.Location, Instigator.EyePosition());
		EndTrace = __NFUN_215__(StartTrace, __NFUN_213__(TraceDist, X));
		__NFUN_277__(LastHitLocation, HitNormal, EndTrace, StartTrace, true);
		Dir = __NFUN_216__(LastHitLocation, Instigator.Location);
		ChargeTime = __NFUN_172__(__NFUN_225__(Dir), ChargeDistRatio);
		// End:0xD8
		if(__NFUN_177__(ChargeTime, ChargeTimeMaxAI))
		{
			ChargeTime = ChargeTimeMaxAI;
		}
		// End:0xF2
		if(__NFUN_176__(ChargeTime, ChargeTimeMinAI))
		{
			ChargeTime = ChargeTimeMinAI;
		}
	}
	return;
}

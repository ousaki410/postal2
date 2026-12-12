Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.ACTION_ShakeCamera.InitActionFor'
function InitActionFor()
{
	local @NULL C;

	// End:0x43
	if(__NFUN_130__(__NFUN_255__(ShakeHereTag, 'None'), __NFUN_255__(ShakeHereTag, 'None')))
	{
		// End:0x42
		foreach C.__NFUN_304__(Class'Engine.Actor', ShakeHereActor, ShakeHereTag)
		{
			// End:0x42
			break;			
		}		
	}
	con = C.Level.ControllerList;
	J0x60:

	// End:0x1A4 [Loop If]
	if(__NFUN_119__(con, none))
	{
		// End:0x18D
		if(__NFUN_130__(__NFUN_130__(con.bIsPlayer, __NFUN_119__(con.Pawn, none)), __NFUN_155__(int(con.Pawn.Physics), int(2))))
		{
			// End:0x12A
			if(__NFUN_119__(ShakeHereActor, none))
			{
				usedist = __NFUN_225__(__NFUN_216__(con.Pawn.Location, ShakeHereActor.Location));
				// End:0x10E
				if(__NFUN_177__(usedist, MaxShakeDistance))
				{
					usemag = 0.0000000;					
				}
				else
				{
					usemag = __NFUN_172__(__NFUN_175__(MaxShakeDistance, usedist), MaxShakeDistance);
				}				
			}
			else
			{
				usemag = 1.0000000;
			}
			// End:0x18D
			if(__NFUN_177__(usemag, 0.0000000))
			{
				con.ShakeView(__NFUN_213__(usemag, ShakeRotMag), ShakeRotRate, __NFUN_171__(usemag, ShakeRotTime), __NFUN_213__(usemag, ShakeOffsetMag), ShakeOffsetRate, __NFUN_171__(usemag, ShakeOffsetTime));
			}
		}
		con = con.nextController;
		// [Loop Continue]
		goto J0x60;
	}
	return false;
	return;
}

Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.SlimBitchController.IsCakeInFrontOfBitch'
function IsCakeInFrontOfBitch()
{
	local bool ReturnValue;

	i = 0;
	J0x07:

	// End:0xA3 [Loop If]
	if(__NFUN_150__(i, DashSlashCakeCheckOffsets.Length))
	{
		StartTrace = Pawn.Location;
		EndTrace = __NFUN_215__(StartTrace, Class'Postal2Extras.P2EMath'.static.GetOffset(Pawn.Rotation, DashSlashCakeCheckOffsets[i]));
		Other = Pawn.__NFUN_277__(HitLocation, HitNormal, EndTrace, StartTrace, true);
		// End:0x99
		if(__NFUN_119__(SlimBitchCake(Other), none))
		{
			return true;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	Other = Pawn.__NFUN_277__(HitLocation, HitNormal, PostalDude.Location, Pawn.Location, true);
	// End:0xEE
	if(__NFUN_119__(SlimBitchCake(Other), none))
	{
		return true;
	}
	return false;
	return;
}

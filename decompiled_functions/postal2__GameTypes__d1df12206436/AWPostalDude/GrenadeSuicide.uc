Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.AWPostalDude.GrenadeSuicide'
function GrenadeSuicide()
{
	local @NULL Killer;

	checkcoords = GetBoneCoords('MALE01 neck');
	exploc = checkcoords.Origin;
	__NFUN_224__(exploc, __NFUN_212__(checkcoords.YAxis, float(10)));
	Notify_RemoveGrenadeHead();
	// End:0x8A
	if(P2GameInfoSingle(Level.Game).VerifySeqTime())
	{
		Exp = __NFUN_278__(Class'AWPStuff.MiniNukeHeadExplosion', self,, exploc);
		Exp.ShakeCamera(3000.0000000);		
	}
	else
	{
		Exp = __NFUN_278__(Class'FX.GrenadeHeadExplosion', self,, exploc);
		Exp.ShakeCamera(300.0000000);
	}
	// End:0xDD
	if(Class'Postal2Game.P2Player'.static.BloodMode())
	{
		ExplodeHead(exploc, vect(0.0000000, 0.0000000, 0.0000000));
	}
	Health = 0;
	Died(Killer, Class'Engine.Suicided', Location);
	return;
}

Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2109 Names Offset:64 Exports Count:961 Exports Offset:312745 Imports Count:874 Imports Offset:304892
GUID:3E7D40B949F5872DF3822F818FEC0F3F
Generations Count:1
Performing command: 'obj decompile (name_conflict)_PLGame.PLPostalDude.GrenadeSuicide'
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

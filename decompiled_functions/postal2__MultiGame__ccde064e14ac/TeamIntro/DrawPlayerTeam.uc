Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1334 Names Offset:64 Exports Count:1313 Exports Offset:230623 Imports Count:422 Imports Offset:226841
GUID:01D2E5AD449C698CC8F428BCC8627B0E
Generations Count:1
Performing command: 'obj decompile MultiGame.TeamIntro.DrawPlayerTeam'
function DrawPlayerTeam()
{
	local @NULL Canvas;

	// End:0x232
	if(__NFUN_130__(__NFUN_119__(PlayerController(Owner).PlayerReplicationInfo, none), __NFUN_119__(PlayerController(Owner).PlayerReplicationInfo.Team, none)))
	{
		Canvas.Style = 5;
		Canvas.bCenter = false;
		Canvas.Font = MyScoreboard.MyFont.GetFont(3, true, Canvas.ClipX);
		Team = 0;
		J0x9E:

		// End:0x232 [Loop If]
		if(__NFUN_150__(Team, 2))
		{
			// End:0xCF
			if(__NFUN_154__(Team, 0))
			{
				Canvas.SetDrawColor(240, 20, 20, 255);				
			}
			else
			{
				Canvas.SetDrawColor(20, 20, 240, 255);
			}
			// End:0x136
			if(__NFUN_119__(MpHUD(MyScoreboard.PlayerOwner.myHUD), none))
			{
				Fade = MpHUD(MyScoreboard.PlayerOwner.myHUD).BlinkVal;				
			}
			else
			{
				Fade = 1.0000000;
			}
			// End:0x17E
			if(__NFUN_154__(PlayerController(Owner).PlayerReplicationInfo.Team.TeamIndex, Team))
			{
				Str = YourTeamString;				
			}
			else
			{
				Str = EnemyTeamString;
			}
			Canvas.__NFUN_464__(Str, XL, YL);
			Canvas.SetPos(__NFUN_175__(__NFUN_171__(TeamLogoPX[Team], Canvas.ClipX), __NFUN_172__(XL, float(2))), Y);
			Canvas.DrawColor.A = byte(__NFUN_171__(Fade, float(255)));
			MyScoreboard.MyFont.DrawText(Canvas, Str, Fade);
			__NFUN_165__(Team);
			// [Loop Continue]
			goto J0x9E;
		}
	}
	return;
}

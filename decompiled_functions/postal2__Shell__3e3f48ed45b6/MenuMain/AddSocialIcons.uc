Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuMain.AddSocialIcons'
function AddSocialIcons()
{
	local float X;

	// End:0x0D
	if(__NFUN_129__(PlatformIsWindows()))
	{
		return;
	}
	// End:0x3D
	if(__NFUN_132__(__NFUN_180__(Root.WinWidth, float(0)), __NFUN_180__(Root.WinHeight, float(0))))
	{
		return;
	}
	X = __NFUN_171__(Root.WinWidth, 0.0200000);
	Y = __NFUN_171__(Root.WinHeight, 0.9200000);
	WebsiteIcon = ShellBitmapSocial(Root.CreateWindow(Class'Shell.ShellBitmapSocial', X, Y, float(WebsiteTexture.USize), float(WebsiteTexture.VSize)));
	WebsiteIcon.bFit = true;
	WebsiteIcon.bAlpha = false;
	WebsiteIcon.t = WebsiteTexture;
	WebsiteIcon.R.X = 0;
	WebsiteIcon.R.Y = 0;
	WebsiteIcon.R.W = WebsiteIcon.t.USize;
	WebsiteIcon.R.H = WebsiteIcon.t.VSize;
	WebsiteIcon.MyMenu = self;
	__NFUN_184__(X, float(__NFUN_146__(WebsiteIcon.t.USize, __NFUN_145__(WebsiteIcon.t.USize, 4))));
	FacebookIcon = ShellBitmapSocial(Root.CreateWindow(Class'Shell.ShellBitmapSocial', X, Y, float(FacebookTexture.USize), float(FacebookTexture.VSize)));
	FacebookIcon.bFit = true;
	FacebookIcon.bAlpha = false;
	FacebookIcon.t = FacebookTexture;
	FacebookIcon.R.X = 0;
	FacebookIcon.R.Y = 0;
	FacebookIcon.R.W = FacebookIcon.t.USize;
	FacebookIcon.R.H = FacebookIcon.t.VSize;
	FacebookIcon.MyMenu = self;
	__NFUN_184__(X, float(__NFUN_146__(FacebookIcon.t.USize, __NFUN_145__(FacebookIcon.t.USize, 4))));
	TwitterIcon = ShellBitmapSocial(Root.CreateWindow(Class'Shell.ShellBitmapSocial', X, Y, float(TwitterTexture.USize), float(TwitterTexture.VSize)));
	TwitterIcon.bFit = true;
	TwitterIcon.bAlpha = false;
	TwitterIcon.t = TwitterTexture;
	TwitterIcon.R.X = 0;
	TwitterIcon.R.Y = 0;
	TwitterIcon.R.W = TwitterIcon.t.USize;
	TwitterIcon.R.H = TwitterIcon.t.VSize;
	TwitterIcon.MyMenu = self;
	// End:0x6A2
	if(GetLevel().IsSteamBuild())
	{
		// End:0x569
		if(__NFUN_129__(GetLevel().SteamOwnsGame(707030)))
		{
			X = __NFUN_171__(Root.WinWidth, 0.0200000);
			__NFUN_185__(Y, float(255));
			Postal4Icon = ShellBitmapSocial(Root.CreateWindow(Class'Shell.ShellBitmapSocial', X, Y, 300.0000000, 235.0000000));
			Postal4Icon.bStretch = true;
			Postal4Icon.bCenter = true;
			Postal4Icon.t = Postal4Texture;
			Postal4Icon.R.X = 0;
			Postal4Icon.R.Y = 0;
			Postal4Icon.R.W = Postal4Icon.t.USize;
			Postal4Icon.R.H = Postal4Icon.t.VSize;
			Postal4Icon.MyMenu = self;			
		}
		else
		{
			// End:0x6A2
			if(__NFUN_129__(GetLevel().SteamOwnsDLC(360960)))
			{
				X = __NFUN_171__(Root.WinWidth, 0.0200000);
				__NFUN_185__(Y, float(255));
				ParadiseLostIcon = ShellBitmapSocial(Root.CreateWindow(Class'Shell.ShellBitmapSocial', X, Y, 300.0000000, 235.0000000));
				ParadiseLostIcon.bStretch = true;
				ParadiseLostIcon.bCenter = true;
				ParadiseLostIcon.t = ParadiseLostTexture;
				ParadiseLostIcon.R.X = 0;
				ParadiseLostIcon.R.Y = 0;
				ParadiseLostIcon.R.W = ParadiseLostIcon.t.USize;
				ParadiseLostIcon.R.H = ParadiseLostIcon.t.VSize;
				ParadiseLostIcon.MyMenu = self;
			}
		}
	}
	return;
}

Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:560 Names Offset:64 Exports Count:475 Exports Offset:220368 Imports Count:301 Imports Offset:217694
GUID:AADAD7E64E128855D5284181A999BED3
Generations Count:1
Performing command: 'obj decompile UDebugMenu.UDebugMenuBar.MenuItemSelected'
function MenuItemSelected()
{
	local @NULL Sender;

	Menu = UWindowPulldownMenu(Sender);
	i = UWindowPulldownMenuItem(item);
	// End:0x4E8
	if(__NFUN_119__(Menu, none))
	{
		switch(Menu)
		{
			// End:0xA8
			case Game:
				switch(i.Tag)
				{
					// End:0x67
					case 5:
						Root.ConsoleCommand("Shot");
						// End:0xA5
						break;
					// End:0x85
					case 6:
						Root.ConsoleCommand("Flush");
						// End:0xA5
						break;
					// End:0xA2
					case 8:
						Root.ConsoleCommand("Quit");
						// End:0xA5
						break;
					// End:0xFFFF
					default:
						break;
				}
				// End:0x4E8
				break;
			// End:0x136
			case RModes:
				// End:0xF1
				if(__NFUN_150__(i.Tag, 9))
				{
					Root.ConsoleCommand(__NFUN_112__("RMode ", string(i.Tag)));					
				}
				else
				{
					// End:0x133
					if(__NFUN_151__(i.Tag, 9))
					{
						Root.ConsoleCommand(__NFUN_112__("RMode ", string(__NFUN_146__(i.Tag, 3))));
					}
				}
				// End:0x4E8
				break;
			// End:0x1BA
			case Rend:
				switch(i.Tag)
				{
					// End:0x170
					case 1:
						Root.ConsoleCommand("rend blend");
						// End:0x1B7
						break;
					// End:0x192
					case 2:
						Root.ConsoleCommand("rend bone");
						// End:0x1B7
						break;
					// End:0x1B4
					case 3:
						Root.ConsoleCommand("rend skin");
						// End:0x1B7
						break;
					// End:0xFFFF
					default:
						break;
				}
				// End:0x4E8
				break;
			// End:0x2C9
			case Stats:
				switch(i.Tag)
				{
					// End:0x1F2
					case 1:
						Root.ConsoleCommand("stat All");
						// End:0x2C6
						break;
					// End:0x214
					case 2:
						Root.ConsoleCommand("stat NONE");
						// End:0x2C6
						break;
					// End:0x238
					case 4:
						Root.ConsoleCommand("stat RENDER");
						// End:0x2C6
						break;
					// End:0x25A
					case 5:
						Root.ConsoleCommand("stat GAME");
						// End:0x2C6
						break;
					// End:0x280
					case 6:
						Root.ConsoleCommand("stat HARDWARE");
						// End:0x2C6
						break;
					// End:0x2A1
					case 7:
						Root.ConsoleCommand("stat NET");
						// End:0x2C6
						break;
					// End:0x2C3
					case 8:
						Root.ConsoleCommand("stat ANIM");
						// End:0x2C6
						break;
					// End:0xFFFF
					default:
						break;
				}
				// End:0x4E8
				break;
			// End:0x3E7
			case Show:
				switch(i.Tag)
				{
					// End:0x304
					case 1:
						Root.ConsoleCommand("show Actors");
						// End:0x3E4
						break;
					// End:0x32E
					case 2:
						Root.ConsoleCommand("show StaticMeshes");
						// End:0x3E4
						break;
					// End:0x353
					case 3:
						Root.ConsoleCommand("show Terrain");
						// End:0x3E4
						break;
					// End:0x374
					case 4:
						Root.ConsoleCommand("show Fog");
						// End:0x3E4
						break;
					// End:0x395
					case 5:
						Root.ConsoleCommand("show Sky");
						// End:0x3E4
						break;
					// End:0x3BA
					case 6:
						Root.ConsoleCommand("show Coronas");
						// End:0x3E4
						break;
					// End:0x3E1
					case 7:
						Root.ConsoleCommand("show Particles");
						// End:0x3E4
						break;
					// End:0xFFFF
					default:
						break;
				}
				// End:0x4E8
				break;
			// End:0x4E5
			case KDraw:
				switch(i.Tag)
				{
					// End:0x426
					case 1:
						Root.ConsoleCommand("kdraw Collision");
						// End:0x4E2
						break;
					// End:0x44D
					case 2:
						Root.ConsoleCommand("kdraw Contacts");
						// End:0x4E2
						break;
					// End:0x475
					case 3:
						Root.ConsoleCommand("kdraw Triangles");
						// End:0x4E2
						break;
					// End:0x497
					case 4:
						Root.ConsoleCommand("kdraw Com");
						// End:0x4E2
						break;
					// End:0x4BB
					case 6:
						Root.ConsoleCommand("kdraw KStop");
						// End:0x4E2
						break;
					// End:0x4DF
					case 7:
						Root.ConsoleCommand("kdraw KStep");
						// End:0x4E2
						break;
					// End:0xFFFF
					default:
						break;
				}
				// End:0x4E8
				break;
			// End:0xFFFF
			default:
				break;
		}
	}
	else
	{
		Root.__NFUN_113__('None');
		return;
	}
}

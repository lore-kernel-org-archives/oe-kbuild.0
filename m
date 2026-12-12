Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797034289;
	b=baOo6lDH1wode5aPewv6qVB/Nz5XjTUcA7esBHH+B9F/U9kwLoKFpvxvw31LitpOj5aw
	 fmYYZQjKCnUT1DZHLOUc9V2P9QvsvVEwlAx90wVuZLf94n1TtevN8496dlSfqACz2q/87
	 XDdX4Hk67rgAS1FbOnDm4gXA6u+4BX15J5yYVkCEGo1TL9xExZMCTOvyiekRvaGuG/Bbl
	 1vw2T+2jlPsGIyIlAcowgV93uVovcOWr94Mmt9pLpVCZDSOiGeogSG7dm4KUSrAjl0ZJI
	 YUzYPg5Hn6fjLagc1CbqLSWWVlhKx1RsIOLoa5p1CuCDEhswldUYnG85kM4bNlhS4jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797034289;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=p12cFd7ez7OFnZFKkXFdJP49yBT9GIFVOldqabUl8iU=;
	b=QT9Usui0fQEXbGa13vW027nOM/+8mLp2b0XnVOdRYqm9Xx3TmZ62E/GGIpRrL889RgrM
	 rGsd9gk6gqAFZ1/8bT2c3EtZ57Otwm3Ur0twRJeN7SQ4wpCvuj3vhD35JD6bY4TnwYZjK
	 B+xTiP6C1ExBrawYgCil1yRV36V4/F1PTkujjJL1B8DMJzNKCQiXYVRSXIBeZ34AH3Z91
	 AiBCRWhdu1EfcHjMR4ckK9gu4MwnPrf7df0V113JEDgRXsO1n38TzyVTzscBseOGY6L25
	 w3PcZfFtEGyVR5UqK9lremxyTO+hsLmLyqeoRRbuC2UGhv0M72pOEm4f78fF6PbwbZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Z76PNN6i;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E032606A31A
	for <oe-kbuild@lists.linux.dev>; Sat, 12 Dec 2026 00:11:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E032606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Z76PNN6i
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797034287; x=1828570287;
  h=date:from:to:cc:subject:message-id;
  bh=p12cFd7ez7OFnZFKkXFdJP49yBT9GIFVOldqabUl8iU=;
  b=Z76PNN6icTAtBnFk3dml8XypiqF8tdpTcPq0PXGdXmS6LNuOvZYTL7Xp
   1IQXccPVptafcybHxfZKsYlSP4Rx+00k5EkGQUXsygzwBUABcdmkrrI8C
   Wc4rSaQw9fZ3ojU/i7hAkWXEczknDg7ykBkd2jCB36vFwAqmlfGIeuEbn
   /lnCL/hEsY/P/KHjBVZW/KBekAs10A1KQx47lsNtk8U2ur9fi9VnVgCYk
   0nmPuvxChZ4QJQGO6bzuTS5ZB5MfVhPRAIkw6BJFMGSBJwLbYP/nF+x5w
   ngfx2uHeXQamtlHxhD/AcRm2xZgB5GRD5s7Iydl1dJ3u/GjNQ3tJQ+cD2
   g==;
X-CSE-ConnectionGUID: PGNhPaPMT4yLVJkwX3KH5Q==
X-CSE-MsgGUID: 3/4FCmI6R8ixYsCFYlp2xA==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5938633"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="5938633"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 16:11:27 -0800
X-CSE-ConnectionGUID: G68c/t5qQlypDg+UAX3PGw==
X-CSE-MsgGUID: 4rJ17Bp3Szq8cEM3cJly4A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="15890679"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa004.fm.intel.com with ESMTP; 11 Dec 2026 16:11:25 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcAhv-0000000023D-0gjp;
	Sat, 12 Dec 2026 00:11:23 +0000
Date: Sat, 12 Dec 2026 01:11:13 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: [deller-fbdev:for-next 35/42]
 drivers/video/fbdev/via/viafbdev.c:196 viafb_check_var() warn: if statement
 not indented
Message-ID: <20261212010029.xclVd9ah-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list

Unfiltered warning: this smatch report is sent as-is and has not been
reviewed for false positives, so please treat it with due skepticism.

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: Johann Klammer <klammerj@a1.net>
CC: Helge Deller <deller@gmx.de>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/deller/linux-fbdev.git for-next
head:   bfa6febb683484f136e449d06a929e4dddc0f619
commit: 8acfbf4e0e2351d9c220592b038e67da25586348 [35/42] fbdev: viafb: add doublescan support
:::::: branch date: 4 hours ago
:::::: commit date: 5 hours ago
config: sparc-randconfig-2200-20261211 (https://download.01.org/0day-ci/archive/20261212/20261212010029.xclVd9ah-lkp@intel.com/config)
compiler: sparc-linux-gcc (GCC) 13.5.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261212010029.xclVd9ah-lkp@intel.com/

New smatch warnings:
drivers/video/fbdev/via/viafbdev.c:196 viafb_check_var() warn: if statement not indented

Old smatch warnings:
drivers/video/fbdev/via/viafbdev.c:852 viafb_cursor() error: buffer overflow 'cr_data->bak' 2048 <= 2048
drivers/video/fbdev/via/viafbdev.c:858 viafb_cursor() error: buffer overflow 'cr_data->bak' 2048 <= 2048
drivers/video/fbdev/via/viafbdev.c:859 viafb_cursor() error: buffer overflow 'cr_data->bak' 2048 <= 2049
drivers/video/fbdev/via/viafbdev.c:860 viafb_cursor() error: buffer overflow 'cr_data->bak' 2048 <= 2050

vim +196 drivers/video/fbdev/via/viafbdev.c

726abbc7957a2f drivers/video/via/viafbdev.c       Florian Tobias Schandinat 2011-03-16  185  
29b619fae69a06 drivers/video/via/viafbdev.c       Joseph Chan               2008-10-15  186  static int viafb_check_var(struct fb_var_screeninfo *var,
29b619fae69a06 drivers/video/via/viafbdev.c       Joseph Chan               2008-10-15  187  	struct fb_info *info)
29b619fae69a06 drivers/video/via/viafbdev.c       Joseph Chan               2008-10-15  188  {
726abbc7957a2f drivers/video/via/viafbdev.c       Florian Tobias Schandinat 2011-03-16  189  	int depth, refresh;
c3e25673843153 drivers/video/via/viafbdev.c       Florian Tobias Schandinat 2009-09-22  190  	struct viafb_par *ppar = info->par;
726abbc7957a2f drivers/video/via/viafbdev.c       Florian Tobias Schandinat 2011-03-16  191  	u32 line;
29b619fae69a06 drivers/video/via/viafbdev.c       Joseph Chan               2008-10-15  192  
29b619fae69a06 drivers/video/via/viafbdev.c       Joseph Chan               2008-10-15  193  	DEBUG_MSG(KERN_INFO "viafb_check_var!\n");
29b619fae69a06 drivers/video/via/viafbdev.c       Joseph Chan               2008-10-15  194  	/* Sanity check */
8acfbf4e0e2351 drivers/video/fbdev/via/viafbdev.c Johann Klammer            2026-12-10  195  	/* HW does not support interlace */
8acfbf4e0e2351 drivers/video/fbdev/via/viafbdev.c Johann Klammer            2026-12-10 @196  	if (var->vmode & FB_VMODE_INTERLACED)
29b619fae69a06 drivers/video/via/viafbdev.c       Joseph Chan               2008-10-15  197  
94715ba97508dd drivers/video/via/viafbdev.c       Florian Tobias Schandinat 2011-08-06  198  	/* the refresh rate is not important here, as we only want to know
94715ba97508dd drivers/video/via/viafbdev.c       Florian Tobias Schandinat 2011-08-06  199  	 * whether the resolution exists
94715ba97508dd drivers/video/via/viafbdev.c       Florian Tobias Schandinat 2011-08-06  200  	 */
94715ba97508dd drivers/video/via/viafbdev.c       Florian Tobias Schandinat 2011-08-06  201  	if (!viafb_get_best_mode(var->xres, var->yres, 60)) {
29b619fae69a06 drivers/video/via/viafbdev.c       Joseph Chan               2008-10-15  202  		DEBUG_MSG(KERN_INFO
29b619fae69a06 drivers/video/via/viafbdev.c       Joseph Chan               2008-10-15  203  			  "viafb: Mode %dx%dx%d not supported!!\n",
29b619fae69a06 drivers/video/via/viafbdev.c       Joseph Chan               2008-10-15  204  			  var->xres, var->yres, var->bits_per_pixel);
29b619fae69a06 drivers/video/via/viafbdev.c       Joseph Chan               2008-10-15  205  		return -EINVAL;
29b619fae69a06 drivers/video/via/viafbdev.c       Joseph Chan               2008-10-15  206  	}
29b619fae69a06 drivers/video/via/viafbdev.c       Joseph Chan               2008-10-15  207  
bd140691bda491 drivers/video/via/viafbdev.c       Florian Tobias Schandinat 2010-03-10  208  	depth = fb_get_color_depth(var, &info->fix);
bd140691bda491 drivers/video/via/viafbdev.c       Florian Tobias Schandinat 2010-03-10  209  	if (!depth)
bd140691bda491 drivers/video/via/viafbdev.c       Florian Tobias Schandinat 2010-03-10  210  		depth = var->bits_per_pixel;
29b619fae69a06 drivers/video/via/viafbdev.c       Joseph Chan               2008-10-15  211  
bd140691bda491 drivers/video/via/viafbdev.c       Florian Tobias Schandinat 2010-03-10  212  	if (depth < 0 || depth > 32)
29b619fae69a06 drivers/video/via/viafbdev.c       Joseph Chan               2008-10-15  213  		return -EINVAL;
bd140691bda491 drivers/video/via/viafbdev.c       Florian Tobias Schandinat 2010-03-10  214  	else if (!depth)
bd140691bda491 drivers/video/via/viafbdev.c       Florian Tobias Schandinat 2010-03-10  215  		depth = 24;
e17cea3cece6d3 drivers/video/via/viafbdev.c       Florian Tobias Schandinat 2010-03-10  216  	else if (depth == 15 && viafb_dual_fb && ppar->iga_path == IGA1)
e17cea3cece6d3 drivers/video/via/viafbdev.c       Florian Tobias Schandinat 2010-03-10  217  		depth = 15;
e17cea3cece6d3 drivers/video/via/viafbdev.c       Florian Tobias Schandinat 2010-03-10  218  	else if (depth == 30)
e17cea3cece6d3 drivers/video/via/viafbdev.c       Florian Tobias Schandinat 2010-03-10  219  		depth = 30;
bd140691bda491 drivers/video/via/viafbdev.c       Florian Tobias Schandinat 2010-03-10  220  	else if (depth <= 8)
bd140691bda491 drivers/video/via/viafbdev.c       Florian Tobias Schandinat 2010-03-10  221  		depth = 8;
bd140691bda491 drivers/video/via/viafbdev.c       Florian Tobias Schandinat 2010-03-10  222  	else if (depth <= 16)
bd140691bda491 drivers/video/via/viafbdev.c       Florian Tobias Schandinat 2010-03-10  223  		depth = 16;
bd140691bda491 drivers/video/via/viafbdev.c       Florian Tobias Schandinat 2010-03-10  224  	else
bd140691bda491 drivers/video/via/viafbdev.c       Florian Tobias Schandinat 2010-03-10  225  		depth = 24;
bd140691bda491 drivers/video/via/viafbdev.c       Florian Tobias Schandinat 2010-03-10  226  
bd140691bda491 drivers/video/via/viafbdev.c       Florian Tobias Schandinat 2010-03-10  227  	viafb_fill_var_color_info(var, depth);
936a3f770b8de7 drivers/video/via/viafbdev.c       Florian Tobias Schandinat 2011-06-06  228  	if (var->xres_virtual < var->xres)
936a3f770b8de7 drivers/video/via/viafbdev.c       Florian Tobias Schandinat 2011-06-06  229  		var->xres_virtual = var->xres;
936a3f770b8de7 drivers/video/via/viafbdev.c       Florian Tobias Schandinat 2011-06-06  230  
936a3f770b8de7 drivers/video/via/viafbdev.c       Florian Tobias Schandinat 2011-06-06  231  	line = ALIGN(var->xres_virtual * var->bits_per_pixel / 8,
936a3f770b8de7 drivers/video/via/viafbdev.c       Florian Tobias Schandinat 2011-06-06  232  		VIA_PITCH_SIZE);
936a3f770b8de7 drivers/video/via/viafbdev.c       Florian Tobias Schandinat 2011-06-06  233  	if (line > VIA_PITCH_MAX || line * var->yres_virtual > ppar->memsize)
29b619fae69a06 drivers/video/via/viafbdev.c       Joseph Chan               2008-10-15  234  		return -EINVAL;
29b619fae69a06 drivers/video/via/viafbdev.c       Joseph Chan               2008-10-15  235  
29b619fae69a06 drivers/video/via/viafbdev.c       Joseph Chan               2008-10-15  236  	/* Based on var passed in to calculate the refresh,
29b619fae69a06 drivers/video/via/viafbdev.c       Joseph Chan               2008-10-15  237  	 * because our driver use some modes special.
29b619fae69a06 drivers/video/via/viafbdev.c       Joseph Chan               2008-10-15  238  	 */
726abbc7957a2f drivers/video/via/viafbdev.c       Florian Tobias Schandinat 2011-03-16  239  	refresh = viafb_get_refresh(var->xres, var->yres,
726abbc7957a2f drivers/video/via/viafbdev.c       Florian Tobias Schandinat 2011-03-16  240  		get_var_refresh(var));
29b619fae69a06 drivers/video/via/viafbdev.c       Joseph Chan               2008-10-15  241  
29b619fae69a06 drivers/video/via/viafbdev.c       Joseph Chan               2008-10-15  242  	/* Adjust var according to our driver's own table */
94715ba97508dd drivers/video/via/viafbdev.c       Florian Tobias Schandinat 2011-08-06  243  	viafb_fill_var_timing_info(var,
94715ba97508dd drivers/video/via/viafbdev.c       Florian Tobias Schandinat 2011-08-06  244  		viafb_get_best_mode(var->xres, var->yres, refresh));
af29a5b1781bf6 drivers/video/via/viafbdev.c       Florian Tobias Schandinat 2010-07-23  245  	if (var->accel_flags & FB_ACCELF_TEXT &&
24b4d82e471584 drivers/video/via/viafbdev.c       Jonathan Corbet           2010-04-22  246  		!ppar->shared->vdev->engine_mmio)
af29a5b1781bf6 drivers/video/via/viafbdev.c       Florian Tobias Schandinat 2010-07-23  247  		var->accel_flags = 0;
29b619fae69a06 drivers/video/via/viafbdev.c       Joseph Chan               2008-10-15  248  
29b619fae69a06 drivers/video/via/viafbdev.c       Joseph Chan               2008-10-15  249  	return 0;
29b619fae69a06 drivers/video/via/viafbdev.c       Joseph Chan               2008-10-15  250  }
29b619fae69a06 drivers/video/via/viafbdev.c       Joseph Chan               2008-10-15  251  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

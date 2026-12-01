Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796121598;
	b=MIzYrGSilLaLyd/VDURTJpySV/5VvVn2hKP86aBg+IoFDUwYZJfUf/0FvgoCVPCZdh0a
	 bNypBC3y/7oruwToDT6v4zxouqFrTreo8jNigf01PutYKle7qLbT0Ad9kGmuDTRrMxlTf
	 W+7vkzbCfpRS1HuVgUYcaCGfhZGMQBxbP4KsJwEKaEpytGunWRT2nO17SsJnTQNcGJdn/
	 Pn+XFtBwGBYFsH0Coc9pgMnObrUNvP+gdk48ZH0FDO1j5MMI0Xp5khllgTfEjoVvtbYaJ
	 N16J+Xg/n7Pp7wx8tAWrYlSq2ozU2J2oIf3mrpeYok2DEy5dV5G0VlvbcbgaE0swRNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796121598;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=ad4tLv4exqLzlUHGZIKf5LqssC2Ut2DvCoqdIVoRTlc=;
	b=KEp2LSexcFF6FQRCzLnyD2E8heTMRAXKLW5uODjtIwy0Ffin/WDFWn3xkxthjNOYKrQ3
	 8j3KXjG4DkQWV6LCvxe4PoYZ/cW0fCvBe0HR6sjoulkzjxpNjNScyIzFEUQjOqYzx+yHD
	 zEFpyAwReYnHmle+lF2AgAl+MWSQdcRRJUVP/f/WkU+ZsVs/h/P2UYnCgDmRHuWVAazSO
	 0AEFfsIarAHlJViJFI8kIHcUEwWTEGTJQfqHC/rnFs7I0TlGubRDX+2sPXWd0/Q0jBw+u
	 g94INuQXpAfZeYrnvVhztM4hHSRM/8Qa5zwVX/SDO21Vg5+8Fru4qR05cUyCCxguP1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iQO4HTzz;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FFDA606A31A
	for <oe-kbuild@lists.linux.dev>; Tue,  1 Dec 2026 10:39:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FFDA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iQO4HTzz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796121598; x=1827657598;
  h=date:from:to:cc:subject:message-id;
  bh=ad4tLv4exqLzlUHGZIKf5LqssC2Ut2DvCoqdIVoRTlc=;
  b=iQO4HTzzrJ4oPxzPUoIdGfDro14+cwEB99N3f99oHVGKypdnzwI3mnTQ
   gqWMTRI8lQifGmrJDEkymSNKgA9X/Ix39M+EfHb4DnENmGGUkJUUYeOri
   lXZW81f3/oMCkjAZ9RbpXtAjpEN5DSAuuh01aSb+hdPpHLxn81fd0Hb+M
   axaUVvYZTeXkgd+FMpe6EIESufgdnTnck9Nt+Nse+BD2UlQsZ1pd3u+02
   z7xu4yOgHHu1ch9nxssd5D7eiCxfRDj8S39rQOXTmAWOrdNlpZK0OUca8
   U6daDnisK6+ICXNHVwPRh/KFWBI45VWqxsPOjrUy3cSKDPz4ZZ8CKCFIZ
   Q==;
X-CSE-ConnectionGUID: /TVY9IQVSVSDNIqGyBGbVQ==
X-CSE-MsgGUID: XB3GUYiBQma9tNNAqRhv1w==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4995112"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4995112"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 02:39:57 -0800
X-CSE-ConnectionGUID: Vj7kh/XcR/ayGTApeVNQaQ==
X-CSE-MsgGUID: A3xB/0zvSTW5My9Le96Xpg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="15181308"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa013.fm.intel.com with ESMTP; 01 Dec 2026 02:39:57 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYLH8-000000001co-061M;
	Tue, 01 Dec 2026 10:39:54 +0000
Date: Tue, 01 Dec 2026 11:39:51 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/clk/rockchip/clk-rk3506.c:839:9: sparse: warning:
 Initializer entry defined twice
Message-ID: <20261201113550.JFhfLLaQ-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list

:::::: 
:::::: Manual check reason: "low confidence static check first_new_problem: drivers/clk/rockchip/clk-rk3506.c:839:9: sparse: warning: Initializer entry defined twice"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Rosen Penev <rosenp@gmail.com>
CC: Heiko Stuebner <heiko@sntech.de>
CC: Brian Masney <bmasney@redhat.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   19cc08c1a6a650f8e54c0461ff198be6448f425d
commit: 7edfb7fb58ee058298e18fde76a6077ef17d19d8 clk: rockchip: allow COMPILE_TEST builds
date:   7 months ago
:::::: branch date: 13 hours ago
:::::: commit date: 7 months ago
config: arc-randconfig-r2306-20261130 (https://download.01.org/0day-ci/archive/20261201/20261201113550.JFhfLLaQ-lkp@intel.com/config)
compiler: arc-linux-gcc (GCC) 9.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261201/20261201113550.JFhfLLaQ-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 7edfb7fb58ee ("clk: rockchip: allow COMPILE_TEST builds")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261201113550.JFhfLLaQ-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/clk/rockchip/clk-rk3506.c:839:9: sparse: warning: Initializer entry defined twice
   drivers/clk/rockchip/clk-rk3506.c:843:9: sparse:   also defined here
--
>> drivers/clk/rockchip/clk-rk3576.c:1830:9: sparse: warning: Initializer entry defined twice
   drivers/clk/rockchip/clk-rk3576.c:1834:9: sparse:   also defined here
--
>> drivers/clk/rockchip/clk-rk3562.c:1071:9: sparse: warning: Initializer entry defined twice
   drivers/clk/rockchip/clk-rk3562.c:1075:9: sparse:   also defined here

vim +839 drivers/clk/rockchip/clk-rk3506.c

18191dd750e6c9 Elaine Zhang 2025-11-21  837  
18191dd750e6c9 Elaine Zhang 2025-11-21  838  static const struct of_device_id clk_rk3506_match_table[] = {
18191dd750e6c9 Elaine Zhang 2025-11-21 @839  	{
18191dd750e6c9 Elaine Zhang 2025-11-21  840  		.compatible = "rockchip,rk3506-cru",
18191dd750e6c9 Elaine Zhang 2025-11-21  841  		.data = &clk_rk3506_cru_init,
18191dd750e6c9 Elaine Zhang 2025-11-21  842  	},
18191dd750e6c9 Elaine Zhang 2025-11-21  843  	{ }
18191dd750e6c9 Elaine Zhang 2025-11-21  844  };
18191dd750e6c9 Elaine Zhang 2025-11-21  845  

:::::: The code at line 839 was first introduced by commit
:::::: 18191dd750e6c9e17fabefd09ff418dd587bcdb9 clk: rockchip: Add clock and reset driver for RK3506

:::::: TO: Elaine Zhang <zhangqing@rock-chips.com>
:::::: CC: Heiko Stuebner <heiko@sntech.de>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

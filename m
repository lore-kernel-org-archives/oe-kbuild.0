Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798219915;
	b=SHgbXlwHwgz/ynDc8+oUzCw9VvLGxtY3K8g5RoK2RYom0va/skgwqcdlHMnO5A3/nZnU
	 oOppM/xQ4dYX9Kt8UePmkpqLK+tyvIvDCU4WFTcyuFO8C9EsXnKEdfOZM0jQpQNJ8NBbW
	 QwxxVGxtK7yK7BMmpRsUo9oqCuyJW3Ut7NGZtSLyMuYaPx+yZWAk/hvZeVFijKzT98ro3
	 wdCfRs4lt0VaQXEl42gEXn0ngukKv7/7+9ScmGzSkNHtDx8RLduusb3cfBpKR/PZRevne
	 SdrIPx6OTgFRK20L0RFEZVPn1NOsHiXV+2h83Gh0lOSuv8aL1qSB1cl01IfJy0dlarg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798219915;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=jDiPPLinmmO2IYpH0ImSrU+hE8vI40eQ181otRqvClM=;
	b=jvL0CrFtO5pbelnt8cwhFyKPlwHGykNwKkxmaARkXb8vFanly2jJO+VI22ZAQg/qNn3h
	 GpzP4Z97mxXIqWthGkKA5mtb0/hCArQ7NSTij9eLGARpPncliok0i9MWPfvfKJjO2H2y5
	 jnpZOGd+YRfo1lyaFA8DZ2AvKIfaqNx3mGQ3LY3d+cP3+1R/a8T9lniMPwvAGkRbSafr4
	 H/x9yhkGiRaFU5ybjYmdOoVz11pnTklxEWa3ZWoQ1v1yCw8WYAKu6d+eOVBtYuq3190w3
	 lXMeGMYo5jQ1HX4FPVjyVJd1OghyiUon7dq0SIKgFJ/e3uhrorKMXe3uGrdVNsIJSlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="kyMeh/GD";
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73E96606A31A
	for <oe-kbuild@lists.linux.dev>; Fri, 25 Dec 2026 17:31:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73E96606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kyMeh/GD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798219915; x=1829755915;
  h=date:from:to:cc:subject:message-id;
  bh=jDiPPLinmmO2IYpH0ImSrU+hE8vI40eQ181otRqvClM=;
  b=kyMeh/GDHruHFVe1PqJSi1t/946KBlUaTKgpxBuW325FYlA7uJIkctwX
   eDbAx7bsXQBiUeknil1pZOih55uo8P6qYFrBXkSTmUooNc2JKe4U+fUJy
   Qbp8H3EvlWkZP3o7YBK7n5liXedfJciBz+tb5acdGQqFeHkEsX+ELdfC0
   n3vTPVSxqmMU71pK3f+0+B5HhF1oSJB++J4C9/cFZAQtN9nlMebidkHk+
   5bu2SCVnG5nFkG3NrM5t55ZCNvTWUf0Oh10zX1hwKqWBrQ8kw6pjv+IGp
   LznfT7SbdtYHkn2w9l6+LoUbxFhTJHAvQhATidWPRIFzZXfDAiL31mZ9W
   g==;
X-CSE-ConnectionGUID: OKDL/FW2Se+gQtXZ1uyxZQ==
X-CSE-MsgGUID: HKRtw2J5TSye1W7ueNqWtA==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7198860"
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="7198860"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 25 Dec 2026 09:31:54 -0800
X-CSE-ConnectionGUID: q9U9IUcBTGWnVSu2IxQS+Q==
X-CSE-MsgGUID: INnCjNxYS3+1U6oSnClL/g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="20055991"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa009.fm.intel.com with ESMTP; 25 Dec 2026 09:31:53 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xh98w-000000002WN-3edN;
	Fri, 25 Dec 2026 17:31:50 +0000
Date: Fri, 25 Dec 2026 18:31:24 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: sound/soc/codecs/rt1320-sdw.c:2612:2-32: opportunity for
 str_yes_no(( c5c3 == 0xf2 && c5c8 == 0x03 ))
Message-ID: <20261225182909.Q4KmW7qb-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Jack Yu <jack.yu@realtek.com>
CC: Mark Brown <broonie@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   a79543c10b2022bbe6bc557a4c2f945f3b959e9e
commit: 3f7c5730351a8c7312c09fc56796e56540018ca6 ASoC: rt1320-sdw: use ACPI SDCA init table on MSI MS-2631
date:   2 weeks ago
:::::: branch date: 24 hours ago
:::::: commit date: 2 weeks ago
config: loongarch-randconfig-r2100-20261225 (https://download.01.org/0day-ci/archive/20261225/20261225182909.Q4KmW7qb-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 68037a5bb333d0ecb0f62b846df2a4e34bf10160)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 3f7c5730351a ("ASoC: rt1320-sdw: use ACPI SDCA init table on MSI MS-2631")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261225182909.Q4KmW7qb-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> sound/soc/codecs/rt1320-sdw.c:2612:2-32: opportunity for str_yes_no(( c5c3 == 0xf2 && c5c8 == 0x03 ))

vim +2612 sound/soc/codecs/rt1320-sdw.c

3f7c5730351a8c7 Jack Yu 2026-12-03  2602  
3f7c5730351a8c7 Jack Yu 2026-12-03  2603  static void rt1320_dump_bypass_state(struct rt1320_sdw_priv *rt1320)
3f7c5730351a8c7 Jack Yu 2026-12-03  2604  {
3f7c5730351a8c7 Jack Yu 2026-12-03  2605  	unsigned int c5c3 = 0, c5c8 = 0;
3f7c5730351a8c7 Jack Yu 2026-12-03  2606  
3f7c5730351a8c7 Jack Yu 2026-12-03  2607  	regmap_read(rt1320->regmap, 0xc5c3, &c5c3);
3f7c5730351a8c7 Jack Yu 2026-12-03  2608  	regmap_read(rt1320->regmap, 0xc5c8, &c5c8);
3f7c5730351a8c7 Jack Yu 2026-12-03  2609  
3f7c5730351a8c7 Jack Yu 2026-12-03  2610  	dev_dbg(&rt1320->sdw_slave->dev, "%s: c5c3=0x%02x c5c8=0x%02x, DSP bypass: %s\n",
3f7c5730351a8c7 Jack Yu 2026-12-03  2611  		__func__, c5c3, c5c8,
3f7c5730351a8c7 Jack Yu 2026-12-03 @2612  		(c5c3 == 0xf2 && c5c8 == 0x03) ? "yes" : "no");
3f7c5730351a8c7 Jack Yu 2026-12-03  2613  }
3f7c5730351a8c7 Jack Yu 2026-12-03  2614  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

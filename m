Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796337690;
	b=CA5pWrGkdOGUGTYylSCeDRo6gQopdxYrTYsrYVPnYU9djx1aJZ7Fk4VwxDMZPUW8AUQH
	 KHBowxy5MU7bPKZ9LX0FWzLsWjH1f1HWr74Pv8iprwW214EqPshwopRedxEd7AmL2cwtT
	 apN5lwGFHmhh+/bQ7OFp4Mxej+vwxV1t998XoAla8j0eoJLrFR/o7EiOCRh/liku1Lt1v
	 ywUCx5+Pp4VVXwtaE6fOKlYIj3gD1rVfen9YP+0HsT2plbt0zB2SfniApvcrjImkTzItk
	 pAKqZm4OCkIA4KIt8qEfSEJ55R1HpcXvfokHxb8VFZlavy96GaWLpY75amPMk0z/ugg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796337690;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=u86rzlF5ceMsWktku4byCS6WfHm7UqZzBx/rPjcdmZw=;
	b=Oj36v7RzHeDEHAEjoh744/19BSLequdR0xbo3O5TEJ0RFfaaFD59V9WsU1gUeh0GyKT0
	 c3cY9NJ4XAm2obaa95SvCe77P8JmhENKfgrKb/68DLsSOOTPJqrV/pCQ7yfUm34lFx6ZV
	 qcOXHXg15SsnyeAwHHziiGcQabiINaus6rHP8JtbLdSu+/7W4QUWMJUXdVOtdc8t6W77C
	 c1A7MMYvzKJG0ZlEv5Ekaxu3MxrB6FveeXUFa3vC+6frn8lU9uG61gSef2RwwwVzxv+c+
	 V/EbeBdz8LaIL8giomKJHywRVBMVTVVsu67Uu1gSPSBdxAkuqjo+w4y95TKNJD/sFlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=icRLDsJp;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A447C606A33D
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 22:41:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A447C606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=icRLDsJp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796337690; x=1827873690;
  h=date:from:to:cc:subject:message-id;
  bh=u86rzlF5ceMsWktku4byCS6WfHm7UqZzBx/rPjcdmZw=;
  b=icRLDsJpDIMHhLwZa8XAb6smFpm6XEAMJRKmxcDkEglwXLJuVHUUHa0Z
   +Ph7WdzYh5K4tay6Gzxy29uDbBsTA3z1bY0QZTa8zsY9gzJuJOU48lF09
   /5DeUVNcVFrbZZv5jnkd9xp3jIQef57lkzSC9ZJ5doR9Ubre/61LAl49D
   edqEXPTBSw4h3inr1G+rxVxN1sAQpDvEATxYmqKHT0kiSf4Fk6ohjkotb
   nYSPVk8avBpzmA81/J3pq+fcnL1y5So9PymC4h4foT2vb5bLzvScHduum
   7yzCqjHLBteHk+iXTbXzPAvX+aJ3DLnt5/1P/CA20+WSUVowQ3tdLrfOI
   w==;
X-CSE-ConnectionGUID: KUofYF9eQ0eBUNygJjfYvQ==
X-CSE-MsgGUID: E+eOgHdoT/KEh56bGBRH1g==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5250017"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5250017"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 14:41:29 -0800
X-CSE-ConnectionGUID: F2Sy1eMiTS+UeQS6MstsxQ==
X-CSE-MsgGUID: sSqZ69JNTm+2mVQ9dtPzCA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14231687"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 03 Dec 2026 14:41:28 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZFUT-00000000400-3VlV;
	Thu, 03 Dec 2026 22:41:25 +0000
Date: Thu, 03 Dec 2026 23:40:40 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [linux-next:master 6219/15362]
 drivers/clk/mediatek/clk-mt8189-scp.c:60:9: sparse: sparse: Initializer entry
 defined twice
Message-ID: <20261203233117.TKX84rRj-lkp@intel.com>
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
:::::: Manual check reason: "sparse: Initializer entry defined twice"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: "Louis-Alexis Eyraud" <louisalexis.eyraud@collabora.com>
CC: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
CC: "Irving-CH Lin" <irving-ch.lin@mediatek.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
head:   0b5bb03d26a268f2606e3f574b277a1105136328
commit: e87051328cf23217e04236ceb6ee2ae72f6ddc45 [6219/15362] clk: mediatek: Add MT8189 scp clock support
:::::: branch date: 3 hours ago
:::::: commit date: 2 weeks ago
config: m68k-randconfig-r2308-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203233117.TKX84rRj-lkp@intel.com/config)
compiler: m68k-linux-gcc (GCC) 10.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203233117.TKX84rRj-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203233117.TKX84rRj-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/clk/mediatek/clk-mt8189-scp.c:60:9: sparse: sparse: Initializer entry defined twice
   drivers/clk/mediatek/clk-mt8189-scp.c:61:9: sparse:   also defined here

vim +60 drivers/clk/mediatek/clk-mt8189-scp.c

e87051328cf23217 Louis-Alexis Eyraud 2026-09-04  57  
e87051328cf23217 Louis-Alexis Eyraud 2026-09-04  58  static const struct of_device_id of_match_clk_mt8189_scp[] = {
e87051328cf23217 Louis-Alexis Eyraud 2026-09-04  59  	{ .compatible = "mediatek,mt8189-scp-clk", .data = &scp_mcd },
e87051328cf23217 Louis-Alexis Eyraud 2026-09-04 @60  	{ .compatible = "mediatek,mt8189-scp-i2c-clk", .data = &scp_iic_mcd },
e87051328cf23217 Louis-Alexis Eyraud 2026-09-04  61  	{ /* sentinel */ }
e87051328cf23217 Louis-Alexis Eyraud 2026-09-04  62  };
e87051328cf23217 Louis-Alexis Eyraud 2026-09-04  63  MODULE_DEVICE_TABLE(of, of_match_clk_mt8189_scp);
e87051328cf23217 Louis-Alexis Eyraud 2026-09-04  64  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

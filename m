Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796328805;
	b=gPwwGVxLp1A0bjsk+h1M+PjHwDwgU/03ouoe+H0v7L9DPcySe8kbTL6XIFnd5SDfQAGx
	 5bAg6MvpCb2VaTSXWQY4LbHkCa7jODfY1VxfQe7hSH5iREJC8cQe+48CWrVs7CS202069
	 y4Vc+6HEsGewxddXXaT7+1iNqH+G9FznPsC3FTlhN63EQSDQ018fvEoK4LeB+nfGorjIE
	 rN5F5rfBgd5k3SGlARIVNaNdEsQC1aiaj8HfPGkGzeGvf8c/CQF6kG78CO0PtNX5uomUg
	 Ke2cBNdspwiDFDKf02h4eWt11+UT2xhuXuzvurA7R2gCIKKvLRMRSGbVmxfHgcuqQig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796328805;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=5fJvjj92gEK5TLj5j3/a+v85vPu+yU7JIQU+k9o8LOc=;
	b=iLoOz5mZgSgEhwdi+pts1Jf9jEG0iRvAv6eChduADVVp9ovG2R0MrQHEms36qLzS7Q/y
	 JnFou09K97yvYn0IVHHIuqOtDCLkpuuEULiDlIb3OISm9haUwwzcQiROJXndqKXSActK0
	 Fdn4R3ADX2ddXmxdwV6/gg7L1JWD2Juqii6WB+2d6YLMDeTqdoRMN/LwHNLh/cc6xrjl4
	 4KqFPnG8CFcDc0gVi+xi6CgWZSA/cOFpxy7GzxOOfjq24RfsAKEPjQQwr11tfQXOLSrFm
	 KXTS4yg8BErZaFznXS/WdiTntub11xRQHmewImaPsGNWSAEHVHfRWRgPLGEdcDpEwag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lgnogYqW;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC585606A32C
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 20:13:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC585606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lgnogYqW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796328804; x=1827864804;
  h=date:from:to:cc:subject:message-id;
  bh=5fJvjj92gEK5TLj5j3/a+v85vPu+yU7JIQU+k9o8LOc=;
  b=lgnogYqWnG9oEe8u2R4+2LMpUv7kTCFpL7RztRlp9913LKIPuVBNHH71
   Hd59Ear8qtlQpFEWdKWzYA7SG1W+j6klkQDb2MN6RVic8bePT4AWbFDsp
   XQUPSTGi3V8vt8JaQZfuqHiANJzmqp5zA2KnSY+w3zgZNPHBWESKgNSuV
   DwyYrgYRobNI9jXYxgtweVYFWcFDzcs7W510pHrSchC7hPzwGPemnnAH8
   a2/QC0nuHDjl0VMQl2/HKgyVGAKb1+atQfbKDxuzfMn8qUqhQx3x1wipJ
   g6UVDu+HnG70Bae1EY05TFchz28T0e8CISR51c3eJrrboaLSei7ChLHKG
   Q==;
X-CSE-ConnectionGUID: 49AIu+U6R/qylAqAhcNifA==
X-CSE-MsgGUID: wQAIf/AwTnWfDAJeWqC9Lw==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5275317"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5275317"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 12:13:24 -0800
X-CSE-ConnectionGUID: nq1cxxTvS3iAiwVEjehYsw==
X-CSE-MsgGUID: M3tht7gUToOvPyx11p5tAg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13938952"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 03 Dec 2026 12:13:23 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZDBB-000000003wE-0pB8;
	Thu, 03 Dec 2026 20:13:21 +0000
Date: Thu, 03 Dec 2026 21:12:25 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [linux-next:master 6213/14229]
 drivers/clk/mediatek/clk-mt8189-bus.c:183:9: sparse: sparse: Initializer
 entry defined twice
Message-ID: <20261203210833.btlt3yGp-lkp@intel.com>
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
head:   799dd936553182df5770dde7f38d94c8337df75a
commit: ef1c46bbb81c4bcee613f9ca4ee8e4fcf4483e04 [6213/14229] clk: mediatek: Add MT8189 bus clock support
:::::: branch date: 29 hours ago
:::::: commit date: 2 weeks ago
config: m68k-randconfig-r2308-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203210833.btlt3yGp-lkp@intel.com/config)
compiler: m68k-linux-gcc (GCC) 10.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203210833.btlt3yGp-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203210833.btlt3yGp-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/clk/mediatek/clk-mt8189-bus.c:183:9: sparse: sparse: Initializer entry defined twice
   drivers/clk/mediatek/clk-mt8189-bus.c:184:9: sparse:   also defined here

vim +183 drivers/clk/mediatek/clk-mt8189-bus.c

ef1c46bbb81c4bce Louis-Alexis Eyraud 2026-09-04  180  
ef1c46bbb81c4bce Louis-Alexis Eyraud 2026-09-04  181  static const struct of_device_id of_match_clk_mt8189_bus[] = {
ef1c46bbb81c4bce Louis-Alexis Eyraud 2026-09-04  182  	{ .compatible = "mediatek,mt8189-infra-ao", .data = &ifrao_mcd },
ef1c46bbb81c4bce Louis-Alexis Eyraud 2026-09-04 @183  	{ .compatible = "mediatek,mt8189-peri-ao", .data = &perao_mcd },
ef1c46bbb81c4bce Louis-Alexis Eyraud 2026-09-04  184  	{ /* sentinel */ }
ef1c46bbb81c4bce Louis-Alexis Eyraud 2026-09-04  185  };
ef1c46bbb81c4bce Louis-Alexis Eyraud 2026-09-04  186  MODULE_DEVICE_TABLE(of, of_match_clk_mt8189_bus);
ef1c46bbb81c4bce Louis-Alexis Eyraud 2026-09-04  187  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796193595;
	b=AY9U/xaIZkbmGCLFNir1VYBdL6G7iGOi9Nhpbgvm3biOiZHBtp+4uRqlGrF3p0mkjsIp
	 6Z3YwJaeTyDM6x7NHiMHYWHMPYgwFlfvQb+4YIENs7FP34WeohBAXHnRsu1g73ZcqcsPs
	 lWH4ttVM0lcf1DMe/SZ5QrXjEKmVtIuziBSHdQLnoGr4+YSAfyqo37lVNKDLf0CXSD5+j
	 Soe8WsOAzERjGIiGuLz/TTuGowQOIhno4ySS66EPNswQlzx8qD5U5HbD/x5Wu8Prr2Of6
	 GsfF9P/NH4HlDavZJSy9O4EFGUCZeaZUa0QT6XvnHc0E4SfujygfhshX9O+8pk6xW2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796193595;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=JxbCJC8aIz0e99/kQlQiLfaSLbvarGCgHyAlgcHMFFs=;
	b=BetQ7+1sdce0pUlvQt7uffYq50fvByA1uDTDAnznE/RN81YR2ncd85ibq5AXZ3gTgXWp
	 EWJPfaO469PLac0JDwvS48h5utg9kQXgWLbMs5+JMOHj9NAd+M6zfT4ujtDZHHzoZVi1g
	 X/d76PHPvNvBnZE6+7UCoj/gMf9FOPWw+GmDI/rM+kYYpWaAHVdmGQFacSHsYRzx70xX/
	 r1WIaJs6WeKLGqJJ5d32QdzQ2rSxYRvTsqQoIGPUmhVk1b3dZa1ZzfGEbQA/7Q3xFR/lq
	 LE1untGrUJwL2lRa5PtmGa2vVI60LBTapE5bdjojoIxiPdBsXztJuKb9RzG2ySKUjVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="YFqU/36G";
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5731606A325
	for <oe-kbuild@lists.linux.dev>; Wed,  2 Dec 2026 06:39:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5731606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YFqU/36G
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796193595; x=1827729595;
  h=date:from:to:cc:subject:message-id;
  bh=JxbCJC8aIz0e99/kQlQiLfaSLbvarGCgHyAlgcHMFFs=;
  b=YFqU/36G7vhYK6gHMlvTCXaefYasej8kfy0+0FVmxvq1L8pqerwBh6xL
   3p73WUyy/9e20hhYQa36Ip6TBwBPcdlGnT5sRjHKnTrPj9I4Bp/Vqiaho
   nZjNHjlKmH7mJnPrgvD6wFwELCEqMQoz2BF6RW6oQFcLwDn1xkCimGvKL
   yLc3eGyVI2Ee2pdtJKmCQbE5JBEyHqe/1yBgUKA5KUfH3dDKKb0huP7HV
   gATN8Xa94pC3rH07JbcQ+cfm6xEa/lylneSqMs/+OlLv7PcoUCX47QMpJ
   oKDK3+YQPqbGj4z/yokiXOfzUeeHQms59m+1ASv/Cp3ced98AqZvMvOhG
   Q==;
X-CSE-ConnectionGUID: cT3c4fZgSrWkdyIyX6qMuA==
X-CSE-MsgGUID: 4y+jA3Z+RZaqR05rKGkArw==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5009134"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5009134"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 22:39:55 -0800
X-CSE-ConnectionGUID: Jt40nGptTGewnA32SpYCeA==
X-CSE-MsgGUID: GYOot4iVQ6WjU8rd4ZNs5g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13406107"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa006.jf.intel.com with ESMTP; 01 Dec 2026 22:39:53 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYe0N-000000002qU-1gj1;
	Wed, 02 Dec 2026 06:39:51 +0000
Date: Wed, 02 Dec 2026 07:39:48 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [linux-next:master 6236/13776]
 drivers/clk/mediatek/clk-mt8189-bus.c:183:9: sparse: warning: Initializer
 entry defined twice
Message-ID: <20261202073749.JWo74V3K-lkp@intel.com>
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
:::::: Manual check reason: "low confidence static check warning: drivers/clk/mediatek/clk-mt8189-bus.c:183:9: sparse: warning: Initializer entry defined twice"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: "Louis-Alexis Eyraud" <louisalexis.eyraud@collabora.com>
CC: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
CC: "Irving-CH Lin" <irving-ch.lin@mediatek.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
head:   d138596e9f822033490b2e577ec2ea64f2aa246c
commit: ef1c46bbb81c4bcee613f9ca4ee8e4fcf4483e04 [6236/13776] clk: mediatek: Add MT8189 bus clock support
:::::: branch date: 15 hours ago
:::::: commit date: 2 weeks ago
config: arc-randconfig-r2306-20261130 (https://download.01.org/0day-ci/archive/20261202/20261202073749.JWo74V3K-lkp@intel.com/config)
compiler: arc-linux-gcc (GCC) 9.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261202/20261202073749.JWo74V3K-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261202073749.JWo74V3K-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/clk/mediatek/clk-mt8189-bus.c:183:9: sparse: warning: Initializer entry defined twice
   drivers/clk/mediatek/clk-mt8189-bus.c:184:9: sparse:   also defined here

vim +183 drivers/clk/mediatek/clk-mt8189-bus.c

ef1c46bbb81c4b Louis-Alexis Eyraud 2026-09-04  180  
ef1c46bbb81c4b Louis-Alexis Eyraud 2026-09-04  181  static const struct of_device_id of_match_clk_mt8189_bus[] = {
ef1c46bbb81c4b Louis-Alexis Eyraud 2026-09-04  182  	{ .compatible = "mediatek,mt8189-infra-ao", .data = &ifrao_mcd },
ef1c46bbb81c4b Louis-Alexis Eyraud 2026-09-04 @183  	{ .compatible = "mediatek,mt8189-peri-ao", .data = &perao_mcd },
ef1c46bbb81c4b Louis-Alexis Eyraud 2026-09-04  184  	{ /* sentinel */ }
ef1c46bbb81c4b Louis-Alexis Eyraud 2026-09-04  185  };
ef1c46bbb81c4b Louis-Alexis Eyraud 2026-09-04  186  MODULE_DEVICE_TABLE(of, of_match_clk_mt8189_bus);
ef1c46bbb81c4b Louis-Alexis Eyraud 2026-09-04  187  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796331327;
	b=p49hkMP0hwmbDvphLLcTLi71DKASaJU6py5pjsXxKok46aDFuLhC9EMTDBqabXnwrZpx
	 1KywE2YeUqNnogkbJvekIo+REedmOn5N3eeBFVxmdF67ZbyJwBY3gjKNHrn+u/fEME0nK
	 eTHLsPofXwfolHj1hwCOjD9vuMUUOeuWTZEuHZYry1goTS7xuooBVt6o8zGDOER3O4Cfi
	 +MZbIej+UhL0S+m76Ydbqp5DcOSQMYR9aea18FTprlXeRM5L+WC114mpj+BCAK1uTOaIz
	 +mNvhDEVPCC0qS+QiQwcYBF9SDVjvC3N1QDC655wLAoRzm3Dy7X8nfjzqmrV/ixu2Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796331327;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=cR0I/9xYi5tYZKz+XAy+pwr0+NKQIHX135IFtgCJ6/M=;
	b=EebvC1r0hxC1ZuNJCxmnC41aqFJ7gSTrs3jaz+/QrYMM70+q5KYOWBhx40O3la9yBXsl
	 7WhyLt4eIZyYLUcfrc59Ud+MReX3Xa6XPdiiRWCHuBjgbNqjTxifpRD6/A4TQ2PEEFftC
	 Ev4VuQQjJT4G48HRY/X9GEAwKY0hZ+WNc4MoU4Q4rq0ijNh3v5CAKDpbK4CFLoDkuLmOv
	 Oib0usmQMBdYmXRRJHjxmWWAjMlxUQYOhoR0WgNscznLinhtUyk4L02MkdgLnRK1fk1MG
	 RjrFsdahxq0ZPRRGFPIeAy2zKEakobmHuMJnXe2n1QPNwokL4jfKfOnqNqOG3tuikPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="kzvD9+/F";
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E759606A68F
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 20:55:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E759606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kzvD9+/F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796331326; x=1827867326;
  h=date:from:to:cc:subject:message-id;
  bh=cR0I/9xYi5tYZKz+XAy+pwr0+NKQIHX135IFtgCJ6/M=;
  b=kzvD9+/F26clNd1ELBR4+Mg9/ONSzYndBgcGhqc430xGgEWFZuJ2eLZh
   5IAOhRZo1KdaOmtkD+SahDjlmW3gydbBN1kkXjz6GlHuaE3TjHgee806o
   RbF/jmbLrFc3d11pBuFNwxgnaM6BFz5r7DRa1YfAntjjFQGFMGgGqpJKR
   AD98v/iiZy2RU/F/tWmZt7djrRlMCYklA+k6PxyvsvYfw3VGNRq3/w3kM
   0R37CCe8cbbwe/y7Muud42FKCQolY84WzMcx/3jjIvTJ53t3MQnLm73Ao
   QbyhMYDOySpziPvrV09bjuk+Ri1Vu3A4QUGVa12kk/6mfmYW9XiLh/bBv
   A==;
X-CSE-ConnectionGUID: rqRhg76MQXOvVhr+vcd8TA==
X-CSE-MsgGUID: zoo0WZpvSDaBahYGKJmRbg==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5242353"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5242353"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 12:55:26 -0800
X-CSE-ConnectionGUID: dZZN0EKwSpyCkAGQ6nENeA==
X-CSE-MsgGUID: uQJv9USpTTSpLVf8KCZuYQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14035835"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa008.fm.intel.com with ESMTP; 03 Dec 2026 12:55:24 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZDpq-000000003xS-1KN9;
	Thu, 03 Dec 2026 20:55:22 +0000
Date: Thu, 03 Dec 2026 21:54:45 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [linux-next:master 5471/15362]
 drivers/clk/sunxi-ng/ccu-sun60i-a733.c:569:9: sparse: sparse: Initializer
 entry defined twice
Message-ID: <20261203215151.usj110Ns-lkp@intel.com>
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
TO: Junhui Liu <junhui.liu@pigmoral.tech>
CC: "Chen-Yu Tsai" <wens@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
head:   799dd936553182df5770dde7f38d94c8337df75a
commit: 93c637ce9f0a72cb940a99425c84628717657020 [5471/15362] clk: sunxi-ng: a733: Add PLL clocks support
:::::: branch date: 30 hours ago
:::::: commit date: 3 weeks ago
config: riscv-randconfig-r2303-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203215151.usj110Ns-lkp@intel.com/config)
compiler: riscv64-linux-gcc (GCC) 11.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203215151.usj110Ns-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203215151.usj110Ns-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/clk/sunxi-ng/ccu-sun60i-a733.c:569:9: sparse: sparse: Initializer entry defined twice
   drivers/clk/sunxi-ng/ccu-sun60i-a733.c:570:9: sparse:   also defined here

vim +569 drivers/clk/sunxi-ng/ccu-sun60i-a733.c

93c637ce9f0a72 Junhui Liu 2026-11-12  567  
93c637ce9f0a72 Junhui Liu 2026-11-12  568  static const struct of_device_id sun60i_a733_ccu_ids[] = {
93c637ce9f0a72 Junhui Liu 2026-11-12 @569  	{ .compatible = "allwinner,sun60i-a733-ccu" },
93c637ce9f0a72 Junhui Liu 2026-11-12  570  	{ /* sentinel */ }
93c637ce9f0a72 Junhui Liu 2026-11-12  571  };
93c637ce9f0a72 Junhui Liu 2026-11-12  572  MODULE_DEVICE_TABLE(of, sun60i_a733_ccu_ids);
93c637ce9f0a72 Junhui Liu 2026-11-12  573  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

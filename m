Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798137009;
	b=GTNvLQb9Pp0wnsKgKZ+b2bcZb4lDVVgUHa34U8sskw/wGpZVEAxXtUX3SOnETDqXi20B
	 O/Hl1y6vbUjscFitmb9EaXrfYnDOmHacgJRxoc3107s+rgcuFAQQ7sAAhP9+6xCpPQ/uJ
	 NE/SE/oDuR+O68A7MQNEESYSkjMYaezcsD6/8lwf4tx6/UrybLh/MvrYZi3cUXUqpy587
	 PaaUsLbTmYaMnS2CTR3IvCCR8i4gYt6s7E0J5eSy6EZYB1yzXs+35HIRl5gAU/Hi85Hr3
	 zjvXXX1f6106X80EDsxmpyVJYGMLXOWcsT/TrP3V+V4qhRaaQg7iW7H+7PfvCkTLnWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798137009;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=T64LN5bwknRgQwjA1qh9G2RwjT1groL5WS32pt9LKRI=;
	b=L7fSJ+R9dy3aNtMfLkGfMvHVXFq+iYEe9u9qHKmzzLXKi9mnE8xkfw0/t4N+5fmGK/+E
	 Tt4wBlE4QdK29NUc7tBSdgHefEYshW0+YgEbiYoo+SFjN9RodWNKaTBunCIhLmoN84O4r
	 iDkVTYWpo6P5bHuyjmVFcY6rwYmpIH6pLnEshFec34BjyXj60LmRdG0ezkt8oxXspohXB
	 nxjscETirqxRS8kTAL+K+H2xTPxkLz7Iu+oaL7N4PcakgHzVeleb2wmPHkOzHlePyFD/+
	 Uc+703Uj7WM/qAp6ZeZyghe5Cw0XnmxO8X/JX8Zeu55st4gJCEkBp9FQKp4WUP0avxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="cpx/3UFi";
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C652606A31A
	for <oe-kbuild@lists.linux.dev>; Thu, 24 Dec 2026 18:30:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C652606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cpx/3UFi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798137008; x=1829673008;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=T64LN5bwknRgQwjA1qh9G2RwjT1groL5WS32pt9LKRI=;
  b=cpx/3UFiS7eDg2XcG+3PMx5z/HWspttbeFq7OFNSP02qPlUuqmqL+ibq
   2nIwuRkK7xu2wWdkY+3spn4+DwoslePkdG0D0UGJlMwEgwJc9yq98+smL
   b5AYCODRzcPa4mHfsWm/unIUtw7bmcOJI+wd/gwfTBgqfKmg6+Da5ZeE2
   rvCSL7EH62GPttPNTMMAMDi1RlmwUmYDs7CGuEGGg19yx9yPI0bGdbTMR
   4OxjsYUpsxfGJjCrI00A7dKxPO3AMcNUP9A/dPDqzquipu/WISjhiD+bR
   vdG7AhpZG1/dFAjuaUe8x3+4xIGnQle6m3ano0PrnhEXcxml3QtbWuERB
   g==;
X-CSE-ConnectionGUID: lYffMBQ1QweSEa16hNE/rQ==
X-CSE-MsgGUID: XBMkhH8/Rdu6/rWMXUnryw==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="6852538"
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="6852538"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 10:30:07 -0800
X-CSE-ConnectionGUID: GBS5j+KOTFqEuJPUzaccWQ==
X-CSE-MsgGUID: cGP80r4nRKKJi/qPi4sK4A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="19298604"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa005.jf.intel.com with ESMTP; 24 Dec 2026 10:30:07 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgnZk-000000001vv-3azq;
	Thu, 24 Dec 2026 18:30:04 +0000
Date: Thu, 24 Dec 2026 19:29:42 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH] xfs: dispatch zoned write completions from the ioend
Message-ID: <20261224191856.parzSaaJ-lkp@intel.com>
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

:::::: 
:::::: Manual check reason: "too many reports for this commit"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261223170207.76274-1-zhuruofan.zrf@alibaba-inc.com>
References: <20261223170207.76274-1-zhuruofan.zrf@alibaba-inc.com>
TO: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
TO: Carlos Maiolino <cem@kernel.org>
TO: linux-xfs@vger.kernel.org
CC: linux-fsdevel@vger.kernel.org
CC: linux-kernel@vger.kernel.org

Hi Ruofan,

kernel test robot noticed the following build errors:

[auto build test ERROR on xfs-linux/for-next]
[also build test ERROR on linus/master v7.4 next-20261221]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Ruofan-Zhu/xfs-dispatch-zoned-write-completions-from-the-ioend/20261224-010207
base:   https://git.kernel.org/pub/scm/fs/xfs/xfs-linux.git for-next
patch link:    https://lore.kernel.org/r/20261223170207.76274-1-zhuruofan.zrf%40alibaba-inc.com
patch subject: [PATCH] xfs: dispatch zoned write completions from the ioend
:::::: branch date: 25 hours ago
:::::: commit date: 25 hours ago
config: openrisc-randconfig-r2302-20261224 (https://download.01.org/0day-ci/archive/20261224/20261224191856.parzSaaJ-lkp@intel.com/config)
compiler: or1k-linux-gcc (GCC) 13.5.0
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261224/20261224191856.parzSaaJ-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261224191856.parzSaaJ-lkp@intel.com/

All errors (new ones prefixed by >>):

   or1k-linux-ld: fs/xfs/xfs_ioend.o: in function `xfs_end_ioend_write_zoned':
   xfs_ioend.c:(.text+0x3a0): undefined reference to `xfs_open_zone_put'
>> xfs_ioend.c:(.text+0x3a0): relocation truncated to fit: R_OR1K_INSN_REL_26 against undefined symbol `xfs_open_zone_put'
>> or1k-linux-ld: xfs_ioend.c:(.text+0x3c0): undefined reference to `xfs_open_zone_put'
   xfs_ioend.c:(.text+0x3c0): relocation truncated to fit: R_OR1K_INSN_REL_26 against undefined symbol `xfs_open_zone_put'
>> or1k-linux-ld: xfs_ioend.c:(.text+0x434): undefined reference to `xfs_zoned_end_io'
>> xfs_ioend.c:(.text+0x434): relocation truncated to fit: R_OR1K_INSN_REL_26 against undefined symbol `xfs_zoned_end_io'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

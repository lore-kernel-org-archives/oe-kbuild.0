Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798444640;
	b=THfgT2/dWCQHxJmM/VVpIZg+0WZlUjnlSrOusXFJpYsRPwvOjYtH6tEWXOktjxanzErY
	 4/LVcidK5JNFY/13/fvCBZoWPrEWlh1wjhYGHoZjWuJOSqle8wwtnBcSQxTayuEs9AyYq
	 5c3QG6w/4v2z0082h3DV651pqAU7Fs3LtC8znJt8CK0abOjr1IBOshJEIxzPG40bkfL0u
	 R0oV2PtBFVah4LlXV3psprqliKr82/kmYrdUdUf9yFo2iX6BnmaXwzy5BVA9D7m5pW2ix
	 Yvdi863uhT/hLBDF5a4Azmca3BWYjTpYDIT7OvD8jmxtHx76XtXx0JK/Ihj6aeOu4mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798444640;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=gbe2WN4BI+qyaKS4/KvGnjB2nsK0/ahNubf4wxmQMhU=;
	b=U8DQrUJZhBAo+PZqnNeIEhmfqoP5a41loptGOpzdtkUJbcDmRYqVXUcqG7O82WZ+kXMF
	 CIPEARirHg4/iaWKlfa4JPx4BzMUJAXZNdTvCHOp8PgtL9PNa35cPizRU5kEFF8NnbwFy
	 TFRm/BAKFq6EIRsSRdxPfrLecj474nLvbeaH4tNSSdAn9Up9ki2mIXZIgCozKsYYRO8lD
	 tlvL879Rb0ua89lNOhufAhd4xKvx34CpGdqRUswEGTR07s8tEzWOqxdoLh7UCOoSAcsVL
	 jPFExUQWakl9+NAlF5Dpo7KHZsVYE0qG8+7RA7xLbAwUt1cvkOgEWthu33+aAMWeSPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XqdxOQaF;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 670C1606A6B4
	for <oe-kbuild@lists.linux.dev>; Mon, 28 Dec 2026 07:57:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 670C1606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XqdxOQaF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798444639; x=1829980639;
  h=date:from:to:cc:subject:message-id;
  bh=gbe2WN4BI+qyaKS4/KvGnjB2nsK0/ahNubf4wxmQMhU=;
  b=XqdxOQaF4WnGK9nM1QoxOjd5myesHA7/mm20woho25IHFdmd9N9ttff+
   kv/PmNvukXL83TWoSE2opOSBs5rIHCoWRKxmxiqJQaeT35+3rXx/dvz4X
   5S05rUe3Cerk0p8e6lL/eHUTw2f682o/A0hsPQRkRai4R7aSO8GKrnbHl
   8TI4A/vGPJ7OBWMRHDiYdAHp/wagswVgFH4gZciVnJlUjEWZxOH3oIMSL
   M9EJxZ8AgSfpP5sqKndJBBfqeypEEFkNoRCMK+azhsT0daWZe6/McBjWS
   d3EM4Uc8tcg3qLqw3nMPTqoolqBA42sHfbNKkYfsW1O/Qe+w1Kh+FXSBL
   A==;
X-CSE-ConnectionGUID: 2k4hvFRHQnuqgm3Bf2zuQQ==
X-CSE-MsgGUID: pG1bdYakSRet6bJXG8rY0A==
X-IronPort-AV: E=McAfee;i="6800,10657,12008"; a="7340911"
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; 
   d="scan'208";a="7340911"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 27 Dec 2026 23:57:19 -0800
X-CSE-ConnectionGUID: pnVL/aRpSla40+WwAZPdzA==
X-CSE-MsgGUID: KU4M2G6vTQ68Fl033kw7SA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; 
   d="scan'208";a="19895089"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa005.jf.intel.com with ESMTP; 27 Dec 2026 23:57:18 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xi5bX-000000003f5-49ZA;
	Mon, 28 Dec 2026 07:57:15 +0000
Date: Mon, 28 Dec 2026 08:56:44 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: hppa-linux-ld: fs/xfs/xfs_trace.o(.text+0x41450): cannot
 reach 0000200b_ftrace_likely_update+0, recompile with -ffunction-sections
Message-ID: <20261228085614.OReiAAxb-lkp@intel.com>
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
:::::: Manual check reason: "too many reports for this commit"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Raju Rangoju <Raju.Rangoju@amd.com>
CC: Jakub Kicinski <kuba@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   a79543c10b2022bbe6bc557a4c2f945f3b959e9e
commit: ee9241524b4682a34ed4b66d8c68c33304810b93 amd-xgbe: do not select NET_SELFTESTS when INET is disabled
date:   11 months ago
:::::: branch date: 4 days ago
:::::: commit date: 11 months ago
config: parisc-randconfig-2001-20261228 (https://download.01.org/0day-ci/archive/20261228/20261228085614.OReiAAxb-lkp@intel.com/config)
compiler: hppa-linux-gcc (GCC) 8.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261228/20261228085614.OReiAAxb-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: ee9241524b46 ("amd-xgbe: do not select NET_SELFTESTS when INET is disabled")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261228085614.OReiAAxb-lkp@intel.com/

All errors (new ones prefixed by >>):

>> hppa-linux-ld: fs/xfs/xfs_trace.o(.text+0x41450): cannot reach 0000200b_ftrace_likely_update+0, recompile with -ffunction-sections
>> hppa-linux-ld: fs/xfs/xfs_trace.o(.text+0x41450): cannot handle R_PARISC_PCREL17F for ftrace_likely_update
   hppa-linux-ld: final link failed: bad value

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

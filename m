Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309049;
	b=aKCIbf202nIJbNQxG0/zKDFNuu2LFDX++mvFruavimR3ymk9YOQLIuKUNIon4NMVJ61z
	 7ASG4IySy+FslCQcgfNLThlXAUCvLlAkqnWM5qL4qsgTB5xNskeGjgLR5BZyP7FkmgzTX
	 WaO7d9pXNYtvy1xGP9nHrlob7c8BtYES5ovR5TOzCzxXQNY4Gg8D26fD93UlLba5EEbSo
	 VuySsbO1SGkBnof8NQ61meH/d7ZOq165hNUL4R7swMd0w+5Jg6wIKKxZhsq391mIghzoc
	 yUkuj/keL34eekOjJPUelNtWPFODnkRa1dLvWgYDVQX3+IE2qmAYcSTSoKKnvzMO+/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309049;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=TQLRp6OF1jmH2Sp9A162PtcDtxpkwjgX0fAggZ0hutg=;
	b=emlQULTjd/LS/p1xehq859xYcgd9Q0ot8ZJQK2KEkHLDbyK3uRq9FP61VSYhZBzA0FUa
	 KBcp5FtEACVRrt+bHEzxVJSUaIqcRaoVANuiyE6IvVC5tdp0A8FA2vOyS9CWOpLKDxPn0
	 W1kfp20I6G6V2K4E2nRdwFIxNwQ3IZXQ7ixN1mZvXrjorwiMcuOpPSsZCuHIsH/Ls6BA+
	 jFLsIT79Qpvfyv8S6dZXYjMe0e1irdsCd7st1pMBAliWicWt4Zvv9Z2CTSXcviElCasd/
	 H0HHm45WlAD6EyaYUD2CSyedF7+nB3WhbVgV5Nt4r99nqOY6K7FfXtD/LHEhnFeZ7gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kDHtxq2z;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25352606A322
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 14:44:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25352606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kDHtxq2z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796309049; x=1827845049;
  h=date:from:to:cc:subject:message-id;
  bh=TQLRp6OF1jmH2Sp9A162PtcDtxpkwjgX0fAggZ0hutg=;
  b=kDHtxq2z1x12yx+CYt2stozi+m+z3g0qj+WwcV25scX+Tg2O0SUHgICT
   aKI/OxTmxQ6b2DzdJoSSXPxZyG8zdVBRs9PZvbitNYS+3vLTFAhqKoV+V
   24S4kYwDWjospeNRe2ePBhz8RdKN9Dd4d0svlEQGNbXXs3s2gTai9rJBo
   VbtaLBwGL2fCzWWpD5DzszbDe3AEbWB5sWBRUL25iAiN/GrTEZHG2CVsu
   0dhvRmng5h6PkumLYID2245eYqDNPYwe7sOGtyOCUaoguAP7ZS3PezYdT
   9QP4HJgkIH7zLkbX2qpwOCrgTq10nFK+9Ho6CxZH8db+0paT2o8qB/UtV
   Q==;
X-CSE-ConnectionGUID: XAmu3ReUQ6Wd0PVziyA5eQ==
X-CSE-MsgGUID: eVeb/aJWS4Sk96rNAd9Waw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5266895"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5266895"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 06:44:09 -0800
X-CSE-ConnectionGUID: mNCYLUVwT/6iakcIcl/aog==
X-CSE-MsgGUID: Qbnb1+Z3ReCbF9gIByxHmA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="14140704"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 03 Dec 2026 06:44:08 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ82X-000000003mc-1g1A;
	Thu, 03 Dec 2026 14:44:05 +0000
Date: Thu, 03 Dec 2026 15:43:47 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/hv/mshv_regions.c:23:18: sparse: sparse: Initializer
 entry defined twice
Message-ID: <20261203153741.5AxjBiBd-lkp@intel.com>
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
CC: linux-kernel@vger.kernel.org
TO: Stanislav Kinsburskii <skinsburskii@linux.microsoft.com>
CC: Wei Liu <wei.liu@kernel.org>
CC: "Anirudh Rayabharam (Microsoft)" <anirudh@anirudhrb.com>
CC: Nuno Das Neves <nunodasneves@linux.microsoft.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
commit: e950c30a1051d27fd6dd9a48c53ffbc41ee773f2 mshv: Move region management to mshv_regions.c
date:   12 months ago
:::::: branch date: 13 hours ago
:::::: commit date: 12 months ago
config: x86_64-randconfig-r2308-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203153741.5AxjBiBd-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203153741.5AxjBiBd-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: e950c30a1051 ("mshv: Move region management to mshv_regions.c")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203153741.5AxjBiBd-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/hv/mshv_regions.c:23:18: sparse: sparse: Initializer entry defined twice
   drivers/hv/mshv_regions.c:23:18: sparse:   also defined here

vim +23 drivers/hv/mshv_regions.c

e950c30a1051d27 Stanislav Kinsburskii 2025-12-03  16  
e950c30a1051d27 Stanislav Kinsburskii 2025-12-03  17  struct mshv_mem_region *mshv_region_create(u64 guest_pfn, u64 nr_pages,
e950c30a1051d27 Stanislav Kinsburskii 2025-12-03  18  					   u64 uaddr, u32 flags,
e950c30a1051d27 Stanislav Kinsburskii 2025-12-03  19  					   bool is_mmio)
e950c30a1051d27 Stanislav Kinsburskii 2025-12-03  20  {
e950c30a1051d27 Stanislav Kinsburskii 2025-12-03  21  	struct mshv_mem_region *region;
e950c30a1051d27 Stanislav Kinsburskii 2025-12-03  22  
e950c30a1051d27 Stanislav Kinsburskii 2025-12-03 @23  	region = vzalloc(sizeof(*region) + sizeof(struct page *) * nr_pages);
e950c30a1051d27 Stanislav Kinsburskii 2025-12-03  24  	if (!region)
e950c30a1051d27 Stanislav Kinsburskii 2025-12-03  25  		return ERR_PTR(-ENOMEM);
e950c30a1051d27 Stanislav Kinsburskii 2025-12-03  26  
e950c30a1051d27 Stanislav Kinsburskii 2025-12-03  27  	region->nr_pages = nr_pages;
e950c30a1051d27 Stanislav Kinsburskii 2025-12-03  28  	region->start_gfn = guest_pfn;
e950c30a1051d27 Stanislav Kinsburskii 2025-12-03  29  	region->start_uaddr = uaddr;
e950c30a1051d27 Stanislav Kinsburskii 2025-12-03  30  	region->hv_map_flags = HV_MAP_GPA_READABLE | HV_MAP_GPA_ADJUSTABLE;
e950c30a1051d27 Stanislav Kinsburskii 2025-12-03  31  	if (flags & BIT(MSHV_SET_MEM_BIT_WRITABLE))
e950c30a1051d27 Stanislav Kinsburskii 2025-12-03  32  		region->hv_map_flags |= HV_MAP_GPA_WRITABLE;
e950c30a1051d27 Stanislav Kinsburskii 2025-12-03  33  	if (flags & BIT(MSHV_SET_MEM_BIT_EXECUTABLE))
e950c30a1051d27 Stanislav Kinsburskii 2025-12-03  34  		region->hv_map_flags |= HV_MAP_GPA_EXECUTABLE;
e950c30a1051d27 Stanislav Kinsburskii 2025-12-03  35  
e950c30a1051d27 Stanislav Kinsburskii 2025-12-03  36  	/* Note: large_pages flag populated when we pin the pages */
e950c30a1051d27 Stanislav Kinsburskii 2025-12-03  37  	if (!is_mmio)
e950c30a1051d27 Stanislav Kinsburskii 2025-12-03  38  		region->flags.range_pinned = true;
e950c30a1051d27 Stanislav Kinsburskii 2025-12-03  39  
e950c30a1051d27 Stanislav Kinsburskii 2025-12-03  40  	return region;
e950c30a1051d27 Stanislav Kinsburskii 2025-12-03  41  }
e950c30a1051d27 Stanislav Kinsburskii 2025-12-03  42  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

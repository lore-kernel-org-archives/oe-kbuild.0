Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302745;
	b=lRQljJyy6+LE3FNu/Ypsi9kf53n+Z5EBWVz11Qw2J5yFe3PN4kGo/buSI2WZeGqr4T7w
	 b8+fKpROUqs8SzOkwBuLZ2zBCOFb6XcOGcYwjRf3L+MPEeH5juB82AVk4oNFCtenhTLEv
	 H6tXBVnvgCopHWKL9F+m+qkTebIVAIr1c6OeAYrWER4leQQxUbC+49RCkwHWJBhQn5fcL
	 TdBh0oItM83ZS1nS0fUJouX9ivt7uREk6Zp7VAjSK5f9a+El4eXeYc7YJStD+PyzfsN5g
	 xr4O7fY3c/UDRjtBXECVY8V+VzsLZl3fZxJSqVvxA03eFXs4DX9xHIWaTfUg6SVmAng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302745;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=ALIgIW9sZoE1Te/iBoDhFXlZ7pYwNi8iinjKJU7wLfM=;
	b=wIj92EX0wcL6ED8DYXSN9Yw6DX+7huLqmu6M3LoXFEarkWYwIyw0uvebus8spSA/LT+7
	 1oDQf76k02yCbuk55QiDzX/DsaHd1eU3incdnD10Xw7eJ/A7P7FhrEprrfotGgkBSUP31
	 gG707NPmSZAh52VehMSnDHh2Z0g3LFmfWd9aGr8Xt3AVl4656q/K8cXDDCGQZR9W7JBD6
	 ImEFACTlB8dnwRZnWCasyguoG+ywcYBjcMO/wVSxpIkhc6Xz1UXOpEIcpj9JqXQ4Z/wiy
	 T6zHbbTuQAPwDToIrxOxwKw0rms0h7liIpbJx7y1h/fz+oASeqZwxNtsc+16gcrk1uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OHt1wpj9;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3307606A322
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 12:59:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3307606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OHt1wpj9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796302744; x=1827838744;
  h=date:from:to:cc:subject:message-id;
  bh=ALIgIW9sZoE1Te/iBoDhFXlZ7pYwNi8iinjKJU7wLfM=;
  b=OHt1wpj9vdNkbXIwgBO7T+5YLvLEVHzTJmeHBKltWj6k4ZJ9c1TL/T3x
   fxynuYeW/hNeocZv8zcO1U45WfanC7S3LkNqLbcFe2X0uAuYeSmAgvG3N
   cSGZQZJqfvBXlPf214DPbsDTFyhYEfem97tIiulQZWgfHo97PX/ticvkX
   2a4DtDcGucXVxoPqUBjxP9PUZzAL71gZ38Ni16hCNTyRw9e+aqzeVuVIh
   a2wLnUNk8ojFlniDaI018h/hyAvBDkp83o7bZqFdDZrgSZCoUhnrVnePe
   BeUzAtJGoVyxI7N8Y21sqQ0pK+HRg2SOtNuOjDEu84B3sITYTjLs+XkD2
   A==;
X-CSE-ConnectionGUID: T0eppCrbRlGjpn+qn3F0TQ==
X-CSE-MsgGUID: 2JTeOCBGS3Gefl+6/6hnkA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5159942"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5159942"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 04:59:04 -0800
X-CSE-ConnectionGUID: bT+BfOOXT+SjkOYRTh/irw==
X-CSE-MsgGUID: G1m+EV7zT7S+avSefAM8Qg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="15780866"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa013.fm.intel.com with ESMTP; 03 Dec 2026 04:59:02 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ6Oq-000000003kh-2Q9X;
	Thu, 03 Dec 2026 12:59:00 +0000
Date: Thu, 03 Dec 2026 13:58:58 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/nvdimm/ramdax.c:208:9: sparse: sparse: Initializer
 entry defined twice
Message-ID: <20261203135738.xliwiQe8-lkp@intel.com>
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
TO: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
CC: Ira Weiny <ira.weiny@intel.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
commit: 43bc0aa19a2174d8eec711d9f3bf941a7b81373c nvdimm: allow exposing RAM carveouts as NVDIMM DIMM devices
date:   1 year, 1 month ago
:::::: branch date: 12 hours ago
:::::: commit date: 1 year, 1 month ago
config: x86_64-randconfig-r2311-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203135738.xliwiQe8-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203135738.xliwiQe8-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 43bc0aa19a21 ("nvdimm: allow exposing RAM carveouts as NVDIMM DIMM devices")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203135738.xliwiQe8-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/nvdimm/ramdax.c:208:9: sparse: sparse: Initializer entry defined twice
   drivers/nvdimm/ramdax.c:209:9: sparse:   also defined here

vim +208 drivers/nvdimm/ramdax.c

43bc0aa19a2174d Mike Rapoport (Microsoft  2025-10-26  205) 
43bc0aa19a2174d Mike Rapoport (Microsoft  2025-10-26  206) #ifdef CONFIG_OF
43bc0aa19a2174d Mike Rapoport (Microsoft  2025-10-26  207) static const struct of_device_id ramdax_of_matches[] = {
43bc0aa19a2174d Mike Rapoport (Microsoft  2025-10-26 @208) 	{ .compatible = "pmem-region", },
43bc0aa19a2174d Mike Rapoport (Microsoft  2025-10-26  209) 	{ },
43bc0aa19a2174d Mike Rapoport (Microsoft  2025-10-26  210) };
43bc0aa19a2174d Mike Rapoport (Microsoft  2025-10-26  211) #endif
43bc0aa19a2174d Mike Rapoport (Microsoft  2025-10-26  212) 

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

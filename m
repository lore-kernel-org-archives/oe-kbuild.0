Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797477641;
	b=AQutIx8Ia4CwO3ONxlAlCNmGgPwMjxQEZMdfRDcDyAQekFqWAoVIQD4HIm2nIFML3KuP
	 hlo86uJpCAPkugybU+nVPe79gbanMwsTcXJtl1ppeN9bcZFLMGIPM5u75YHXOsxToBAMz
	 Bem2/fou1ZZRNRb32JGfDJlzL58FsWz/5aU2x2jrw5Ux8iG5tIymH/ZpxT4u1dysgBSLX
	 Od/juYa3g82qpe6vO5TmgRWMFI5OyhEVeuxDEf5RqGLu2y2NZxwwi9IyUa/R3DCYMHiH0
	 cSiR1Z28fTV5EHYfeocunWkr6N0+ttaS+PoH90NXmiuExwgeNYbVYkoMx6UimT6/tIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797477641;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=2MWlf1wpgqEiFAxBc+fKOb5NyIaCf0kMsgwk37n1t0Y=;
	b=xqDWUW/3hpRIOaXGjLEbWvYTVWfYv8639tcQScJb0JcY58am439ot0k7+GGoekJdYtM4
	 8ix9E8Ei9wJgoXBeBw9K+VYTv+JRrBeJ9O7pM4dHRQZgtTebbOtm3ZewwPMa38dxVtRn5
	 SGrtTMJB0Tg+JzU+n7lLdFl/XB9dE96LRG8BxiQQ8jEh7kI+zKyNfdrHOX3fUmuJLLD7c
	 yS8DdtB4chu2kBuJqeUIwK1t/WMEyoA41Rk7DJ/xWQjewzVXG9ydYJv59glGgLXN6e7ml
	 t5wPiCzV8VPw4HmC1fB6Wpbr7B17e1dgDh26n5ilrrxGXopZoPk0FRLXypHUXT1/16g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ksQxQx2G;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3CCD606A322
	for <oe-kbuild@lists.linux.dev>; Thu, 17 Dec 2026 03:20:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3CCD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ksQxQx2G
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797477640; x=1829013640;
  h=date:from:to:cc:subject:message-id;
  bh=2MWlf1wpgqEiFAxBc+fKOb5NyIaCf0kMsgwk37n1t0Y=;
  b=ksQxQx2G5ZXw/ZREY5xuCEqktL6D9mldZQQXcyM8tZBLxoe6ONenqK2G
   n5wV2UCEBMMvfkZE3VT75DNTGy73CgpzC2OJ8KHTro6hxOQ5ho4tUV9ZR
   /SuhunrB181mGkhzntVYw6e7LRBfhtDH+rYZ3ytfnh2GRFK3j2Mt1PFv9
   s7zV3HwvQsvGyiSnJQQcdWU0Y320z2/4O+/+xt4FIIfYcW6waEqHnZuwL
   1jKCow2o03vSwAfe16wpoA0gfeVFRZrkzqYan0GUYJT4Gwp8OXsl7frd8
   N7wFNdTFRUxPhtjXX9vqUFj959vEKjG1fUBEhzbZrkAmrUJkumiwarcXA
   Q==;
X-CSE-ConnectionGUID: XuAVyZvlTc+58zqwnbmqAQ==
X-CSE-MsgGUID: RPqVwtE1TJag5ZZIdnITyw==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6512011"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6512011"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 19:20:40 -0800
X-CSE-ConnectionGUID: ExTT7GayRjKeb21OnEdsmQ==
X-CSE-MsgGUID: c4J8egIIR+ivA1a5CN97Rw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="19268923"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa011.fm.intel.com with ESMTP; 16 Dec 2026 19:20:40 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xe22n-00000000417-0G9C;
	Thu, 17 Dec 2026 03:20:37 +0000
Date: Thu, 17 Dec 2026 04:20:01 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [android-common:android17-6.18 11/11] Warning:
 drivers/tee/qcomtee/async.c:107 function parameter 'async_msg' not described
 in 'async_release'
Message-ID: <20261217041254.Fbt9YdYt-lkp@intel.com>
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
TO: cros-kernel-buildreports@googlegroups.com

Hi Amirreza,

FYI, the error/warning still remains.

tree:   https://android.googlesource.com/kernel/common android17-6.18
head:   036727aa12b89b9863f079b9852c1bbe13e19ffc
commit: d6e290837e50f73f88f31f19bd8a7213d92e6e46 [11/11] tee: add Qualcomm TEE driver
:::::: branch date: 11 hours ago
:::::: commit date: 1 year, 3 months ago
config: arm64-randconfig-2200-20261217 (https://download.01.org/0day-ci/archive/20261217/20261217041254.Fbt9YdYt-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 12.5.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261217/20261217041254.Fbt9YdYt-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: d6e290837e50 ("tee: add Qualcomm TEE driver")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261217041254.Fbt9YdYt-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> Warning: drivers/tee/qcomtee/async.c:107 function parameter 'async_msg' not described in 'async_release'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

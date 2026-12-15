Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797361274;
	b=0KFLmeP/VQeaX+iOkVjVnZhbSOfaC9Agv4AnFSPOyQKA76jKZIN5XODoYTJxB/IEM9Va
	 A422CD/jQyOlcx2A0Sjrk5cW9Z9cPtaUjbq0T5kzgaR5ZYVBdnXEILv/aRO/4eUuvd4We
	 yXjCTcCvwbJPULScj0hAXA7DhO0E1EXi0opfkX/oUGPrdcYDghyw6n68Olq2rbJLBjQ+T
	 RJOJ2Jt8/aHivBsllQtvRAJSTTS372PLd2RG6QU9mAikdCewdBgujwauWzllAmxH8oP3p
	 eMcVBa7zUtB7JPT/WZdbVFpIC7I3AHCOF7stQzdvTdjFGiimdpnCsJgVDee+VPrrJdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797361274;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=V2Ro1ZrJBcTsq0ebiU4L/k+Oku/bwm4lPJEtkTfZWuI=;
	b=vHXkCw8pFuyDzMVXe/MdfXcCFRbM0ds8DxQWRiHY2kyBN5afTze2leoSYwSjs3A/8hZd
	 YQN4X7W7m5u74FCnjq2pKDL79igvkZlRVippjFWCqCpMK73HWyBr2G4HIZQd3IvvMq6aI
	 6FXC2sNdXw/9YZpSAL4+9FLX4MmsEE/opK8HvFTCci4yo7MkM8IAaI/+Im8/PomGzQGRw
	 wLvofhUbYytT3lCpAKv35UgCrJmx8x+uGddfHvPIWiBp003ZwDJh6h4/wfa9GlnbnkU4+
	 5QieJqns7skZAnkq9UYKdoX6f3QgbmbUcvvvPbrM5/L4MqXrIsJ2SAXBi9RvCYqBYIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=InrocTjc;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0176A606A31D
	for <oe-kbuild@lists.linux.dev>; Tue, 15 Dec 2026 19:01:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0176A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=InrocTjc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797361274; x=1828897274;
  h=date:from:to:cc:subject:message-id;
  bh=V2Ro1ZrJBcTsq0ebiU4L/k+Oku/bwm4lPJEtkTfZWuI=;
  b=InrocTjc+mejVFOMUMXvlq/V+hToGifqNRa9/nYJ/gP/kLUuV8WzNv1y
   pW9MyxDk5bVMylbJ76Lod6+wfGG4uQJFZZkCz3oIdgoukoTbItiyX9Eoj
   4qMBi6Fah1Oq9+8YFdIvFBuy0AZdMlNmpQtv8DE1bt5xHmcCPaPljwDel
   a6vz7rtsKVeiwmd7OKLMniL8UPI3Fa3oaKwyQfHf+dMTLrtmKAOb0YyBy
   elSlNzUK2OKiDvGrybQzXIIvEJTi+q3qyl4RJ7GoR7XJkmCNz/FvQmJUt
   lSazOrZPTNeUZAjFgNZbWErz/d/DnOL5+hZn0f1vLZIZL93ShiBpS8jDM
   A==;
X-CSE-ConnectionGUID: n+qSW9+9TzGwkbCHY5W7kg==
X-CSE-MsgGUID: EvQkM5bzQre1gzk+163XHA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6454742"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6454742"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 11:01:14 -0800
X-CSE-ConnectionGUID: R8b0HQxSTQe02OFSqWtLfw==
X-CSE-MsgGUID: yfMjOuTLRyaiHaG+59vwcA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="17341517"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa009.fm.intel.com with ESMTP; 15 Dec 2026 11:01:13 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdXlu-000000003Nx-27bz;
	Tue, 15 Dec 2026 19:01:10 +0000
Date: Tue, 15 Dec 2026 20:00:41 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: ld.lld: error: call to __compiletime_assert_432 marked
 "dontcall-error": BUILD_BUG failed
Message-ID: <20261215195935.w8LWXGCk-lkp@intel.com>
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
TO: Rong Xu <xur@google.com>
CC: Nathan Chancellor <nathan@kernel.org>
CC: Masahiro Yamada <masahiroy@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   9e74372f2d5d53703018ea93805f0f3315399193
commit: 9f2aee8f7d1842be08da860e45265d30dba0d1f7 kbuild: distributed build support for Clang ThinLTO
date:   7 months ago
:::::: branch date: 3 hours ago
:::::: commit date: 7 months ago
config: x86_64-randconfig-r2105-20261215 (https://download.01.org/0day-ci/archive/20261215/20261215195935.w8LWXGCk-lkp@intel.com/config)
compiler: clang version 23.1.7 (https://github.com/llvm/llvm-project 6532c21545b74e8dbc62183785d397da73e2442e)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261215/20261215195935.w8LWXGCk-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 9f2aee8f7d18 ("kbuild: distributed build support for Clang ThinLTO")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261215195935.w8LWXGCk-lkp@intel.com/

All errors (new ones prefixed by >>):

>> ld.lld: error: call to __compiletime_assert_432 marked "dontcall-error": BUILD_BUG failed
   ld.lld: error: call to __compiletime_assert_433 marked "dontcall-error": BUILD_BUG failed
   ld.lld: error: call to __compiletime_assert_431 marked "dontcall-error": BUILD_BUG failed

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

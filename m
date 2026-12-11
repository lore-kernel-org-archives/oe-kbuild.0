Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015322;
	b=XVtLTtoGCbuKiJ22nr7AjPt+cmovsVvO8bOX8mVXfeaEBxoZLHegnqq4du90MuPn6TYk
	 H2eSMsigPw0jRY7ZZBim0VLx1w3BLgf/zPr8j5tDgt4p5H8UKDmRT/gYJYq+xzPM7PR7j
	 G24MuzM9AQesjXeqnsoUIfkDvHKItSCfvh6vcLpGeZ4Ot2iTlc2yrfnCpOwbNq75FHQ9l
	 KvIVUAT6Oe6MSqRnSwQzoVg4k3iufgSEK2Nt8SoCirGFQ9fptwuXl6xHHuyZ12WccdEGX
	 gELRdLEP01jSDjGbVXDoMKREQ7jzcx3LM7e08Z0fyDgtCgDnHBdFvDeuAWGhlWOaGCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015322;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=KA9T41LvnYXoqXup9rciQvCYFV7kO2fBE4YcK96Sxms=;
	b=j4naMsLqmJ/RIi2+i+cS8HZmzTk4pZtsmPtv14Lr7K+SZrxMpe2KT3Avhx9ynZ74tEeo
	 vS78N0CgaRCw8WXOjZVy/LJ48Fg9pvOHG7laEkZ2Eg4d4rolOc7JJKuO44eP8U/q4i1rQ
	 nQ+q7MmqJf5t+zNI8QMRvBSRwju2BNKd1mNKwlUxFvklA66Bh5lJuFkJuc7qIF1xLz6/Z
	 xI7dJIfFGroNpJs5NVqVa8kaSGE7m3RXjwhAIiHgsnMTCsbTcAMipZMgpnkvJniMnyKu7
	 XOYdpBM4tctvtOuF5gziam3i8eleXlsyXZPQLDjc6dhik7Eszi0w+jXaTyotvL50J0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="R2CeokI/";
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A63F9606A31A
	for <oe-kbuild@lists.linux.dev>; Fri, 11 Dec 2026 18:55:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A63F9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=R2CeokI/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797015321; x=1828551321;
  h=date:from:to:cc:subject:message-id;
  bh=KA9T41LvnYXoqXup9rciQvCYFV7kO2fBE4YcK96Sxms=;
  b=R2CeokI/LzGAzDbFWEEhGginNOQPr8y63LQSzyDteu4eYHKIruJCyTWN
   Qih0pRmHx2p7aZPN3G1R4z3BUM4NotU43U/vEpqGaA8M9SdSkpcptemWh
   Js8PV9j0zI4ldRfFH2CKI7pctXa1KT6x4UiAGIRWbxYeloNfLHUMMBbl9
   +XYm5mN7BsQmPZFZcZtkImeZoXdfOuI8XX9yC9c130sP/l8l6YG6j/kk4
   3ugp3eN3S15C1iPQRI9lPD8kVNZ4/VJ1ohnW8r8i09+1MXHEtdHk1nkan
   IXV8smQIZ0zw66myahzk6YY50KJhmyChb3LWzUJga9/ljPt4RpP6BOYps
   Q==;
X-CSE-ConnectionGUID: XROv5BuIRsuvMMuEuEHzEA==
X-CSE-MsgGUID: lkpdWhs4QXy1B3TLjqvxbg==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6050246"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="6050246"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 10:55:21 -0800
X-CSE-ConnectionGUID: PBa4gpR9T526u11RukWQbw==
X-CSE-MsgGUID: Q/ZjSuGGTHKuThi4H/Vrog==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="16134812"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa001.jf.intel.com with ESMTP; 11 Dec 2026 10:55:20 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xc5m1-000000001yB-3uZp;
	Fri, 11 Dec 2026 18:55:17 +0000
Date: Fri, 11 Dec 2026 19:54:58 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: (.text+0x43f5): dangerous relocation: unexpected relocation
Message-ID: <20261211194854.vRvYYdio-lkp@intel.com>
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
:::::: Manual check reason: "xtensa: dangerous relocation"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Matheus Alves de Almeida <matheus.aalmeida@inf.ufrgs.br>
CC: Andrew Morton <akpm@linux-foundation.org>
CC: Linux Memory Management List <linux-mm@kvack.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   03b7d7c0643bfc79f56f3b94ba170b808d483b79
commit: 930256458a8a53b89466a3f90c82dbe554efeced fat: remove cluster allocation size limit
date:   7 weeks ago
:::::: branch date: 70 minutes ago
:::::: commit date: 7 weeks ago
config: xtensa-randconfig-r2104-20261211 (https://download.01.org/0day-ci/archive/20261211/20261211194854.vRvYYdio-lkp@intel.com/config)
compiler: xtensa-linux-gcc (GCC) 12.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261211/20261211194854.vRvYYdio-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 930256458a8a ("fat: remove cluster allocation size limit")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261211194854.vRvYYdio-lkp@intel.com/

All errors (new ones prefixed by >>):

   xtensa-linux-ld: fs/fat/fat.o(.text+0x3c09): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/fat/fat.o(.text+0x4379): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/fat/fat.o(.text+0x45c2): could not decode instruction; possible configuration mismatch
   fs/fat/fat.o: in function `fat_ent_read':
>> (.text+0x43f5): dangerous relocation: unexpected relocation

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

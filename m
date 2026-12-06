Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796563321;
	b=rKNZrlQKdCnMzoOo/Ru6gu0U5ptcQgXYqDbBFK64c/RVyCeD/mlXSufr6SwNmyS3SNqD
	 GtcrFryH1jo8U3F25LfXl8++PU87NgAYJzR1UgLiakFpV1jrOPVAuYpl1u4mb+AdftMYp
	 hre8F0x8DPihBFHpaBGRy5BynIMZis/pFg1kOhRKUQsQJlGi4NHh3JnvU82edh6hCAXU/
	 Ela4JnhWg70Ujz5R5AFSatRX3CsaP8mHGp8m0oLKMAMbDTEaYTDaVCJ1c3CSkqHEHqrLa
	 28i/PyiLGPBB3z0fLy3Odu/ujgrXsbfvT5I0MhJFBlGKap7DGcifbQAS+ttLEMklGQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796563321;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=6SDfpiUoqzfALjdffjKrnmCAF5P1FFWk8GLeoOcdPN4=;
	b=31tztARd5PgfsUB/StaecWutW1TnZD12oB6GdRU0UY6hoTlCpGXNW1995Rz+wTJEvzjS
	 X5wYQha9DRB7W80ATpm1YxEYU2DmzUsawVXbAH4To1ljy1beVQoozsNBOBR02NVKRe5a1
	 frxQ/s4GilRi/aVfbnjxQJATBVAPMS2otCTC8vc2vTTPijiAMljFhngk2JvJQSBy2K2XR
	 9bIxb02TL0dXrlIGdEV0EPVbUBHBO0yKOxcn0+dhN9cvCVJKLScoODx7Z6Hv+gUBYRK9l
	 Y6heorZiEb4VtsB2JFZQNjN8iUoOCeYDo77Dns/86LCPdW3WnKDKRbY8lIGTizrCoPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ePNLM8VH;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18AFE606A31F
	for <oe-kbuild@lists.linux.dev>; Sun,  6 Dec 2026 13:22:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18AFE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ePNLM8VH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796563322; x=1828099322;
  h=date:from:to:cc:subject:message-id;
  bh=6SDfpiUoqzfALjdffjKrnmCAF5P1FFWk8GLeoOcdPN4=;
  b=ePNLM8VHcDtQAvf1hVkbGqqIolFqNrhd1GLIlyBjSC7+YbCh6meyGbHx
   JLWmxquR/T8ydl/dDYI2oL4F78GHuO5tu58i9cQFNlePjEF8y+U/VLBZE
   IZBR+fR+DPS2vCHzuf4eA9qJnIZ4F0oBW/AIMSnrrEVT3W7761vyKvcMR
   50i/cLh6aaiVBHqD3aLxEavG07baAsPJh5LTNZEkGqEPnhTDAbykjVRO4
   PMt6GSfYjE09NvAhblE8BnTucaoRee79/1k9QhlH8s/Rgu3qptT/AqLyN
   IikaBQBwtS/ZrACOB+5WaIP2eZPFWBukMkR1lEgpPZhUTRsHB4N5S4Qpe
   g==;
X-CSE-ConnectionGUID: 8u9K8scFSjuBAcirzxZx8g==
X-CSE-MsgGUID: LS1eGv6jQRyhcKprWloT9Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5503097"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5503097"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 05:22:01 -0800
X-CSE-ConnectionGUID: 89THSVOsQOmPExz783qJYQ==
X-CSE-MsgGUID: LVM1dlY6Sv69dxTelaPmkg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14396787"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa006.jf.intel.com with ESMTP; 06 Dec 2026 05:22:00 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaCBh-0000000052I-32F6;
	Sun, 06 Dec 2026 13:21:57 +0000
Date: Sun, 06 Dec 2026 14:21:01 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: arch/mips/boot/compressed/decompress.c:undefined reference
 to `__ashldi3'
Message-ID: <20261206141328.Lm8M5lhD-lkp@intel.com>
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
TO: Josh Law <objecting@objecting.org>
CC: Andrew Morton <akpm@linux-foundation.org>
CC: Linux Memory Management List <linux-mm@kvack.org>

Hi Josh,

FYI, the error/warning still remains.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   d14d00a5fea1ee2540be6a2238314b7ba1e41f86
commit: d4dba3b9c03a326cfa73833d6b166aeb442f82b5 lib: decompress_bunzip2: fix 32-bit shift undefined behavior
date:   8 months ago
:::::: branch date: 11 hours ago
:::::: commit date: 8 months ago
config: mips-randconfig-r2101-20261206 (https://download.01.org/0day-ci/archive/20261206/20261206141328.Lm8M5lhD-lkp@intel.com/config)
compiler: mips-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261206/20261206141328.Lm8M5lhD-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: d4dba3b9c03a ("lib: decompress_bunzip2: fix 32-bit shift undefined behavior")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261206141328.Lm8M5lhD-lkp@intel.com/

All errors (new ones prefixed by >>):

   mips-linux-ld: arch/mips/boot/compressed/decompress.o: in function `get_bits':
>> arch/mips/boot/compressed/decompress.c:(.text+0xb4): undefined reference to `__ashldi3'
>> mips-linux-ld: arch/mips/boot/compressed/decompress.c:(.text+0x148): undefined reference to `__ashldi3'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

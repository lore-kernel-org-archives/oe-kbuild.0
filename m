Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798190860;
	b=BZFgmbsaRoln2Fe5I9K3/2i1Pu1vzFpyz8nZlz1uNrzEddfkMupSsmdO7etFsW6CWidb
	 T2aEZgCSE15QbhYbOcQ0h38pM3cea+cOtq7XzqtJalVHoLYivun/X1X7hCJ2AZT5k1fDZ
	 FGSQphqfBvMmCkL+MhzLbkltZ0Bjc2bsEMeWUdiVJILdBBGIV3EPVDe6Zka/YrIWD8Ksu
	 K7is167zs1u8VQbfpXaBJY65V3zsIDh0Fa/dPeOLN1JVfkEyEoPh2vTQ6KEjbz/pUS+Py
	 h52XTChNeQi5477x41rOOjOmk8C6VC0Hsnz76Z1SvgcaEiBvQFszux7OMdF3/Mg2OKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798190860;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=8kAKg2vuDybfPRixck408mucYuYxcGFMUfO/QSyDvtQ=;
	b=AJj162J9FYepEb0K97HpCXG6P9SGa2FZ93JC29ckxX6LqMo6xDJ+gPkFk9fYZpNW+9fk
	 zVgalP+x9VO/Pcf69HcaKHk9m7DH8igKq96zwnFpx3vBbhvoBaXPcH54lhcQ02AvIwI7q
	 gsQrZr5191nziFu01qi9jJEa2Bwc9UH1mdyeghJt8AHYbtgSpNqe2cIBdLlyRdXf3LLah
	 Y9KuLvW5PkRqGjW6xNac3KnxGEsUvLl0LWE+nNMWolkUyWAgpXPwwz1LzZ7obtT45B3oZ
	 vUrLMKX0VP6BKxVdR8wtvuQd8niOXswNHqyPFXKnif3LqQLUytt35Vq80IObQqO0/Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AEAd1Ldd;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA666606A31A
	for <oe-kbuild@lists.linux.dev>; Fri, 25 Dec 2026 09:27:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA666606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AEAd1Ldd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798190859; x=1829726859;
  h=date:from:to:cc:subject:message-id;
  bh=8kAKg2vuDybfPRixck408mucYuYxcGFMUfO/QSyDvtQ=;
  b=AEAd1LddE6BxTkU+AQS2VF7x23Y+0pBx+grCfKboPrM5dhjMQPFhhF7/
   nEmdRUFrwk4g6lChQiRUX9Zusa6fpcrnVOFRgUSn5wbraF20f+PF4qKpB
   I/CF1RPbxb/tgbO5npc/i8VgC+Knjbg9j66gh9TWpqBhWmsb07ezGLsdA
   kHHLL6Ojq1c5kJjsCVFWvWOK0Glcp/n4N4PwjB6nD4uvUNPy2cp31M4vS
   VHhjPihGnJkwNYhi+56pEsYH/WT2QotBiy599iYx19/5WuAhLrvMRb3JE
   5gB+jPfUs9zzX9e8pGqGXm7fv23/2tvFC0s4ZBg/KeH3Gd1hZF0Y6YBtj
   A==;
X-CSE-ConnectionGUID: mSdy92OQRpqQfZ10sFYhew==
X-CSE-MsgGUID: 3VBQFx69S8af04FdiFuqoA==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7339029"
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="7339029"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 25 Dec 2026 01:27:39 -0800
X-CSE-ConnectionGUID: If+nXwphSgWEpmqc19CLJA==
X-CSE-MsgGUID: Vp9nu178R1eNsIM1UvDDYQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="19593016"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 25 Dec 2026 01:27:39 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xh1aK-000000002IL-304C;
	Fri, 25 Dec 2026 09:27:36 +0000
Date: Fri, 25 Dec 2026 10:26:54 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [miquelraynal:macronix/upstreaming/spi-mem-cycles 33/84]
 ERROR: modpost: drivers/spi/spi-dw.ko: symbol 'spi_mem_op_is_dtr' undefined!
Message-ID: <20261225101716.CcDJJci6-lkp@intel.com>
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
CC: llvm@lists.linux.dev
CC: oe-kbuild-all@lists.linux.dev
TO: Miquel Raynal <miquel.raynal@bootlin.com>

tree:   https://github.com/miquelraynal/linux-0day.git macronix/upstreaming/spi-mem-cycles
head:   f3ae4ecf33642ae2cfbdf230fab1a66d39f74d44
commit: e9afd83c342cc120318521fb53f182df9b16e17e [33/84] spi: dw-core: Consume dummy cycles directly
:::::: branch date: 18 hours ago
:::::: commit date: 18 hours ago
config: riscv-randconfig-2000-20261224 (https://download.01.org/0day-ci/archive/20261225/20261225101716.CcDJJci6-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 68037a5bb333d0ecb0f62b846df2a4e34bf10160)
rustc: rustc 1.96.0 (ac68faa20 2026-05-25)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261225/20261225101716.CcDJJci6-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261225101716.CcDJJci6-lkp@intel.com/

All errors (new ones prefixed by >>, old ones prefixed by <<):

ERROR: modpost: drivers/spi/spi-amlogic-spifc-a1.ko: symbol 'spi_mem_compat_dummy_buswidth' undefined!
ERROR: modpost: drivers/spi/spi-bcm-qspi.ko: symbol 'spi_mem_compat_dummy_nbytes' undefined!
>> ERROR: modpost: drivers/spi/spi-dw.ko: symbol 'spi_mem_op_is_dtr' undefined!
>> ERROR: modpost: drivers/spi/spi-dw.ko: symbol 'spi_mem_compat_dummy_nbytes' undefined!

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

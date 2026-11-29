Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795960639;
	b=Zbc11/Y1EB9J7PTCZsuW1V6AjH51cbLig2NhnYG74xAl+c4F4rW2ObrBg0gHlXNKG7tp
	 /oaonPSY64Bn0c2HvZMWPzCJ42RYJz2CNIk9+BVGC5IhDNAYYx9XkK0sL138PEvrTsmsR
	 D44EIFmHqBbTBt4yCxs03uorH2/i2uCtnDfvA9cMD0xKSJ3I8WjgvcpgJe3Z+I8rmDAQ0
	 qm08vYAs+7QeE687bkfE0+REdMXtCWmutWVbsCCziQZb+fxGCHeEqvGpu3AbgQ/LgVOhT
	 bK1E3Idflnas64zro/YQ0HN+C0azAWiYqTsmCNPxl7hAFVWHN9hKcC48y+lgY9Pt89Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795960639;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=bEYFZumefs0Vdwnj/cMAxRZSqL6eS9rRxU5ynp5yC/A=;
	b=ppuVmFWKQtQ6iW3y5ZyfxJHeAvBK7e5+1LZa/MYrYSoM3CUNoJvF/w9WQLIgI+xQ8QB0
	 VpFsHDd6dTK6yPz4s6250V6JxSqTJX5dE6igRfTrtrNxBNj1+F8hWyWA/r4AKi/QT8GF8
	 QS45DYXiSl73GGcmDUsScz2AgdsfyWrM8lbU5epHk9JlvD9xiVMsFew9PkcWVdcDLlQUu
	 w6ORSQO4QHSxijs339PQMPF50sSwcmOAR24gKAsMgUEB9cCfCEdU9ix9CeEU0M1LNR3TZ
	 NvzrJQfPXBiTNH8+HZZp3+Bj5Fe/krUCRNfbaMXrgFCe7umfTvMtjxEWFY1UMB/+lgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cwjzJbn5;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E210B606A31C
	for <oe-kbuild@lists.linux.dev>; Sun, 29 Nov 2026 13:57:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E210B606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cwjzJbn5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1795960639; x=1827496639;
  h=date:from:to:cc:subject:message-id;
  bh=YgVkTq2/AYbktEVbdE2ON1SlhrXgoPzMvu198sF8D04=;
  b=cwjzJbn5cQ81Tv3MEBPabQWcShL8Km/iifNCYHVN5NWog4ZfVmzhbvd0
   ZRImRLSs23lcn194XADdCePKvwt2YTd2s+UwB1MiyqNC4rcEFSbJAHkbe
   nVvL8Qnd/a5kwkr2/YQrPHmcyUBbPYY37rE2DSHVaw2dUotnee3yj/BmV
   8tSxSrjkA7WP2diz9MX0NNPB6Wz78TW+YhrvMzB3OePUKut89Akg77SzD
   9cCtsO68h1b0VW2hhKU1DsHYAmds4AR5Po9w1+GokfmE5FNA8c0G8yP0Y
   qHUieF02iBS4Yvr0lINuryL6v1FIfVrb7jW+zWNk+4OCQej51sjAuVspb
   w==;
X-CSE-ConnectionGUID: EujvLy2oQfeEIFw2zXe1Rg==
X-CSE-MsgGUID: C8hIh4/VSK+KdzyC+oH4zQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4801648"
X-IronPort-AV: E=Sophos;i="6.27,240,1787036400"; 
   d="scan'208";a="4801648"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 05:57:19 -0800
X-CSE-ConnectionGUID: rEm0cWuFQUym7rJSPp4HOg==
X-CSE-MsgGUID: gGJY0kjuQmG7jWRCh1IRCg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,240,1787036400"; 
   d="scan'208";a="12729801"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 29 Nov 2026 05:57:18 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXfP1-0000000014W-2nVf;
	Sun, 29 Nov 2026 13:57:15 +0000
Date: Sun, 29 Nov 2026 14:56:54 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [kkdwivedi:xrp-ext 117/185]
 include/linux/atomic/atomic-arch-fallback.h:457:undefined reference to
 `bpf_stats_enabled_key'
Message-ID: <20261129145213.eXpDW9k7-lkp@intel.com>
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
TO: Kumar Kartikeya Dwivedi <memxor@gmail.com>

tree:   https://github.com/kkdwivedi/linux xrp-ext
head:   8f4a18d558eae3d5fb4828eb8f85d1e7b4fa53e2
commit: f6f83905a287ba9fc1dbfb1ff529a6b6ea15afd2 [117/185] nvme-pci: Resubmit an XRP read from its completion
:::::: branch date: 13 hours ago
:::::: commit date: 2 days ago
config: microblaze-randconfig-r2311-20261129 (https://download.01.org/0day-ci/archive/20261129/20261129145213.eXpDW9k7-lkp@intel.com/config)
compiler: microblaze-linux-gcc (GCC) 11.5.0
sparse: v0.6.5-rc1-21-g84ec0658
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261129/20261129145213.eXpDW9k7-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261129145213.eXpDW9k7-lkp@intel.com/

All errors (new ones prefixed by >>):

   microblaze-linux-ld: drivers/nvme/host/pci.o: in function `raw_atomic_read':
>> include/linux/atomic/atomic-arch-fallback.h:457:(.text+0x9f74): undefined reference to `bpf_stats_enabled_key'


vim +457 include/linux/atomic/atomic-arch-fallback.h

e01cc1e8c2ad73 Uros Bizjak  2023-09-25  443  
ad8110706f3811 Mark Rutland 2023-06-05  444  /**
ad8110706f3811 Mark Rutland 2023-06-05  445   * raw_atomic_read() - atomic load with relaxed ordering
ad8110706f3811 Mark Rutland 2023-06-05  446   * @v: pointer to atomic_t
ad8110706f3811 Mark Rutland 2023-06-05  447   *
ad8110706f3811 Mark Rutland 2023-06-05  448   * Atomically loads the value of @v with relaxed ordering.
ad8110706f3811 Mark Rutland 2023-06-05  449   *
ad8110706f3811 Mark Rutland 2023-06-05  450   * Safe to use in noinstr code; prefer atomic_read() elsewhere.
ad8110706f3811 Mark Rutland 2023-06-05  451   *
ad8110706f3811 Mark Rutland 2023-06-05  452   * Return: The value loaded from @v.
ad8110706f3811 Mark Rutland 2023-06-05  453   */
1d78814d41701c Mark Rutland 2023-06-05  454  static __always_inline int
1d78814d41701c Mark Rutland 2023-06-05  455  raw_atomic_read(const atomic_t *v)
1d78814d41701c Mark Rutland 2023-06-05  456  {
1d78814d41701c Mark Rutland 2023-06-05 @457  	return arch_atomic_read(v);
1d78814d41701c Mark Rutland 2023-06-05  458  }
9257959a6e5b4f Mark Rutland 2023-06-05  459  

:::::: The code at line 457 was first introduced by commit
:::::: 1d78814d41701c216e28fcf2656526146dec4a1a locking/atomic: scripts: simplify raw_atomic*() definitions

:::::: TO: Mark Rutland <mark.rutland@arm.com>
:::::: CC: Peter Zijlstra <peterz@infradead.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

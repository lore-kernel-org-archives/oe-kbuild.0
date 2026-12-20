Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797809863;
	b=SBP0iL6zmJJ3PY4y335jasuFwmHbeQoBxTSPTo/pNbEUIzPfSjAufL6D1yPreNyBtnjq
	 qGjELhwUTR16s5tn8Pd07hz68UnG4q8BiOmJcWK/3Get0aTYsI4NmYyqC7JZRumVRWf+W
	 dWLQ73YsOYhgz68I9Ho8MEY1kcjLnJcbHg2IgLvS5L/qcArgFumoA/UMDv8t+4YIx2uts
	 XuVQiPDQJzPhAOxW2EJaV5qhHxYR3n4Tzm56SExreXg9cU0VphlRaFIOyW58z3984+JIm
	 SwfeIClPUs1qN1j+lcUHyn0TAY6Ob272pa+awiwcud5Ktdpki3alESpYXk3xaxkOQkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797809863;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=wEoTk2Ha9fftth/oPIkMvu0DTW4d+S2ZewbToaqUxzc=;
	b=w4LwRl/7UIAMd+glql05qPTNSbyPsH39656OLid8DyeyZlLlkMT15XpMIze8vabATQ23
	 1maEfGP5PKr3NWUzUMlV3FTVlozE6Bfwhs42knaCB2cfwCKtcG1v0nGG3ddNQe0T7cyHr
	 EjsfuLuQ6TowkjeZDCu4HKQlH+OHgSuXPaT2Maeu4p7WGsQTN6pZTe67wjS5wbpZSEfCJ
	 CMDyIRzHbLjBOMFbACi2FTitEUKwlRDMPTEbCsItKg57yR7kI+ZL2BDoOjISzWsM9yxPh
	 87/NfUUW0DCWPEsHBmE4FpoX54jDT/M6ZAugzfCn6wFL2gXePNVZOpnrxDuoL8gFBcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kPYc3xuN;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D188A606A31A
	for <oe-kbuild@lists.linux.dev>; Sun, 20 Dec 2026 23:37:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D188A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kPYc3xuN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797809861; x=1829345861;
  h=date:from:to:cc:subject:message-id;
  bh=wEoTk2Ha9fftth/oPIkMvu0DTW4d+S2ZewbToaqUxzc=;
  b=kPYc3xuNCZC+FmEbyYw7zCl2EEB86kBqYumAKpOTJxVMS12gbSAuDfvW
   NsiEayMKdKXl2t+0SsalC8g4fbvWz36wTwQ+knrYB47crJn+dK8vEzqkY
   8osN6dQ3x6FBsCYpBuUUdtGSSYL2MxvUyWzXnHIOI0HFUANmgVXS53t4v
   bwIzAaO+pCqxeFdpQuDugBNvFwg54uGxiBjnytr/6Dt/bXZekFFm55Yyn
   9o8bjLvSCy07UA3L6uaXwHg+TDxQFQW1RdLeo+RCFguMI+faOq3M7E3AI
   1euXEAZxFTXzwrubY0K72Avifqpo4tjTLW6e9lFwNkxI2WXLcHg8Jh9cl
   w==;
X-CSE-ConnectionGUID: lXROFKwgS9SH7CYZQIxqOQ==
X-CSE-MsgGUID: oufF4ggSRB2jlejwYoBHCg==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6914783"
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="6914783"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 15:37:41 -0800
X-CSE-ConnectionGUID: z9EUsrtsQh6LBezHHUr08w==
X-CSE-MsgGUID: 70qYtKnvTxGzvRsOLpeLrQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="18597655"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa004.fm.intel.com with ESMTP; 20 Dec 2026 15:37:39 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfQTA-000000000Fj-3suv;
	Sun, 20 Dec 2026 23:37:36 +0000
Date: Mon, 21 Dec 2026 00:37:19 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: (.text+0x9003d): dangerous relocation: movi.n: cannot encode
Message-ID: <20261221002943.tU6xjKKn-lkp@intel.com>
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
TO: Rodrigo Vivi <rodrigo.vivi@intel.com>
CC: Alex Deucher <alexander.deucher@amd.com>
CC: "Mario Limonciello (AMD)" <superm1@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   87b69755cfd30f028f8f8822a7f1ea88036f7d88
commit: 730c6d8072d8d9a6dbfd06c7c5ab4479167a792a drm/amd/display: Drop KUnit tests for removed parse_hdmi_amd_vsdb()
date:   3 months ago
:::::: branch date: 3 hours ago
:::::: commit date: 3 months ago
config: xtensa-randconfig-r2306-20261220 (https://download.01.org/0day-ci/archive/20261221/20261221002943.tU6xjKKn-lkp@intel.com/config)
compiler: xtensa-linux-gcc (GCC) 8.5.0
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261221/20261221002943.tU6xjKKn-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 730c6d8072d8 ("drm/amd/display: Drop KUnit tests for removed parse_hdmi_amd_vsdb()")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261221002943.tU6xjKKn-lkp@intel.com/

All errors (new ones prefixed by >>):

   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x8a9a9): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x8b094): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x8bd46): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x8c255): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x8c60e): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x8c634): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x8c6f5): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x8c812): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x8c8bc): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x8ccba): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x8ceff): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x8d177): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x8d212): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x8d4b8): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x8d58a): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x8dcce): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x8e1d5): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x8e46b): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x8e855): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x8ed8f): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x8f872): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x8f8eb): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x8fe6e): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x8fedb): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x90039): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x904ff): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x90539): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x90539): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x909a2): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x90a4b): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x90e57): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x90efa): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x91789): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0x917d1): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xba72e): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xba7db): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xba80a): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xba83f): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xba871): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xbb528): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xbb979): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xbbb06): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xbbc8a): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xbbd76): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xbbdb6): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xbbe89): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xbc071): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xbc1b9): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xbc254): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xbc2f4): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xbc380): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xbc3fd): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xbc46d): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xbc529): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xbcf13): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xbd365): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xbd368): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xbd43b): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xbdd54): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xbdd87): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xbe925): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xbe98d): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xbed93): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xbedf9): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xbee0a): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xbee25): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xbee43): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xbee56): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xc0941): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xc099f): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xc0a7b): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xc11ea): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xc140f): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xc18cd): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: fs/btrfs/btrfs.o(.text+0xc1d9d): could not decode instruction; possible configuration mismatch
   fs/btrfs/btrfs.o: in function `load_free_space_cache':
>> (.text+0x9003d): dangerous relocation: movi.n: cannot encode
--
   xtensa-linux-ld: drivers/gpu/drm/omapdrm/omapdrm.o(.text+0x1391b): could not decode instruction; possible configuration mismatch
   xtensa-linux-ld: drivers/gpu/drm/omapdrm/omapdrm.o(.text+0x1581d): could not decode instruction; possible configuration mismatch
   drivers/gpu/drm/omapdrm/omapdrm.o: in function `omap_dsi_host_transfer':
>> dsi.c:(.text+0x17eea): dangerous relocation: addi.n: cannot encode

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

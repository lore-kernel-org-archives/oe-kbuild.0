Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796354320;
	b=IisiyNASrNcoEcqmfxTNLe6bAruB0IoL8tZqwNedH8Sb0jl/fUK08KU4XwoyXP1SxFth
	 WTqMZmrvEsHYla+eYjhqTF7hi3QTx+zIdvIRQvB+od+fuNwYjjRmMgm0g75UN5imjQ6dB
	 8itjdSzHGwO20wGmFdQEcOIYDKOCp/YQvz3AL92Wjjz28o9X2dOtzmGX2fKKomK6O+3Wz
	 y3sAAfB1PcKR10huVY2n977HSITaMp5Fu//Ys/WlHdoqHiZMKmeKrXRxS2bcrXKmMSIYi
	 FSqyCP4pr6KVqdkNJAw5b2XUgjy20NUb+Qf3xJYMf52xslWSBUsZUTINYRpkSfuyGpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796354320;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=tO9qOEdNg5UJNkWmGA38lO6i4/tlY2vQfFHvlhshmXs=;
	b=QcCBQNTZ4jBKrQQDEtRnpXvuOuj2g1idsnUpPsKEOsC/TRx3hMeCguNhhp6rOkJskKH4
	 PGJXMpqPnmNaa92iE0b+hQrQO9DFrjii9K35fq6fsuUn2SbAH7htJS9DXdl8Yf99p192D
	 RMJqOYlLLYZe10oNgnACtkrDb5p6rOWl5xtpCT0OgJ8V4ZNktm8Kbo09x0sDEKcWbc4la
	 QHExId3D5JA5xuX3rGPFmJ0oOh0pXOBjro6LP+JNyYne6U9+GpHoIfcpKuCJy0Z6Gw9AO
	 /SljZyr7+EdbQiw2S4fEOXsnCcri86kmUY4BX5kq5hd7N7mIDvnNH24CiCxkOceRAlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DkGVoAEi;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73C40606A336
	for <oe-kbuild@lists.linux.dev>; Fri,  4 Dec 2026 03:18:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73C40606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DkGVoAEi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796354320; x=1827890320;
  h=date:from:to:cc:subject:message-id;
  bh=tO9qOEdNg5UJNkWmGA38lO6i4/tlY2vQfFHvlhshmXs=;
  b=DkGVoAEiInyIQsNjzaUDfQoorg8tHSrGOuh4h8crSakJlKQYhUwrNnX/
   RbZuIf1DtPOQ9iZEduSHFdEb7lykTRlz629IMHJx1dv7dEP/H3DzJrGFl
   Ecb0ReEvo18kI4YHAeeWIAN8wHuusHW5WxqJKc77dcNLPvWytcLHWn4Rq
   sCYdbFdXZRrDIJ+7iHF31sdTtBSeTmiATEDOwzEpPh92LYGdvzHdRx+YV
   Zdx+qNhVOBFoFktTBq8CgETbr5AaCSF6ymnEbRGdRJ7OFAufZPQIZtIRq
   IUQQPVFenFtxZmtfSamB6DXe2NXwL2RWajDqGgDUD9dh/G4pkcW+9VyBd
   g==;
X-CSE-ConnectionGUID: h99YaADUTY6wIb/BFDzyxg==
X-CSE-MsgGUID: P/SYDNbaSMy3kgf1X/cD0g==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5347331"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5347331"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 19:18:40 -0800
X-CSE-ConnectionGUID: Rm9x9UjUQjy9KbwuX15dLQ==
X-CSE-MsgGUID: h0cMzl0HRXW7fj2w1rpCfw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14282924"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 03 Dec 2026 19:18:38 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZJoi-0000000049w-04KU;
	Fri, 04 Dec 2026 03:18:36 +0000
Date: Fri, 04 Dec 2026 04:17:43 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [linux-next:master 8989/15362] ERROR: modpost:
 __ex_table+0x1494 references non-executable section '.alternative'
Message-ID: <20261204041403.sHONYeS2-lkp@intel.com>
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
:::::: Manual check reason: "riscv arch toolchain issue"
:::::: 

BCC: lkp@intel.com
CC: llvm@lists.linux.dev
CC: oe-kbuild-all@lists.linux.dev
TO: Ioana Ciornei <ioana.ciornei@nxp.com>
CC: Vinod Koul <vkoul@kernel.org>
CC: Vladimir Oltean <vladimir.oltean@nxp.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
head:   0b5bb03d26a268f2606e3f574b277a1105136328
commit: 3e10636038ee8a9430f791777f50f73c48afc5ad [8989/15362] phy: lynx: forward the phy_ops to the downstream PHYs of a lane
:::::: branch date: 8 hours ago
:::::: commit date: 10 days ago
config: riscv-randconfig-2004-20261203 (https://download.01.org/0day-ci/archive/20261204/20261204041403.sHONYeS2-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204041403.sHONYeS2-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261204041403.sHONYeS2-lkp@intel.com/

Note: the linux-next/master HEAD 0b5bb03d26a268f2606e3f574b277a1105136328 builds fine.
      It may have been fixed somewhere.

All errors (new ones prefixed by >>, old ones prefixed by <<):

WARNING: modpost: vmlinux: section mismatch in reference: afe4404_i2c_driver+0x18 (section: .data) -> r8a774e1_crit_mod_clks (section: .init.rodata)
WARNING: modpost: vmlinux: section mismatch in reference: si7020_driver+0x4 (section: .data) -> .L0  (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: iio_dev_attr_heater_enable+0x14 (section: .data) -> .L0  (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: iio_dev_attr_heater_enable+0x18 (section: .data) -> .L0  (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: bmi323_i2c_driver+0x4 (section: .data) -> .L0  (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: bmi323_i2c_driver+0x18 (section: .data) -> .L0  (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: bmi323_i2c_driver+0x30 (section: .data) -> .L0  (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: bmi323_i2c_driver+0x34 (section: .data) -> .L0  (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: bmi323_i2c_driver+0x68 (section: .data) -> .L0  (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: fxos8700_i2c_driver+0x4 (section: .data) -> .L0  (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: bm1390_driver+0x4 (section: .data) -> tegra_admac_driver_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: ecap_cnt_synapses+0x8 (section: .data) -> pca9450_i2c_driver_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ecap_cnt_synapses+0x14 (section: .data) -> pca9450_i2c_driver_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: usb_audio_driver+0x8 (section: .data) -> .L0  (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: usb_audio_driver+0x10 (section: .data) -> .L0  (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: spk_text+0x4 (section: .data) -> firmware_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rt5631_i2c_driver+0x4 (section: .data) -> .L0  (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rt5659_i2c_driver+0x18 (section: .data) -> mtd_bdi_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: sma1307_i2c_driver+0x4 (section: .data) -> apple_spmi_driver_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: tas2562_i2c_driver+0x18 (section: .data) -> .L0  (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tas2562_i2c_driver+0x30 (section: .data) -> .L0  (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tas2562_i2c_driver+0x68 (section: .data) -> .L0  (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tas2562_dai+0x0 (section: .data) -> .L0  (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tas2562_dai+0x34 (section: .data) -> .Lpcrel_hi12 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tas2562_dai+0x40 (section: .data) -> .L0  (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tas2562_dai+0x70 (section: .data) -> .L0  (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: wm5100_mixer_texts+0x0 (section: .data) -> phy_module_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: wm5100_mixer_texts+0xc (section: .data) -> phy_module_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: wm5100_mixer_texts+0x88 (section: .data) -> phy_module_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: wm5100_mixer_texts+0x8c (section: .data) -> phy_module_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: wm5100_mixer_texts+0x90 (section: .data) -> phy_module_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: wm5100_mixer_texts+0x94 (section: .data) -> phy_module_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: wm5100_mixer_texts+0x98 (section: .data) -> phy_module_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: wm5100_mixer_texts+0x9c (section: .data) -> phy_module_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: wm5100_mixer_texts+0xa0 (section: .data) -> phy_module_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: wm5100_mixer_texts+0xa4 (section: .data) -> phy_module_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: wm5100_mixer_texts+0xa8 (section: .data) -> phy_module_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: st_text+0x0 (section: .data) -> phy_module_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: imx_pcm_rpmsg_driver+0x4 (section: .data) -> lb_init_module (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: 0x13bc (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x13bc references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x13c0 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x13c0 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x13c8 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x13c8 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x13cc (section: __ex_table) -> __efistub_.L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x13cc references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x13d4 (section: __ex_table) -> __efistub_.L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x13d4 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x13d8 (section: __ex_table) -> __efistub_.L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x13d8 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x13e0 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x13e0 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x13e4 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x13e4 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x13ec (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x13ec references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x13f0 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x13f0 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x13f8 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x13f8 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x13fc (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x13fc references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1404 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1404 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1408 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1408 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1410 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1410 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1414 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1414 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x141c (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x141c references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1420 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1420 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1428 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1428 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x142c (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x142c references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1434 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1434 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1438 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1438 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1464 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1464 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1468 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1468 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1470 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1470 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1474 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1474 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x147c (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x147c references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1480 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1480 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1488 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1488 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x148c (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x148c references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1494 (section: __ex_table) -> $d (section: .alternative)
>> ERROR: modpost: __ex_table+0x1494 references non-executable section '.alternative'
WARNING: modpost: vmlinux: section mismatch in reference: 0x14d0 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x14d0 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x14d4 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x14d4 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x14dc (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x14dc references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x14e0 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x14e0 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x14e8 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x14e8 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x14ec (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x14ec references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x14f4 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x14f4 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x14f8 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x14f8 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1500 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1500 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1504 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1504 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x150c (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x150c references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1510 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1510 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1530 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1530 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1534 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1534 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x153c (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x153c references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1540 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1540 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1548 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1548 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x154c (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x154c references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1560 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1560 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1564 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1564 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1584 (section: __ex_table) -> __efistub_.L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1584 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1588 (section: __ex_table) -> __efistub_.L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1588 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1590 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1590 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1594 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1594 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x159c (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x159c references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x15a0 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x15a0 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x15a8 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x15a8 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x15ac (section: __ex_table) -> __efistub_.L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x15ac references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x15b4 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x15b4 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x15b8 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x15b8 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x15c0 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x15c0 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x15c4 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x15c4 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x15cc (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x15cc references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x15d0 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x15d0 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x15d8 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x15d8 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x15dc (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x15dc references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x15e4 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x15e4 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x15e8 (section: __ex_table) -> __efistub_.L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x15e8 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x15f0 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x15f0 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x15f4 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x15f4 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x15fc (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x15fc references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1600 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1600 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1608 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1608 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x160c (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x160c references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1614 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1614 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1618 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1618 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1620 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1620 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1624 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1624 references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x162c (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x162c references non-executable section '.debug_str'
WARNING: modpost: vmlinux: section mismatch in reference: 0x1630 (section: __ex_table) -> .L0  (section: .debug_str)
ERROR: modpost: __ex_table+0x1630 references non-executable section '.debug_str'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

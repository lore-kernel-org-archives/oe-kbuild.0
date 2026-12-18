Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588838;
	b=IjdEsMModpsYKJbyN/nGilXL1mttcPcn3kAxkELiUIpOH8L7oxAB3q+dpRfbx3n0vcIg
	 rC0iz7P8U8Bt+wuA+yOeHYD30rk5bMOYHekVl841q3pfOx5R9IFlJZS3xoyFSGkIi/0Mg
	 GOezRgjqxeoxHQYuH0T8ayUPZHPee4kLN/YPqTcp/uPHsFgxIgENwuYBomXbNgDzx+De7
	 mG4R0h4Jlq7yihgtybd2ioHSib6JFiVDy9yEFTY/dxEMzv8zYo5a/VI2Z/bI6gpRM5b5V
	 fFUiazkJvbtW8vqNqmC6784oXshSfSnI2kTDMDHVtXuOzwyXrc+MrHqRk7VWt/021Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588838;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=3nzWfnMEPloxifo4uyceEU8cFosr3abLkc5yJursPqM=;
	b=XSamZdseHTpS2/Yp5HPybe4E6BHVwEvarKo81KWhAM+0EUQ2uHyJepHC4tzG6++UyPZt
	 gzD6gj7vKv+82Zg0JjAMz7nNLC6iLWVwZppMYqraiqK7dXqo9kf1tPMoRFfNoXIPv/34h
	 KeSrccU73ZmqAtIUAtC8D+D5uuU4uXgivOioug2qxNW0kd0z/ZOIOGjQh3BviuKyX7woY
	 slTtXfx+MKYBV4NND+tVQv+RwdBPO6/G0wdPvymwp3/RpTHH8F4zlaX2WwPktOWQ54x6u
	 IlA3M0dZWkskldY3ZIXDUY7d3VZ/KM4IoCbLgXYltT5EBHD/dMco5BvsF6EK888Z5Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LdUwOWzy;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C9C9606A32D
	for <oe-kbuild@lists.linux.dev>; Fri, 18 Dec 2026 10:13:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C9C9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LdUwOWzy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797588837; x=1829124837;
  h=date:from:to:cc:subject:message-id;
  bh=3nzWfnMEPloxifo4uyceEU8cFosr3abLkc5yJursPqM=;
  b=LdUwOWzykDU199rNGNjw3Llbl1uw2dmINjLxbQbAihn0B3vyhV0UByrM
   OWQHoonrRhdf8P2DIkCvS5AXSMAz7fyhJrO4ShgPMJ8If51NwaFRfu2eo
   S+0wcgfBUpTqtnEnZPKwibK8LScpB1HA6Z1j42UL3HYQgMBObOBcxbCHx
   HkEPh7/uFtv7c+O58rFDvINcmC/3t4tzD/L+6NEwgOUFcgjUsDBNLdXWo
   6qUM1VbAkrDIPlGMvokSMqbNHt2fNzwMjUoBGRGHHHxUoMLA2wpP4u8yD
   XTWicQmTbikwZqQLnopRSqO2EYyx/Tmyhc6jUTl2naMSEsXVWGOyZTfOZ
   Q==;
X-CSE-ConnectionGUID: 6M1hhkUlQgSvnwSWp4PsMA==
X-CSE-MsgGUID: teFEd2iFQCWRTflTtodsLg==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6752221"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6752221"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 02:13:56 -0800
X-CSE-ConnectionGUID: NdmxIk4TSy2f5HP4IVbUjQ==
X-CSE-MsgGUID: xLjJWK8QRDOtpb/3L2DEug==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18719940"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa010.fm.intel.com with ESMTP; 18 Dec 2026 02:13:56 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xeUyI-000000004YD-0N8J;
	Fri, 18 Dec 2026 10:13:54 +0000
Date: Fri, 18 Dec 2026 11:13:28 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [soc:qcom/arm64-dt-3 413/433]
 arch/arm64/boot/dts/qcom/sm8550-samsung-gts9wifi.dtb:
 /soc@0/geniqup@9c0000/i2c@9a0000/fuel-gauge@71: failed to match any schema
 with compatible: ['siliconmitus,sm5714-fuel-gauge']
Message-ID: <20261218110648.4FzGGv65-lkp@intel.com>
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
:::::: Manual check reason: "dtcheck: binding changes may go via different trees"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-arm-kernel@lists.infradead.org
CC: arm@kernel.org
TO: Nizat Mikayilli <nacht@dxdmail.cc>
CC: Bjorn Andersson <andersson@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/soc/soc.git qcom/arm64-dt-3
head:   457855803966543b2fa0d6407e87df50820ec572
commit: 26e3b237e06196ad0b089ffd0c48cf1cba4ce2c8 [413/433] arm64: dts: qcom: sm8550-samsung-gts9wifi: Add battery fuel gauge
:::::: branch date: 4 days ago
:::::: commit date: 7 days ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261218/20261218110648.4FzGGv65-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261218/20261218110648.4FzGGv65-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261218110648.4FzGGv65-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
   arch/arm64/boot/dts/qcom/sm8550.dtsi:4289.27-4363.6: Warning (avoid_unnecessary_addr_size): /soc@0/display-subsystem@ae00000/dsi@ae94000: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
   arch/arm64/boot/dts/qcom/sm8550.dtsi:4384.27-4439.6: Warning (avoid_unnecessary_addr_size): /soc@0/display-subsystem@ae00000/dsi@ae96000: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
>> arch/arm64/boot/dts/qcom/sm8550-samsung-gts9wifi.dtb: /soc@0/geniqup@9c0000/i2c@9a0000/fuel-gauge@71: failed to match any schema with compatible: ['siliconmitus,sm5714-fuel-gauge']

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

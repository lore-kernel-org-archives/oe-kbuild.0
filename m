Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797480104;
	b=392et+NotaOsqxnzqoIRRK9ISrrrm7KCRVCSmTC2A9M4FwJoQOpaYyXrMfMo6CYZDEnv
	 Wcb641QVlY7mL+w2W+dNfD3oJt09rCsIwmNylHXnBhsSMopIk+C+k7ZdOXAVk/8UcJc8V
	 in+P1s69Kl+/rxWR86z2U+aYjY3clShoHhnx8cuqmSODm1CQe9zbbrF2s/1ddRSI1kxLH
	 8yAVve7XIMN15K202KNkxLBmBta76FwYv5Jbkq7TB6fAAUwFlunDejCDnQAlUUZsy8kN9
	 GN/xNHL5woc0qsE8PnROGkxnHaLopmrJ9nvKSVS1rduu3rcIgoFGt29Vzj71A8nT5wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797480104;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=rHbHp8auuF0aUcGEqYz0pNNqUNbQ29+pJ3uaE3B7tVE=;
	b=Ydo7ldHQ2uhEqupez5oipMyRMnLucI0m+k5cQ4FWatRmWEN5C4gJ7cCv+XnjGNUuOnjU
	 UjE91Le5cNKfwQRTg4/G4iOgqSFTcAZhpyvGCdrqFlvhwi2vZAKcrhiXfU831MQ8KyZ88
	 D0FnnFYw7663M0xZHksxn++jDBh6RIfkSWrZpJOAPxWQoSwggUroJ5q6wQTguBEL81L4H
	 DW4hKz96kaSYomckbMIoVQpl4rZ0NFUGLq/vcwlQCdHdUxlK7FerSwGM1RIWRlft9SCTB
	 5weH3a+Ix+XVF23h40wOOrBDyBAPLCq43mNeqooRtld1sJOUeL6gawWwfYbTqKA775Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IWf8HI3x;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF197606A324
	for <oe-kbuild@lists.linux.dev>; Thu, 17 Dec 2026 04:01:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF197606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IWf8HI3x
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797480104; x=1829016104;
  h=date:from:to:cc:subject:message-id;
  bh=rHbHp8auuF0aUcGEqYz0pNNqUNbQ29+pJ3uaE3B7tVE=;
  b=IWf8HI3xxCDIQSx0PLwJiEEnumHm5q82bymxu+TGaEk4LZBIPhSDS+eO
   wBOgjDTMcaYRiWCgchY1KAnW9c6K0oteJC4RERaB9uqiobaVSAw5JFB26
   Vts4/6vdPoEVm1TywM28s53d84AeFzg4YtjiiyjRkglkfTHvjrzAr8Y8j
   Y63Jrp0YksfLz5Up4x9zMi9vvaEp7FOJIlpXW/iHkL8ZPGi90bbjq0/pM
   x2waoFmxU4v4fOFMTkuRSYXE/yp1D+nUlRwEY6zcLItI0kq0V69J0ILYB
   bENzfGe1WjMUHmi7VJ5CdVJWHiSTpNGiv4x5Pzz6sNuL4CwVtMpvLUtqC
   A==;
X-CSE-ConnectionGUID: FhSAnvnBSuG/Bpuu0kfDRA==
X-CSE-MsgGUID: RqDTprpNRnCgKAlxXFNPag==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6495929"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6495929"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 20:01:43 -0800
X-CSE-ConnectionGUID: npQzjJ9ET4OQWrKNJKFHMQ==
X-CSE-MsgGUID: jE1KaZsPQ0m8rqV6+rxaIA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18065364"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 16 Dec 2026 20:01:43 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xe2gW-0000000041x-0nVs;
	Thu, 17 Dec 2026 04:01:40 +0000
Date: Thu, 17 Dec 2026 05:01:32 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [vireshk:virtio/msg-dnu 3/24]
 arch/arm64/boot/dts/mediatek/mt8192-asurada-hayato-r1.dtb: wifi@c0000000
 (restricted-dma-pool): compatible:0: 'restricted-dma-pool' is not one of
 ['virtio,msg-ffa', 'virtio,msg-userdev']
Message-ID: <20261217045219.dFbFuhAN-lkp@intel.com>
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
TO: Viresh Kumar <viresh.kumar@linaro.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/vireshk/linux.git virtio/msg-dnu
head:   9faf9aea0107f1e4a36383055801aa9717fd40dd
commit: e10b379a8c8f07e2f47ce34dd6e85cdf6cf18d1b [3/24] dt-bindings: reserved-memory: Add virtio-msg DMA pool
:::::: branch date: 18 hours ago
:::::: commit date: 20 hours ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261217/20261217045219.dFbFuhAN-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261217/20261217045219.dFbFuhAN-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261217045219.dFbFuhAN-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
   arch/arm64/boot/dts/mediatek/mt8192-asurada-hayato-r1.dtb: pcie@0,0: wifi@0,0:reg:0:4: 0 was expected
   	from schema $id: http://devicetree.org/schemas/pci/pci-bus-common.yaml
   arch/arm64/boot/dts/mediatek/mt8192-asurada-hayato-r1.dtb: pcie@0,0: wifi@0,0:reg: [[65536, 0, 0, 0, 1048576], [65536, 0, 1048576, 0, 1048576]] is too long
   	from schema $id: http://devicetree.org/schemas/pci/pci-bus-common.yaml
>> arch/arm64/boot/dts/mediatek/mt8192-asurada-hayato-r1.dtb: wifi@c0000000 (restricted-dma-pool): compatible:0: 'restricted-dma-pool' is not one of ['virtio,msg-ffa', 'virtio,msg-userdev']
   	from schema $id: http://devicetree.org/schemas/reserved-memory/virtio,msg-ffa.yaml
>> arch/arm64/boot/dts/mediatek/mt8192-asurada-hayato-r1.dtb: wifi@c0000000 (restricted-dma-pool): compatible: ['restricted-dma-pool'] is too short
   	from schema $id: http://devicetree.org/schemas/reserved-memory/virtio,msg-ffa.yaml
   arch/arm64/boot/dts/mediatek/mt8192-asurada-hayato-r1.dtb: sound (mediatek,mt8192_mt6359_rt1015p_rt5682): 'model' is a required property
   	from schema $id: http://devicetree.org/schemas/sound/mt8192-mt6359-rt1015-rt5682.yaml
--
   arch/arm64/boot/dts/mediatek/mt8192-asurada-spherion-r0.dtb: pcie@0,0: wifi@0,0:reg:0:4: 0 was expected
   	from schema $id: http://devicetree.org/schemas/pci/pci-bus-common.yaml
   arch/arm64/boot/dts/mediatek/mt8192-asurada-spherion-r0.dtb: pcie@0,0: wifi@0,0:reg: [[65536, 0, 0, 0, 1048576], [65536, 0, 1048576, 0, 1048576]] is too long
   	from schema $id: http://devicetree.org/schemas/pci/pci-bus-common.yaml
>> arch/arm64/boot/dts/mediatek/mt8192-asurada-spherion-r0.dtb: wifi@c0000000 (restricted-dma-pool): compatible:0: 'restricted-dma-pool' is not one of ['virtio,msg-ffa', 'virtio,msg-userdev']
   	from schema $id: http://devicetree.org/schemas/reserved-memory/virtio,msg-ffa.yaml
>> arch/arm64/boot/dts/mediatek/mt8192-asurada-spherion-r0.dtb: wifi@c0000000 (restricted-dma-pool): compatible: ['restricted-dma-pool'] is too short
   	from schema $id: http://devicetree.org/schemas/reserved-memory/virtio,msg-ffa.yaml
   arch/arm64/boot/dts/mediatek/mt8192-asurada-spherion-r0.dtb: sound (mediatek,mt8192_mt6359_rt1015p_rt5682): 'model' is a required property
   	from schema $id: http://devicetree.org/schemas/sound/mt8192-mt6359-rt1015-rt5682.yaml

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

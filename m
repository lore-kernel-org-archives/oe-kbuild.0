Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796226313;
	b=CvcJapwKhfOD7iT/+uTUk7cNbuXFCUqpoMjd6DZt82VYNIawDCZ7CWV11xB0pYvS7TEV
	 PdcNXCgzmGnwRZKXwsGv7mgBWiY98yOeuU3et+4ikR11qz8X8iHhM10tiks1u/Jt2UL8E
	 XGFiUqlFRnx86KFoxjhNRL0ou5uaqBV8gbog2utBZuoae3L0FREXHzfQX2IyLCwxy+RcJ
	 b015q14Ez1sNSAkW8TrIxnh9yMxuPC5HocN0zW1GxMO3uOR7RrfALZjJzYq3L3duixxna
	 IvY/vV1lzHfOgU6+8O1OK3dnzLldRxKffZd8tq3aFrzzzvggK2emzyYOy7TI368S2wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226313;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=6MWD0Hc/9MKeewTMtAz8cpTTtsfhLoJzTXhDQjfYrpo=;
	b=42dUV6tw7xMYhLO2fvF0ihMcbPzNAuTrVCIoYgYMCngIyZ+pjqLwfsgC7xB4nrkVJytk
	 zV1ke8vwUCIVJWK9dhQkkYdgcJjjBD9ljbOTwNp6lWKXiSWW/e4Chc5C0I9VRJitKIbV0
	 PT0mcoer15kBCKuo1Q84le1G7Aya8GGQAXt/IJ12yHPbD/WaDoeI55K8I5qLFGZ+pSUJb
	 KX4OkRbWMy9bbVvaNp4Ou6j+4aDYfA+/bALIhwXD4SICe2KStvktEhGwiFwpFKQq1z9jx
	 TvSWyaMl5MupRVtN3nuAFsciH82v0+TmJovpTRzob/NJkv/s9Pu4WVYwwBRAVButCyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=e8zkeZOl;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 832D4606A322
	for <oe-kbuild@lists.linux.dev>; Wed,  2 Dec 2026 15:45:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 832D4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=e8zkeZOl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796226313; x=1827762313;
  h=date:from:to:cc:subject:message-id;
  bh=6MWD0Hc/9MKeewTMtAz8cpTTtsfhLoJzTXhDQjfYrpo=;
  b=e8zkeZOl7MAthdMETubH8XYRjC/z5Se2Mmmx+Wb5B8xSAamRYQUc3fM9
   AB+SeUflafwi+oV/CnyiNjonnLKMNlPSTANo2YTi+pb+P7QHVQZdOZRFH
   JWNmiZ63sBEyAYFPECF8AfajRfr6DbeHVId1hQNSKpNxOQ1gTnKHh2ywU
   7+8IiDeCTwKllD9CkLjU1ZMkI4BCTtD/pJu3iv18BERsl3Z5RkalYj88/
   zQOwVnmhCb3NQmrrEuSITOfO38wfh+LUKnfCjB8xziUhFMsQw3Z/dXRWE
   IhrZePSCje+EES5njwvkE/YiPBzdHM4/EMgeTxbi/gEti1gHlRfGTRL9N
   g==;
X-CSE-ConnectionGUID: XRDb2R9FRW+gCar+Hdj3Fw==
X-CSE-MsgGUID: N+p4CUNxRM2MB6S5b8DkeA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5158458"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5158458"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 07:45:13 -0800
X-CSE-ConnectionGUID: sE/8ksEfR+u8/ixDWqX1qg==
X-CSE-MsgGUID: re0/mfmLQAG+a/QgAYgVlA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13511057"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa006.jf.intel.com with ESMTP; 02 Dec 2026 07:45:12 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYmW5-0000000033W-3nSt;
	Wed, 02 Dec 2026 15:45:09 +0000
Date: Wed, 02 Dec 2026 16:44:19 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [frank-li:imx/dt64 137/167]
 arch/arm64/boot/dts/freescale/imx93-var-dart-sonata-m33.dtb: remoteproc-cm33
 (fsl,imx93-cm33): 'memory-region-names' does not match any of the regexes:
 '^pinctrl-[0-9]+$'
Message-ID: <20261202164305.SeSOkbxg-lkp@intel.com>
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
TO: Stefano Radaelli <stefano.r@variscite.com>
CC: Frank Li <Frank.Li@nxp.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/frank.li/linux.git imx/dt64
head:   3492dafd09c444461205628602ceed56cb2b6018
commit: df9c60741e857ee54c8619e069854e110d05e612 [137/167] arm64: dts: imx93-var: Add Cortex-M33 configurations
:::::: branch date: 18 hours ago
:::::: commit date: 7 days ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261202/20261202164305.SeSOkbxg-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261202/20261202164305.SeSOkbxg-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261202164305.SeSOkbxg-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
   arch/arm64/boot/dts/freescale/imx93-var-dart-sonata-m33.dtb: gpio@43820000 (fsl,imx93-gpio): clocks: [[6, 118]] is too short
   	from schema $id: http://devicetree.org/schemas/gpio/gpio-vf610.yaml
   arch/arm64/boot/dts/freescale/imx93-var-dart-sonata-m33.dtb: gpio@43830000 (fsl,imx93-gpio): clock-names: ['gpio'] is too short
   	from schema $id: http://devicetree.org/schemas/gpio/gpio-vf610.yaml
   arch/arm64/boot/dts/freescale/imx93-var-dart-sonata-m33.dtb: gpio@43830000 (fsl,imx93-gpio): clocks: [[6, 119]] is too short
   	from schema $id: http://devicetree.org/schemas/gpio/gpio-vf610.yaml
   arch/arm64/boot/dts/freescale/imx93-var-dart-sonata-m33.dtb: gpio@47400000 (fsl,imx93-gpio): clock-names: ['gpio'] is too short
   	from schema $id: http://devicetree.org/schemas/gpio/gpio-vf610.yaml
   arch/arm64/boot/dts/freescale/imx93-var-dart-sonata-m33.dtb: gpio@47400000 (fsl,imx93-gpio): clocks: [[6, 116]] is too short
   	from schema $id: http://devicetree.org/schemas/gpio/gpio-vf610.yaml
>> arch/arm64/boot/dts/freescale/imx93-var-dart-sonata-m33.dtb: remoteproc-cm33 (fsl,imx93-cm33): 'memory-region-names' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/remoteproc/fsl,imx-rproc.yaml
--
   arch/arm64/boot/dts/freescale/imx93-var-som-symphony-m33.dtb: gpio@43820000 (fsl,imx93-gpio): clocks: [[6, 118]] is too short
   	from schema $id: http://devicetree.org/schemas/gpio/gpio-vf610.yaml
   arch/arm64/boot/dts/freescale/imx93-var-som-symphony-m33.dtb: gpio@43830000 (fsl,imx93-gpio): clock-names: ['gpio'] is too short
   	from schema $id: http://devicetree.org/schemas/gpio/gpio-vf610.yaml
   arch/arm64/boot/dts/freescale/imx93-var-som-symphony-m33.dtb: gpio@43830000 (fsl,imx93-gpio): clocks: [[6, 119]] is too short
   	from schema $id: http://devicetree.org/schemas/gpio/gpio-vf610.yaml
   arch/arm64/boot/dts/freescale/imx93-var-som-symphony-m33.dtb: gpio@47400000 (fsl,imx93-gpio): clock-names: ['gpio'] is too short
   	from schema $id: http://devicetree.org/schemas/gpio/gpio-vf610.yaml
   arch/arm64/boot/dts/freescale/imx93-var-som-symphony-m33.dtb: gpio@47400000 (fsl,imx93-gpio): clocks: [[6, 116]] is too short
   	from schema $id: http://devicetree.org/schemas/gpio/gpio-vf610.yaml
>> arch/arm64/boot/dts/freescale/imx93-var-som-symphony-m33.dtb: remoteproc-cm33 (fsl,imx93-cm33): 'memory-region-names' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/remoteproc/fsl,imx-rproc.yaml

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

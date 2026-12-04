Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796346037;
	b=XU4h2eWJKO54HyUswT1Zyh2wQfU7K08kM2rsUiqZbVvBWnjRjk0hJw9DMUZiC749FR2r
	 sgGgrCddsPyJQDO4btNjNbn8KKogINTaqSyOcKHEhzBANmza/U/kykC5mZW304UutlvTL
	 +csrlkyH+X7AdV/SuzT56xO6qpiw6wNnGJ/sZHML4Kz4b8eVxDkgK/o0qVcXhrDHNHgGw
	 A06cXz3BaTS8y2qgf1caXv4s6Im4JH+bJ814Gnt5S89Zmxq28RlN2xk/f9CP1VNgeR89X
	 aksv2Y3XLYI8XbNsyf4XTcg6JoTB5VrJvZmDVEVbY0R5kDB4tjTPeqr9mrDDD2Y4u7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796346037;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=wwpFQmNzzlv2ru4+lSga8ISlkQIrQMLpd+WJmABHW9U=;
	b=zh0TyCd8S+KAu4eatoiA4As5XFE142LfM6/61skzd4x9AMSEQrEwJUPm4V4D7YwbYPQr
	 WDVDgCuqRPw2PcEybupkAD9LSP5WaD/9OjK5gmd+NKveUC9QFzIl1lOwKP6TKi1Klff2z
	 M5cgHhkvgTJq4thupugFcr2ouH2xIAC2j9z1ptgcNuAMlpcI9oxVUV2gviqbAuToKnzp0
	 5rUX4XDoXYPUBnoY5b4D1BDASZiRe4Qw7uJ+PYIpxZtrD/nPfermk1/v1PEW9gHvHWj3Y
	 S8JHtCu+yW7IGpzDfpEHAynO2V9WC7ihP960S0oTU2HvrWlG0mgl+KzmAZq41wydF+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iCpI8mm8;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47869606A330
	for <oe-kbuild@lists.linux.dev>; Fri,  4 Dec 2026 01:00:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47869606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iCpI8mm8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796346037; x=1827882037;
  h=date:from:to:cc:subject:message-id;
  bh=wwpFQmNzzlv2ru4+lSga8ISlkQIrQMLpd+WJmABHW9U=;
  b=iCpI8mm8+UattSsY5djUYlJE56u9Uy/0oga0e+HvvgOLfmCz0/nFn8G4
   ktznSMhBeBzjrfiKxlarWPeh/E51P0a82ykk8bcUr3xKs+jJlJCK4AEGR
   EaZe/yEkp2WgX5IhXfjaZy6AOTYF4/qRlTzet+U3XAX7LcLcsL/GyGRsP
   AOA0sp5zkOhL0OHGtCINmlRQNMnAJl72yntjKCbrIOfG3IejDnIH2Qypd
   1OW8Gc4iZ6ACrrdPTTOyD/VlNSiZ/Dsw8gIldPU0Ln18+KDqHfDIh4qca
   iH+B5MI1JnHCtYDiQwrKgmBhJ31BAxA28IB9ZP9+XY0x0Xr+jB3eCuxwG
   g==;
X-CSE-ConnectionGUID: Zw+gY59YQrWHVKaaPAAoRA==
X-CSE-MsgGUID: EkjBast2RvGbjGoei0IX7A==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5425618"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5425618"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 17:00:37 -0800
X-CSE-ConnectionGUID: eIxwGKGrTuy63sl6diYPbA==
X-CSE-MsgGUID: 0KDA7WJoS2yAeTIOOoxtiA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13984238"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 03 Dec 2026 17:00:37 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZHf6-0000000046Q-2DT2;
	Fri, 04 Dec 2026 01:00:32 +0000
Date: Fri, 04 Dec 2026 02:00:25 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [frank-li:imx/dt64 137/193]
 arch/arm64/boot/dts/freescale/imx93-var-dart-sonata-m33.dtb: remoteproc-cm33
 (fsl,imx93-cm33): 'memory-region-names' does not match any of the regexes:
 '^pinctrl-[0-9]+$'
Message-ID: <20261204015849.l0SmLnYq-lkp@intel.com>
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
head:   ee632742ae09863a6c0f2d6b12c3d20fd93fa255
commit: df9c60741e857ee54c8619e069854e110d05e612 [137/193] arm64: dts: imx93-var: Add Cortex-M33 configurations
:::::: branch date: 5 hours ago
:::::: commit date: 8 days ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261204/20261204015849.l0SmLnYq-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204015849.l0SmLnYq-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261204015849.l0SmLnYq-lkp@intel.com/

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

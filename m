Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796225653;
	b=Xv0EbLfdqNZ31d4AcLW+9zr/FFCx/TbVZg5RKDhG/7chbS6gYw4WrOPRQv2moJTLIYAK
	 nIN7cw15vv1KkT8YN2whspv5SWdr8FFjePowaWPwXgKV7x1ZaG8hN6AakuexaKd7F25mW
	 yDH+MjubiSerObPvko+wGr48R4BbxGmqk9PI2HCF2hfkwxp6zznizQwJhtAAtN5S74L1F
	 legyHrvQx6kTgqUfirlMny35VIPSYqHXElzYfIG5azONqyTew1zXbXvFd1i/A0D5PzRIH
	 5ciD+ohPfDjwq+aNDYhlGMRAwBdF7dxGQGzp8UQDz3Gjx/BgG6frvowyQKhrDJsYS6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796225653;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=VmPipfO7Vn4ELyps3Ai0M5VSmgIT+3N1vxPOmj+Qa7Y=;
	b=qERicL/mwHF17sImOsybx+uFklB+/K0XZZrcNBHnLFvbYy8BqVf5SsCDBJ6fNphhVAyF
	 VLosuDFO+G/eHDKtJHAzJRyQejS8He8NnGIeCfM/+IfZb/Wu+PllaAI6HOrnbRV7NEapl
	 e/YCgB6R6Kk7ixjwl0Z8BvAVoK/39dF/pOEbqVDJIK8XEd/NpFCLNOBLse0lQ0/YvQNRv
	 A9AyF8AHI5kQTJuUN03oc4XxsrPfTJDw1DKSDxhPrX+/e2PNNYkAqKlAV/IzJ1+8GhUh3
	 FbpONbldmU1DHRtCDSy6QtZfJuIgtwtiYP5qzlGjWRa9ivVfBxqx7IJnA5KlTkPiXzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ndyq8us5;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39F3F606A31A
	for <oe-kbuild@lists.linux.dev>; Wed,  2 Dec 2026 15:34:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39F3F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ndyq8us5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796225653; x=1827761653;
  h=date:from:to:cc:subject:message-id;
  bh=VmPipfO7Vn4ELyps3Ai0M5VSmgIT+3N1vxPOmj+Qa7Y=;
  b=ndyq8us5m9mlcxqhKqyuy6fsBeeaSg9moP4JDYvq1bJ8/vvwoKmcDm7n
   W2ZrBQgT8NIutDO7Kd/BrLDsMqisWIoy8CE0XYjALlSx5kmOMoK9Wv9Pl
   /vdWzEKfmRoRrnAMcbKOYhzYR3b7fZWsJH6MfTAZFkuyfVMkL1QJA6z7N
   Chj2sfPnuZgxQ535DxPbSSMLJmFOMqVSWQqRzIxf/O1BcF++UwTks4zMX
   z7OlIolGLuqWdL9PT6Ndj70AWUA5c3eraR7IUz0jWWaS7y4kyvXFjzb77
   mb3jMNORMO9srZqgL9WLrBgzvljXukbbuNk6bTq6k2ufl3wgbOFVqZpDY
   w==;
X-CSE-ConnectionGUID: 2WT18qayTTKa2qmRo54JTg==
X-CSE-MsgGUID: y/fAcYv9Qxqt1/aPB+czfw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5151066"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5151066"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 07:34:12 -0800
X-CSE-ConnectionGUID: R9J5Zz8bQ4+qllhv2Lbszw==
X-CSE-MsgGUID: FC0N3fxQQ9aWYtIZ5B2Dtw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="15518268"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa013.fm.intel.com with ESMTP; 02 Dec 2026 07:34:11 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYmLR-0000000032w-24pd;
	Wed, 02 Dec 2026 15:34:09 +0000
Date: Wed, 02 Dec 2026 16:33:46 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [frank-li:imx/dt64 155/167]
 arch/arm64/boot/dts/freescale/imx95-lec-ipi-smarc.dtb: gpio@43810000
 (fsl,imx95-gpio): clock-names: ['gpio'] is too short
Message-ID: <20261202163132.DjHBNkst-lkp@intel.com>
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
TO: Dinesh kumar v <dineshkumarv85@gmail.com>
CC: Frank Li <Frank.Li@nxp.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/frank.li/linux.git imx/dt64
head:   3492dafd09c444461205628602ceed56cb2b6018
commit: e66118592efa5477cbef51f9397b6e4c52591964 [155/167] arm64: dts: imx95: Add ADLINK LEC-iMX95 board support
:::::: branch date: 18 hours ago
:::::: commit date: 23 hours ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261202/20261202163132.DjHBNkst-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261202/20261202163132.DjHBNkst-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261202163132.DjHBNkst-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
>> arch/arm64/boot/dts/freescale/imx95-lec-ipi-smarc.dtb: gpio@43810000 (fsl,imx95-gpio): clock-names: ['gpio'] is too short
   	from schema $id: http://devicetree.org/schemas/gpio/gpio-vf610.yaml
>> arch/arm64/boot/dts/freescale/imx95-lec-ipi-smarc.dtb: gpio@43810000 (fsl,imx95-gpio): clocks: [[24, 119]] is too short
   	from schema $id: http://devicetree.org/schemas/gpio/gpio-vf610.yaml
   arch/arm64/boot/dts/freescale/imx95-lec-ipi-smarc.dtb: gpio@43820000 (fsl,imx95-gpio): clock-names: ['gpio'] is too short
   	from schema $id: http://devicetree.org/schemas/gpio/gpio-vf610.yaml
   arch/arm64/boot/dts/freescale/imx95-lec-ipi-smarc.dtb: gpio@43820000 (fsl,imx95-gpio): clocks: [[24, 119]] is too short
   	from schema $id: http://devicetree.org/schemas/gpio/gpio-vf610.yaml
   arch/arm64/boot/dts/freescale/imx95-lec-ipi-smarc.dtb: gpio@43840000 (fsl,imx95-gpio): clock-names: ['gpio'] is too short
   	from schema $id: http://devicetree.org/schemas/gpio/gpio-vf610.yaml
   arch/arm64/boot/dts/freescale/imx95-lec-ipi-smarc.dtb: gpio@43840000 (fsl,imx95-gpio): clocks: [[24, 119]] is too short
   	from schema $id: http://devicetree.org/schemas/gpio/gpio-vf610.yaml
   arch/arm64/boot/dts/freescale/imx95-lec-ipi-smarc.dtb: gpio@43850000 (fsl,imx95-gpio): clock-names: ['gpio'] is too short

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

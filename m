Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796349820;
	b=3me7SFIuiJkWyKqDMOpgB0m9awp0PK8wEOsc0LpMFIwFeSwzIAYjKyupKo6AzGkGagQi
	 VxyLj97tZzlqNEtPVtyuJcCNgrMjx4ch8qD3JgX2Sbf/EQ19aJXOCt1bnRh2QcIM8g9KP
	 BPmpODPy2CNUuittCZd2nDOXFSClylYiADWFbicCgYDL2zJV+vS8FXKaL0fCm42aFWi6g
	 yJYMjPqKOtMfTXyrcf7pq1hO3g8VeR4s9+5NQxQW8cyYUdCUUYOKRsz6P5Q6pgiNFwDiK
	 BJqqQSriiBug+1xxzoYD5Z80UFnkztiro0A+Tlv40hDRtkUaXeBnFLdtBHWW7IIFCNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796349820;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=iD1hXm788AYBQi9p8QPmTGkLA0SLugSb0/PUVoZi4I4=;
	b=qE/WPM+FF07xvtRdfVQJBTllpzk6ZEjpzEJ09+IEF3tELNXPZvSBRNsV0TFmSC1ShOdb
	 KuGQdS3pAZHG3P0zO60Z6D5A5J/8wZ7ByCqhx5WV60t8FDiJezdd7Hk/RuDLrkAlQIP8X
	 nv+0V0cYzDOSHbET7XlOH6IaRPFoSKrW6iCn4L0Jr7A1pwP6LOv3VBe+ANJrkTNENJ/Th
	 gVJB+ZLKouSvHNzJuloyneS7DORPSHu9JhMJ8wa0RG1JqK10bVFRhos/ECcFpQaHJmvpw
	 4Q/StUPu5Cvz/X78dNaT24PKaeVew+n7Kvb0nsYuhA1vfW/zqMRh4I9vCDL7wOGisGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nB9aL4Sd;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95EC6606A32D
	for <oe-kbuild@lists.linux.dev>; Fri,  4 Dec 2026 02:03:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95EC6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nB9aL4Sd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796349820; x=1827885820;
  h=date:from:to:cc:subject:message-id;
  bh=iD1hXm788AYBQi9p8QPmTGkLA0SLugSb0/PUVoZi4I4=;
  b=nB9aL4SdYFrdhpUUUJbQ6oBargOIhEYZ4cfEVaeKjUlEeDZTrsNApPss
   TPMxQBeNgCZzRLreqUZFcTYDSMEQ0vOX5MNK3c0hx1F+lLUstJRR59PpG
   q0fxdsiMXGykgrgRMjXMCK8KfbX3+HMu7zrv4PS3Uctbnv0BugNhyCNzF
   ldcm81yEF27y5jsIJwQ7reqFODhdy4d47HQHj5UU+WX/g6PtLmnTwma+3
   d1ozUafJdoDj3iJ8cSypHZBMRIqtPp8pdRWgzCpt/J6N8Pi1tVkrLoBCT
   AANKD9gwolneGw9rxZEQnKs0uFsZSe6Modn/ymG6VJwI8QVEmK7/MN9PQ
   A==;
X-CSE-ConnectionGUID: VGvrV01vT3S0OHEAc//EqQ==
X-CSE-MsgGUID: 99DI6ufnQdecytl+6LJP6g==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5322662"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5322662"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 18:03:37 -0800
X-CSE-ConnectionGUID: 9tTbkYQ2SYqhCbJHEL6bJQ==
X-CSE-MsgGUID: PjblxzHzT2CcTV6QvgoAaQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13793615"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa004.jf.intel.com with ESMTP; 03 Dec 2026 18:03:37 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZIe6-0000000047q-0qn1;
	Fri, 04 Dec 2026 02:03:34 +0000
Date: Fri, 04 Dec 2026 03:03:30 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [frank-li:imx/dt64 155/193]
 arch/arm64/boot/dts/freescale/imx95-lec-ipi-smarc.dtb: gpio@43810000
 (fsl,imx95-gpio): clock-names: ['gpio'] is too short
Message-ID: <20261204025559.TQGODejw-lkp@intel.com>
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
head:   ee632742ae09863a6c0f2d6b12c3d20fd93fa255
commit: e66118592efa5477cbef51f9397b6e4c52591964 [155/193] arm64: dts: imx95: Add ADLINK LEC-iMX95 board support
:::::: branch date: 6 hours ago
:::::: commit date: 2 days ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261204/20261204025559.TQGODejw-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204025559.TQGODejw-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261204025559.TQGODejw-lkp@intel.com/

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

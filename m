Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556537;
	b=2EXJaQ55XOKPWfyPBKW7LLoc4WULMx5L9Hvdl7kmgT3UpQ7olrT2GZyinsheLHiFIwJT
	 VvRvnvU76GsOLboqsDoj6yoNDyC9XxEGaWKu9uJTuep93rVSWaVJTYk/A3M7g0OZL9uo6
	 UgDOVcagiF053bH14vQQPe0F5LA08sDiAqZmJWIFn3fFQPZH6qXsdEQB/ERMTC2zfB8QO
	 io5sEfVkDrFVCwBoJ5+dEo8nf+Vu1ALOAs7ATDphWsMAOFmJgXi8xNlswozYG7IIpmbt6
	 NqZPAvXy92Jea5XmjclH2U9SszIMBF3Xxc8qoNXCyr3JITdV6vrk5AWvdkakGguhFOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556537;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Z88HjSJPHh0srwuwsh0dePLOG1HYIYObk0A2DnU7jz8=;
	b=RmI1pkj3AodMoanqsJgKr9sBwhqqty5oyblWknci6PVe6CEyfcxLOIEHQRXyW9VeNkQi
	 txmBGR6fh8eSbacxK2dY9+5TOeld921+Byaoq4oJHJuSNTJk+HcoO4FToWdcwMTFab/Q2
	 ndEU76OlmdvRtmFrdQkSF0Umj5D5r1ygAOH8dl+HPRlIcpiSqZn5aimRGemTGhjYXlT/N
	 N0AzcBKcNf2AlhIIm/xqGxQYASKeZ3xwAj5pNDC4FemnNGQdbHNI2L73o3w47uZm4waL8
	 F91sz/tX0WM4NmTIHL47BuhJ8XSiAUr466K/K6qpacZPWWwYNqeAxLPDpWGPrvaeD7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kD2vtHTm;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84AA6606A324
	for <oe-kbuild@lists.linux.dev>; Sun,  6 Dec 2026 11:28:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84AA6606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kD2vtHTm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556536; x=1828092536;
  h=date:from:to:cc:subject:message-id;
  bh=Z88HjSJPHh0srwuwsh0dePLOG1HYIYObk0A2DnU7jz8=;
  b=kD2vtHTmWcN7M2Kpx3cK+uqziMxqY0DwerkUPXLeSz7vvb683kHHq2Hz
   4JDZPVI03MyTO0lW/xyrRk05WfIi6Pjrp6lUiLkmnxKl2iUIJVlhBpbVP
   UzPdQyGLcjbei7apBbaKqYhtCxMwi7gblWEpTtJZ1mH1nRWcTa1TMSGFx
   MFYQwQCAFJNfi0N3OChtltCmyyx+CdY34nSUilZg8Hsrl4hNvbMWRm7xN
   HpogU7CL9cAnH3Is0kINWmO5qFNJJ6Jedvwi4VI3J8vuewUvrgCW528z9
   bdhTHA0zIKDRrDwJ1fewbQQnVoUS1TtArcTD0O4YDAF/fmbyhEYKG+Cl9
   g==;
X-CSE-ConnectionGUID: XsQqJMKhSvWsGx78Oa+Jzw==
X-CSE-MsgGUID: 96PVelWoRPC5+icqnma5DA==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5498689"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5498689"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:28:54 -0800
X-CSE-ConnectionGUID: 7Npypq83QP2cvARhZfcxgw==
X-CSE-MsgGUID: HK44yT2LTga9+xzXG9BrsQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14804089"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 06 Dec 2026 03:28:54 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaAQG-000000004vi-1D1i;
	Sun, 06 Dec 2026 11:28:52 +0000
Date: Sun, 06 Dec 2026 12:27:59 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [frank-li:imx/dt64 155/193]
 arch/arm64/boot/dts/freescale/imx95-lec-ipi-smarc.dtb: gpio@43810000
 (fsl,imx95-gpio): clock-names: ['gpio'] is too short
Message-ID: <20261204182945.aAU7wak3-lkp@intel.com>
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
:::::: branch date: 22 hours ago
:::::: commit date: 3 days ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261204/20261204182945.aAU7wak3-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204182945.aAU7wak3-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261204182945.aAU7wak3-lkp@intel.com/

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

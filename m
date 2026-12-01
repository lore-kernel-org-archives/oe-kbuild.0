Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796085707;
	b=MF+gyo1seQL/yLPkeuDRMhJ4nAtRz2aYWzxDth2USp/d4I/6vNzP2rPrh6dMuqlITZgL
	 XptDeBQbX2GjwRMDa65IULu0rzjT1Qlf0uQ2e0TGR2yx8GXZNn9JiV41Sd4agyXhj1W/I
	 BWHWIH9gppIp6ymQd6UdWa0XMXAe595fymoApoFYwIaM1bvKfo3euMw4FwbG8YkOyjaum
	 GYcyi0XtaAI2/I0XdyJbh4SxNdo9BqsbtWGdPiKyjZEcfH1mdSMxc2VkJjxCTXwvv1YIj
	 Ja9eihTne1dXdb5qdA9/vUHJVIQec7KDzC2W0sa/233IxEd5bvwNgvoYzOY5uYeOY/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796085707;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=il1KsRYXj1itVG3lcINT7fao2vNDaiRFJR8s3+soua8=;
	b=vay9UQKSRuET5QOhGMH+Y+jegh+AmCHDeTPL5FHYV8hJhKY6HRBq3z8VYKZ5hNZFR8z7
	 XUXn/80vtm4jyUrydYD4PNMCJ6jsTa4WEBr0WhwixoNuUAwoOb2ucCAqkVPW6KgiEhmV3
	 4+1OjmRpGstzeTQOf6hM+Wfaj/sr58+2nE2zCHeZBVgxsguumYdQLvBwePqXXefKEBa3Z
	 aGPGmDyY5z8KtDtUEOLIUfjMBkBagx0ZL2xasnI9/+ZCSj49mGk/ITyjulFtBPuyQM/Rf
	 fBwur4TFIJqHbgDE/qe0GLCjgFE85DEfr6NjD/ZFHFv2k9ao5Ts2sPl0msXSwTTP0IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hLZIu7OD;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8FBD606A31A
	for <oe-kbuild@lists.linux.dev>; Tue,  1 Dec 2026 00:41:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8FBD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hLZIu7OD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796085707; x=1827621707;
  h=date:from:to:cc:subject:message-id;
  bh=il1KsRYXj1itVG3lcINT7fao2vNDaiRFJR8s3+soua8=;
  b=hLZIu7ODOBOFTvegXRNgGZHfRs4p/AtHMhGjLP58kEYUZjHKdISFiE1S
   qk8lmykCm2iTXHlFKCVv3VoDYPIAVwsw296lLq+Zxl8X/LOtArY727Y80
   ss4d58kwE+Exs6EcKOpiGxfA0niMlxlA139ZnBAxOAqYkkG1lYNZz5Cd1
   oRNYZCi7w5YTotd03S/fN5dLxMU2WhlHpvfIZg9e+BdR9E7TnV3bPgJmc
   UIGQdLjN+w8FN8fKPymalJzRXR5ISxlnWKC9Jb1Psp4i3pfNf/PdP3Kh9
   yGdsiXkXT4GJTT8vMPa0RA2XjYLPTR+diFSrox3ToIzDzicD831pmC+T7
   g==;
X-CSE-ConnectionGUID: QpM3nk6zQ0i5HNxPxgbHjA==
X-CSE-MsgGUID: uBtwq81iS5CEEM+UwKx50g==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4944113"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4944113"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 16:41:47 -0800
X-CSE-ConnectionGUID: lx6Vsn3rSSy8tStbtFbstQ==
X-CSE-MsgGUID: yDJCCh6nSEuUfHn3we53ag==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="13483829"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa009.fm.intel.com with ESMTP; 30 Nov 2026 16:41:46 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYBwF-000000001X8-2p5K;
	Tue, 01 Dec 2026 00:41:43 +0000
Date: Tue, 01 Dec 2026 01:41:28 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [frank-li:imx/dt64 142/152]
 arch/arm64/boot/dts/freescale/imx8mp-var-dart-sonata-m7.dtb: imx8mp-cm7
 (fsl,imx8mp-cm7): 'memory-region-names' does not match any of the regexes:
 '^pinctrl-[0-9]+$'
Message-ID: <20261201013207.3D6t7Wzb-lkp@intel.com>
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
head:   4fd36177c1281252290436f27a034d4473aa2744
commit: 155719b8c629e560c940e601db9af057fca7282f [142/152] arm64: dts: freescale: imx8mp-var: Add Cortex-M7 support
:::::: branch date: 5 hours ago
:::::: commit date: 5 days ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261201/20261201013207.3D6t7Wzb-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261201/20261201013207.3D6t7Wzb-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261201013207.3D6t7Wzb-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
>> arch/arm64/boot/dts/freescale/imx8mp-var-dart-sonata-m7.dtb: imx8mp-cm7 (fsl,imx8mp-cm7): 'memory-region-names' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/remoteproc/fsl,imx-rproc.yaml
--
>> arch/arm64/boot/dts/freescale/imx8mp-var-smarc-echo-m7.dtb: imx8mp-cm7 (fsl,imx8mp-cm7): 'memory-region-names' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/remoteproc/fsl,imx-rproc.yaml
--
>> arch/arm64/boot/dts/freescale/imx8mp-var-som-symphony-m7.dtb: imx8mp-cm7 (fsl,imx8mp-cm7): 'memory-region-names' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/remoteproc/fsl,imx-rproc.yaml

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556536;
	b=Z6wGxc4UAC13ObH3cFhWeSaRiRveVfrkdRYxAPLwzu4IuL0cfKoglCJeDcTw82FbjQNs
	 3L2IAzd/MDhriqUzrPdiLqgYslReZoKeTQ1zXyl4fmBA3yYJquTMe5XCOU/ZUcGZ/ClVk
	 kTnEzAbCluvvQCGQt60y/2K08xZME+FqCb3mkZLm4w7ZgcEEYdmctktfpOA8Q+JH71M00
	 +6uBC2FI9N8MQo0Y4TfOeNTCs2OIhdzVV/91aECuE7LT/PSc6HSDz4cmRi6wJhLD4d/KI
	 2eTwKERl5lKjVGEsieDT6TFiUc32/uz/sF+G5BhAeekgfITgj1lsdy+NyG7vhnjWGOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556536;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=uEy52AyixGqrkm16bfl5ahmnJUKFyY3K155n/Xfmi1I=;
	b=BJLElvFqB+8q3ZjH/fXX9WaD4fFw/9QdW2YM5v3V6LCfp7tNv3Q8H/3qhqD5EMphNPKF
	 FfPvP2uOvuBL/TriRorefPqwTuufkknJJq8JECdKXyXEoyru02mezo6fNGnYN03W0HnXv
	 nWcDPFhWEMIbE9RRrumunr6AMA4d3w6H29OZCsfT7imDQG/+Y0JomXNPs6IfegK1V+7LF
	 jjluqoI7j0oAOeTI7Vwe/TrTALCmt+TxJTJIUmdvq4twdGcZBiUuUupUCJpHTCh6i5qX7
	 Vevgi6slZBYGuZ4TWko6l7v29KFvwtYBDq+QPB0hDqzfgmOTKJCPHgou8S9iNcbSgGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=a3yx+k5R;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5CEA606A324
	for <oe-kbuild@lists.linux.dev>; Sun,  6 Dec 2026 11:28:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5CEA606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=a3yx+k5R
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556536; x=1828092536;
  h=date:from:to:cc:subject:message-id;
  bh=uEy52AyixGqrkm16bfl5ahmnJUKFyY3K155n/Xfmi1I=;
  b=a3yx+k5RvFipBP+olCX6Q8YIL/BNLzUDQQaLzAa+I1y6PmX7nrwQtNpK
   Tk+jY3pg4Mo23oh/JAM9mxNZPuCq8VZraw3DyNLEAPBEGO3KTSgy7eddd
   tcH253Mer2zrF0m7SvuXULiJLYqgRiuyuOTptFbhdbbIcfsHU+q1qaKNq
   8ygGwcQJP485qkJfXRJ5Cfsky5kEQZ1m35lhOmWzeUrb7gzbeF6nH9c5Z
   v7DrdMOaaNXf7ZrBA2YgO21VhS9yWwQT5+hSB7m2ppCAL8OqO8VXKW7GZ
   B9qZYt3kpDoVz+4aIZIizU4WWHPseiaqls4oCTKNXUoXw981YcZgti5Ik
   w==;
X-CSE-ConnectionGUID: BC/iyMeVQDKqW7eHAqZ6UA==
X-CSE-MsgGUID: id2UlTwwR8adjcMZlKTA5w==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5393274"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5393274"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:28:55 -0800
X-CSE-ConnectionGUID: oFUKlIXHSN6caZ7FXvG9fw==
X-CSE-MsgGUID: vFW19xn9Q1eOKSaN0jY9Qw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5930766"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 06 Dec 2026 03:28:54 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaAQG-000000004vf-12QX;
	Sun, 06 Dec 2026 11:28:52 +0000
Date: Sun, 06 Dec 2026 12:28:03 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [frank-li:imx/dt64 141/193]
 arch/arm64/boot/dts/freescale/imx95-var-dart-sonata-m7.dtb: remoteproc-cm7
 (fsl,imx95-cm7): 'memory-region-names' does not match any of the regexes:
 '^pinctrl-[0-9]+$'
Message-ID: <20261204193147.yTX6I9eD-lkp@intel.com>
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
commit: ce3fb16c792be10ac3b5f29a6d8a6460e4f396c9 [141/193] arm64: dts: freescale: imx95-var: Add Cortex-M7 support
:::::: branch date: 23 hours ago
:::::: commit date: 9 days ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261204/20261204193147.yTX6I9eD-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204193147.yTX6I9eD-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261204193147.yTX6I9eD-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
>> arch/arm64/boot/dts/freescale/imx95-var-dart-sonata-m7.dtb: remoteproc-cm7 (fsl,imx95-cm7): 'memory-region-names' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/remoteproc/fsl,imx-rproc.yaml
   arch/arm64/boot/dts/freescale/imx95-var-dart-sonata-m7.dtb: gpio@43810000 (fsl,imx95-gpio): clock-names: ['gpio'] is too short
   	from schema $id: http://devicetree.org/schemas/gpio/gpio-vf610.yaml
   arch/arm64/boot/dts/freescale/imx95-var-dart-sonata-m7.dtb: gpio@43810000 (fsl,imx95-gpio): clocks: [[25, 119]] is too short
   	from schema $id: http://devicetree.org/schemas/gpio/gpio-vf610.yaml
   arch/arm64/boot/dts/freescale/imx95-var-dart-sonata-m7.dtb: gpio@43820000 (fsl,imx95-gpio): clock-names: ['gpio'] is too short
   	from schema $id: http://devicetree.org/schemas/gpio/gpio-vf610.yaml
   arch/arm64/boot/dts/freescale/imx95-var-dart-sonata-m7.dtb: gpio@43820000 (fsl,imx95-gpio): clocks: [[25, 119]] is too short
   	from schema $id: http://devicetree.org/schemas/gpio/gpio-vf610.yaml
   arch/arm64/boot/dts/freescale/imx95-var-dart-sonata-m7.dtb: gpio@43840000 (fsl,imx95-gpio): clock-names: ['gpio'] is too short

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

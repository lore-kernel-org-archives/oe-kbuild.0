Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556475;
	b=vY+iyjrtPnEpbefu3OGaO0WfG2W4BvURkRqFOiM/7USC5/hGABcuEpIMSUmTBSoiNR5w
	 ZlTzGATwHPnYbozAEnwt4/pqp06RmgJPol/eysFo20pUptVncYkdVgMmqoohMFkf+dcja
	 Yz+1v/lN03kUSyLnlcgRJOjNeuATurQVPQCbkd8ZwY82fRpw3oiBue/FOOjNVh6gibpt7
	 X4S04uYJbHWF+4UxD/DqlsvN+h6e8ML2eksxfv44qA+rVwG/N23uC3pDdQd0dyUvhdvzm
	 UYyinM87Yd6e9WN9+kxaEhful037DHRrSN9+laKGxuIzGmq2FqO38MO2XBTo3h92dgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556475;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=0GBnqtS/1QQihVUcszRR+DE2byewJYBkAs6zPH78yYo=;
	b=xfyoCLwVv8QnFnAQT0MviH4PpyoR5/65JUcKkNTkdysyf3FdLOo6GcDZ6wxbunrcXcZ7
	 ntJASbF40+DHNooo7z5A6MYsB9qb5iSoqErIhfT1AJ/0mp2GvPcTLGzbnKey6OyYU3Ne/
	 Oq4bQohLA0V5VaWfRZp9No/6S0IEmmjpaqTMZdb7TKxq8nCJXzv6RypBzNlulXEkMB8nT
	 EcNKklQiaqvksIxBfrYEsjOgGVt9levow14BeSsmQj6Sjjo1hvgEcsH3mrFCnnWBAyMud
	 GGgAB2NuusPLXWG2NPwTAqWCmNo+bmMnSCoObHrezpfCE2rziNtm+N9+PeamOSToXhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=U7tDGUQy;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51ACD606A333
	for <oe-kbuild@lists.linux.dev>; Sun,  6 Dec 2026 11:27:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51ACD606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=U7tDGUQy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556475; x=1828092475;
  h=date:from:to:cc:subject:message-id;
  bh=0GBnqtS/1QQihVUcszRR+DE2byewJYBkAs6zPH78yYo=;
  b=U7tDGUQyFhq3s5CnPA35fCR0VRDl6BWW5RaSdDQlcXsaiudUIpbGqHe/
   kLhuedWvionUk30bI7xn6aQuJLSUy0VqF7kYLL0OZIQY4ntwEJXTNsKFo
   z9/bfwHateqrm0jEhtT0tR0gjIa/7A3BK70MA62euPDCchbJmUiuJE7CW
   dxifnKqSUMN8gUwYvaEih3ZeO/cP+rADJWal7DR3zlA45zez0u8f5mr4b
   giXlnIZFhCXP2QzJeuiCFwpRF39TgaWDmj0dolqV+Cufz9vdKLcdRW0wt
   RO/KbKtinfD2929l1QcXHCUsOhB7M2UlWIXj+TotNrjIz+uGwc1OOn8lJ
   w==;
X-CSE-ConnectionGUID: BflSTtGUSGm1D0JBEnUBBA==
X-CSE-MsgGUID: JGmGhvUFQpixWbLsdoiHIQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5384236"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5384236"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:27:53 -0800
X-CSE-ConnectionGUID: MmL/CtUtQzSkYd1XBlp4ww==
X-CSE-MsgGUID: VTHLFST2TRynCba8ZOqPkA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14498740"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 06 Dec 2026 03:27:52 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaAPG-000000004tF-2Qkx;
	Sun, 06 Dec 2026 11:27:50 +0000
Date: Sun, 06 Dec 2026 12:27:32 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [geert-renesas-devel:renesas-dts-for-v7.5 33/33]
 arch/arm64/boot/dts/renesas/r8a78000-ironhide.dtb: gpio@c1080110
 (renesas,gpio-r8a78000): 'gpio-ranges' is a required property
Message-ID: <20261204123615.07RummDv-lkp@intel.com>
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
CC: linux-renesas-soc@vger.kernel.org
TO: Marek Vasut <marek.vasut+renesas@mailbox.org>
CC: Geert Uytterhoeven <geert+renesas@glider.be>
CC: Linus Walleij <linusw@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/geert/renesas-devel.git renesas-dts-for-v7.5
head:   5eca4bca6022171c1e985373542996d17df498a6
commit: 5eca4bca6022171c1e985373542996d17df498a6 [33/33] arm64: dts: renesas: r8a78000: Add GPIO controller nodes
:::::: branch date: 19 hours ago
:::::: commit date: 19 hours ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261204/20261204123615.07RummDv-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204123615.07RummDv-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261204123615.07RummDv-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
>> arch/arm64/boot/dts/renesas/r8a78000-ironhide.dtb: gpio@c1080110 (renesas,gpio-r8a78000): 'gpio-ranges' is a required property
   	from schema $id: http://devicetree.org/schemas/gpio/renesas,rcar-gpio.yaml
>> arch/arm64/boot/dts/renesas/r8a78000-ironhide.dtb: gpio@c1080910 (renesas,gpio-r8a78000): 'gpio-ranges' is a required property
   	from schema $id: http://devicetree.org/schemas/gpio/renesas,rcar-gpio.yaml
>> arch/arm64/boot/dts/renesas/r8a78000-ironhide.dtb: gpio@c1081110 (renesas,gpio-r8a78000): 'gpio-ranges' is a required property
   	from schema $id: http://devicetree.org/schemas/gpio/renesas,rcar-gpio.yaml
>> arch/arm64/boot/dts/renesas/r8a78000-ironhide.dtb: gpio@c0800110 (renesas,gpio-r8a78000): 'gpio-ranges' is a required property
   	from schema $id: http://devicetree.org/schemas/gpio/renesas,rcar-gpio.yaml
>> arch/arm64/boot/dts/renesas/r8a78000-ironhide.dtb: gpio@c0800910 (renesas,gpio-r8a78000): 'gpio-ranges' is a required property
   	from schema $id: http://devicetree.org/schemas/gpio/renesas,rcar-gpio.yaml
>> arch/arm64/boot/dts/renesas/r8a78000-ironhide.dtb: gpio@c0400110 (renesas,gpio-r8a78000): 'gpio-ranges' is a required property
   	from schema $id: http://devicetree.org/schemas/gpio/renesas,rcar-gpio.yaml
>> arch/arm64/boot/dts/renesas/r8a78000-ironhide.dtb: gpio@c0400910 (renesas,gpio-r8a78000): 'gpio-ranges' is a required property
   	from schema $id: http://devicetree.org/schemas/gpio/renesas,rcar-gpio.yaml
>> arch/arm64/boot/dts/renesas/r8a78000-ironhide.dtb: gpio@c0401110 (renesas,gpio-r8a78000): 'gpio-ranges' is a required property
   	from schema $id: http://devicetree.org/schemas/gpio/renesas,rcar-gpio.yaml
>> arch/arm64/boot/dts/renesas/r8a78000-ironhide.dtb: gpio@c0401910 (renesas,gpio-r8a78000): 'gpio-ranges' is a required property
   	from schema $id: http://devicetree.org/schemas/gpio/renesas,rcar-gpio.yaml
>> arch/arm64/boot/dts/renesas/r8a78000-ironhide.dtb: gpio@c9b00110 (renesas,gpio-r8a78000): 'gpio-ranges' is a required property
   	from schema $id: http://devicetree.org/schemas/gpio/renesas,rcar-gpio.yaml
>> arch/arm64/boot/dts/renesas/r8a78000-ironhide.dtb: gpio@c9b00910 (renesas,gpio-r8a78000): 'gpio-ranges' is a required property
   	from schema $id: http://devicetree.org/schemas/gpio/renesas,rcar-gpio.yaml

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

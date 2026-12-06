Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575392;
	b=lJ8YbySNyojZP8hSOBbKXgv3aUWfNv0EQdqmwHp/FsX1skwVLguitKaVfJ+s6UFwpRGo
	 n4Ojb0DlFR8VwCPEv0e3eO/xYsN7jiWwEcisn84ErIf0qqIDcEHnmIX47pmP5G27wvBP3
	 EiNG9ls9kTpuJxv66RnksJaaTqheCOO/tUJrP8Hvh0WauMp2tus55E2jKr3oy5Jm0j/Ol
	 v6xKAH/uZXP4q23DQ5Hax0H6YYRGid0C7nrnNr33NKZml7NztSiECjp/X1UI+2Ti38IDV
	 9tbalgeSK71l7XgsnVw9X2qcPDmCf6Hyoybw0G+DmT2ocjoEC13BZnxeTHQcRKJT/nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575392;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=LUJHo5BOQtHjUnr/0b9DsW6nDP5cM6N4qFkZBBKFgyI=;
	b=vmkFkaSlXDtU/NIgHQk5GGPeZ1h2VT2lkwA+y0tnsWZsyGnaH8Sf49MCLMr46g8NiWZd
	 mTGtcCbjt+8zrz96/xzoOgzl+MYE45f576mK9eCT23RWx2jlQNl9aeU+oetob0GSk8eVI
	 VFuWnPllAJEUwyKfeUrgaEVMuRgIB3tGFBm86LNgdHDoCbue8DU0U75VSOpkGHmvceLlu
	 wAwFqhnPsFPMAxMt/wqeBPpCYNCjgRBHhXhoSzJGtVK3VT5UWJa6HIfokYeQPwsJQGXJ7
	 HiXfivjk0FMB48DdZB9SnC8Xa26EnupB8V9AsmQmbmY9N1lhya4+GL2H5qCP4vC+frA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bElIrql6;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 047AE606A324
	for <oe-kbuild@lists.linux.dev>; Sun,  6 Dec 2026 16:43:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 047AE606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bElIrql6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796575392; x=1828111392;
  h=date:from:to:cc:subject:message-id;
  bh=LUJHo5BOQtHjUnr/0b9DsW6nDP5cM6N4qFkZBBKFgyI=;
  b=bElIrql6FwXhTipLjgWYNsVXign2wAqZs4/FxZOBcXjsrz5dcbHopKM2
   m/2NeGV9Q7WdqfF5lFDL945kMXf9DKY9Cdj2UJeHF9xBTVhZiHPXuKYiu
   z16V3EyBuhQzpP0njzZx3bDAzZXUL88fulGOSUxiMtkzOir2Eh8xoNDF0
   lbT8SxsfmHuA5qkZzbip2BW9RLNC+6gTlCffDjZ8cWkd8HoABWJJUtSjn
   HRrYaaTpt0qtQy+etsjHOGnriCyGz2HkjxCUjJCTs64jpP5WbioqIGuIg
   18s5muiQQRZj7qVqkkeSwZu+Zdk8LYMs8KugQrtsEr+BlSOw8dxygWR3o
   g==;
X-CSE-ConnectionGUID: QfBt/YgORiKLc+EJJDhGrQ==
X-CSE-MsgGUID: ec8cj+g7SICpPoWsVDlhWg==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5354917"
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="5354917"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 08:43:06 -0800
X-CSE-ConnectionGUID: jmlMRZy1RACRSlMrRskj3Q==
X-CSE-MsgGUID: idCD4ZiPTR2/i0IlbfcYZg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="14805998"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 06 Dec 2026 08:43:04 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaFKI-0000000054I-08ku;
	Sun, 06 Dec 2026 16:43:02 +0000
Date: Sun, 06 Dec 2026 17:42:54 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [linusw-nomadik:b4/ux500-dts-after-powerdomains 20/24]
 arch/arm/boot/dts/st/ste-snowball.dtb: clocks@8012f000
 (stericsson,u8500-clks): 'power-domains' does not match any of the regexes:
 '^pinctrl-[0-9]+$'
Message-ID: <20261206173702.qwWPfYSx-lkp@intel.com>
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
TO: Linus Walleij <linusw@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/linusw/linux-nomadik.git b4/ux500-dts-after-powerdomains
head:   ae42eb16eb9221996e254e026cead3f25fad4f8c
commit: a23de224783dcb75ee229f7c37915602bab10f2e [20/24] ARM: dts: ux500: Correct memory-mapped controller unit addresses
:::::: branch date: 2 days ago
:::::: commit date: 2 days ago
config: arm-allnoconfig (https://download.01.org/0day-ci/archive/20261206/20261206173702.qwWPfYSx-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261206/20261206173702.qwWPfYSx-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261206173702.qwWPfYSx-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
   arch/arm/boot/dts/st/ste-snowball.dtb: soc (stericsson,db8500): pinctrl: 'ranges' is a required property
   	from schema $id: http://devicetree.org/schemas/simple-bus.yaml
   arch/arm/boot/dts/st/ste-snowball.dtb: /soc: failed to match any schema with compatible: ['stericsson,db8500', 'simple-bus']
   arch/arm/boot/dts/st/ste-snowball.dtb: sram@40020000 (mmio-sram): 'power-domains' does not match any of the regexes: '^([a-z0-9]+-)*sram(-section)?@[a-f0-9]+$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/sram/sram.yaml
   arch/arm/boot/dts/st/ste-snowball.dtb: sram@40060000 (mmio-sram): 'power-domains' does not match any of the regexes: '^([a-z0-9]+-)*sram(-section)?@[a-f0-9]+$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/sram/sram.yaml
   arch/arm/boot/dts/st/ste-snowball.dtb: scu@a0410000 (arm,cortex-a9-scu): 'power-domains' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/arm/arm,scu.yaml
   arch/arm/boot/dts/st/ste-snowball.dtb: /soc/backupram@80150000: failed to match any schema with compatible: ['ste,dbx500-backupram']
>> arch/arm/boot/dts/st/ste-snowball.dtb: clocks@8012f000 (stericsson,u8500-clks): 'power-domains' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/clock/stericsson,u8500-clks.yaml
   arch/arm/boot/dts/st/ste-snowball.dtb: mtu@a03c6000 (st,nomadik-mtu): 'power-domains' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/timer/st,nomadik-mtu.yaml
   arch/arm/boot/dts/st/ste-snowball.dtb: timer@a0410600 (arm,cortex-a9-twd-timer): 'power-domains' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/timer/arm,twd-timer.yaml
   arch/arm/boot/dts/st/ste-snowball.dtb: watchdog@a0410620 (arm,cortex-a9-twd-wdt): 'power-domains' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/watchdog/arm,twd-wdt.yaml
   arch/arm/boot/dts/st/ste-snowball.dtb: gpio@8012e000 (stericsson,db8500-gpio): compatible:0: 'stericsson,db8500-gpio' is not one of ['st,nomadik-gpio', 'mobileye,eyeq5-gpio']
   	from schema $id: http://devicetree.org/schemas/gpio/st,nomadik-gpio.yaml
   arch/arm/boot/dts/st/ste-snowball.dtb: gpio@8012e000 (stericsson,db8500-gpio): compatible: ['stericsson,db8500-gpio', 'st,nomadik-gpio'] is too long
--
   arch/arm/boot/dts/st/ste-hrefprev60-stuib.dtb: soc (stericsson,db8500): replicator: 'ranges' is a required property
   	from schema $id: http://devicetree.org/schemas/simple-bus.yaml
   arch/arm/boot/dts/st/ste-hrefprev60-stuib.dtb: /soc: failed to match any schema with compatible: ['stericsson,db8500', 'simple-bus']
   arch/arm/boot/dts/st/ste-hrefprev60-stuib.dtb: sram@40020000 (mmio-sram): 'power-domains' does not match any of the regexes: '^([a-z0-9]+-)*sram(-section)?@[a-f0-9]+$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/sram/sram.yaml
   arch/arm/boot/dts/st/ste-hrefprev60-stuib.dtb: sram@40060000 (mmio-sram): 'power-domains' does not match any of the regexes: '^([a-z0-9]+-)*sram(-section)?@[a-f0-9]+$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/sram/sram.yaml
   arch/arm/boot/dts/st/ste-hrefprev60-stuib.dtb: scu@a0410000 (arm,cortex-a9-scu): 'power-domains' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/arm/arm,scu.yaml
   arch/arm/boot/dts/st/ste-hrefprev60-stuib.dtb: /soc/backupram@80150000: failed to match any schema with compatible: ['ste,dbx500-backupram']
>> arch/arm/boot/dts/st/ste-hrefprev60-stuib.dtb: clocks@8012f000 (stericsson,u8500-clks): 'power-domains' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/clock/stericsson,u8500-clks.yaml
   arch/arm/boot/dts/st/ste-hrefprev60-stuib.dtb: mtu@a03c6000 (st,nomadik-mtu): 'power-domains' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/timer/st,nomadik-mtu.yaml
   arch/arm/boot/dts/st/ste-hrefprev60-stuib.dtb: timer@a0410600 (arm,cortex-a9-twd-timer): 'power-domains' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/timer/arm,twd-timer.yaml
   arch/arm/boot/dts/st/ste-hrefprev60-stuib.dtb: watchdog@a0410620 (arm,cortex-a9-twd-wdt): 'power-domains' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/watchdog/arm,twd-wdt.yaml
   arch/arm/boot/dts/st/ste-hrefprev60-stuib.dtb: gpio@8012e000 (stericsson,db8500-gpio): compatible:0: 'stericsson,db8500-gpio' is not one of ['st,nomadik-gpio', 'mobileye,eyeq5-gpio']
   	from schema $id: http://devicetree.org/schemas/gpio/st,nomadik-gpio.yaml
   arch/arm/boot/dts/st/ste-hrefprev60-stuib.dtb: gpio@8012e000 (stericsson,db8500-gpio): compatible: ['stericsson,db8500-gpio', 'st,nomadik-gpio'] is too long
--
   arch/arm/boot/dts/st/ste-hrefprev60-tvk.dtb: soc (stericsson,db8500): pinctrl: 'ranges' is a required property
   	from schema $id: http://devicetree.org/schemas/simple-bus.yaml
   arch/arm/boot/dts/st/ste-hrefprev60-tvk.dtb: /soc: failed to match any schema with compatible: ['stericsson,db8500', 'simple-bus']
   arch/arm/boot/dts/st/ste-hrefprev60-tvk.dtb: sram@40020000 (mmio-sram): 'power-domains' does not match any of the regexes: '^([a-z0-9]+-)*sram(-section)?@[a-f0-9]+$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/sram/sram.yaml
   arch/arm/boot/dts/st/ste-hrefprev60-tvk.dtb: sram@40060000 (mmio-sram): 'power-domains' does not match any of the regexes: '^([a-z0-9]+-)*sram(-section)?@[a-f0-9]+$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/sram/sram.yaml
   arch/arm/boot/dts/st/ste-hrefprev60-tvk.dtb: scu@a0410000 (arm,cortex-a9-scu): 'power-domains' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/arm/arm,scu.yaml
   arch/arm/boot/dts/st/ste-hrefprev60-tvk.dtb: /soc/backupram@80150000: failed to match any schema with compatible: ['ste,dbx500-backupram']
>> arch/arm/boot/dts/st/ste-hrefprev60-tvk.dtb: clocks@8012f000 (stericsson,u8500-clks): 'power-domains' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/clock/stericsson,u8500-clks.yaml
   arch/arm/boot/dts/st/ste-hrefprev60-tvk.dtb: mtu@a03c6000 (st,nomadik-mtu): 'power-domains' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/timer/st,nomadik-mtu.yaml
   arch/arm/boot/dts/st/ste-hrefprev60-tvk.dtb: timer@a0410600 (arm,cortex-a9-twd-timer): 'power-domains' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/timer/arm,twd-timer.yaml
   arch/arm/boot/dts/st/ste-hrefprev60-tvk.dtb: watchdog@a0410620 (arm,cortex-a9-twd-wdt): 'power-domains' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/watchdog/arm,twd-wdt.yaml
   arch/arm/boot/dts/st/ste-hrefprev60-tvk.dtb: gpio@8012e000 (stericsson,db8500-gpio): compatible:0: 'stericsson,db8500-gpio' is not one of ['st,nomadik-gpio', 'mobileye,eyeq5-gpio']
   	from schema $id: http://devicetree.org/schemas/gpio/st,nomadik-gpio.yaml
   arch/arm/boot/dts/st/ste-hrefprev60-tvk.dtb: gpio@8012e000 (stericsson,db8500-gpio): compatible: ['stericsson,db8500-gpio', 'st,nomadik-gpio'] is too long
--
   arch/arm/boot/dts/st/ste-hrefv60plus-stuib.dtb: soc (stericsson,db8500): pmu: 'ranges' is a required property
   	from schema $id: http://devicetree.org/schemas/simple-bus.yaml
   arch/arm/boot/dts/st/ste-hrefv60plus-stuib.dtb: /soc: failed to match any schema with compatible: ['stericsson,db8500', 'simple-bus']
   arch/arm/boot/dts/st/ste-hrefv60plus-stuib.dtb: sram@40020000 (mmio-sram): 'power-domains' does not match any of the regexes: '^([a-z0-9]+-)*sram(-section)?@[a-f0-9]+$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/sram/sram.yaml
   arch/arm/boot/dts/st/ste-hrefv60plus-stuib.dtb: sram@40060000 (mmio-sram): 'power-domains' does not match any of the regexes: '^([a-z0-9]+-)*sram(-section)?@[a-f0-9]+$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/sram/sram.yaml
   arch/arm/boot/dts/st/ste-hrefv60plus-stuib.dtb: scu@a0410000 (arm,cortex-a9-scu): 'power-domains' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/arm/arm,scu.yaml
   arch/arm/boot/dts/st/ste-hrefv60plus-stuib.dtb: /soc/backupram@80150000: failed to match any schema with compatible: ['ste,dbx500-backupram']
>> arch/arm/boot/dts/st/ste-hrefv60plus-stuib.dtb: clocks@8012f000 (stericsson,u8500-clks): 'power-domains' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/clock/stericsson,u8500-clks.yaml
   arch/arm/boot/dts/st/ste-hrefv60plus-stuib.dtb: mtu@a03c6000 (st,nomadik-mtu): 'power-domains' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/timer/st,nomadik-mtu.yaml
   arch/arm/boot/dts/st/ste-hrefv60plus-stuib.dtb: timer@a0410600 (arm,cortex-a9-twd-timer): 'power-domains' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/timer/arm,twd-timer.yaml
   arch/arm/boot/dts/st/ste-hrefv60plus-stuib.dtb: watchdog@a0410620 (arm,cortex-a9-twd-wdt): 'power-domains' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/watchdog/arm,twd-wdt.yaml
   arch/arm/boot/dts/st/ste-hrefv60plus-stuib.dtb: gpio@8012e000 (stericsson,db8500-gpio): compatible:0: 'stericsson,db8500-gpio' is not one of ['st,nomadik-gpio', 'mobileye,eyeq5-gpio']
   	from schema $id: http://devicetree.org/schemas/gpio/st,nomadik-gpio.yaml
   arch/arm/boot/dts/st/ste-hrefv60plus-stuib.dtb: gpio@8012e000 (stericsson,db8500-gpio): compatible: ['stericsson,db8500-gpio', 'st,nomadik-gpio'] is too long
--
   arch/arm/boot/dts/st/ste-hrefv60plus-tvk.dtb: soc (stericsson,db8500): pmu: 'ranges' is a required property
   	from schema $id: http://devicetree.org/schemas/simple-bus.yaml
   arch/arm/boot/dts/st/ste-hrefv60plus-tvk.dtb: /soc: failed to match any schema with compatible: ['stericsson,db8500', 'simple-bus']
   arch/arm/boot/dts/st/ste-hrefv60plus-tvk.dtb: sram@40020000 (mmio-sram): 'power-domains' does not match any of the regexes: '^([a-z0-9]+-)*sram(-section)?@[a-f0-9]+$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/sram/sram.yaml
   arch/arm/boot/dts/st/ste-hrefv60plus-tvk.dtb: sram@40060000 (mmio-sram): 'power-domains' does not match any of the regexes: '^([a-z0-9]+-)*sram(-section)?@[a-f0-9]+$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/sram/sram.yaml
   arch/arm/boot/dts/st/ste-hrefv60plus-tvk.dtb: scu@a0410000 (arm,cortex-a9-scu): 'power-domains' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/arm/arm,scu.yaml
   arch/arm/boot/dts/st/ste-hrefv60plus-tvk.dtb: /soc/backupram@80150000: failed to match any schema with compatible: ['ste,dbx500-backupram']
>> arch/arm/boot/dts/st/ste-hrefv60plus-tvk.dtb: clocks@8012f000 (stericsson,u8500-clks): 'power-domains' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/clock/stericsson,u8500-clks.yaml
   arch/arm/boot/dts/st/ste-hrefv60plus-tvk.dtb: mtu@a03c6000 (st,nomadik-mtu): 'power-domains' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/timer/st,nomadik-mtu.yaml
   arch/arm/boot/dts/st/ste-hrefv60plus-tvk.dtb: timer@a0410600 (arm,cortex-a9-twd-timer): 'power-domains' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/timer/arm,twd-timer.yaml
   arch/arm/boot/dts/st/ste-hrefv60plus-tvk.dtb: watchdog@a0410620 (arm,cortex-a9-twd-wdt): 'power-domains' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/watchdog/arm,twd-wdt.yaml
   arch/arm/boot/dts/st/ste-hrefv60plus-tvk.dtb: gpio@8012e000 (stericsson,db8500-gpio): compatible:0: 'stericsson,db8500-gpio' is not one of ['st,nomadik-gpio', 'mobileye,eyeq5-gpio']
   	from schema $id: http://devicetree.org/schemas/gpio/st,nomadik-gpio.yaml
   arch/arm/boot/dts/st/ste-hrefv60plus-tvk.dtb: gpio@8012e000 (stericsson,db8500-gpio): compatible: ['stericsson,db8500-gpio', 'st,nomadik-gpio'] is too long
--
   arch/arm/boot/dts/st/ste-href520-tvk.dtb: soc (stericsson,db8500): pmu: 'ranges' is a required property
   	from schema $id: http://devicetree.org/schemas/simple-bus.yaml
   arch/arm/boot/dts/st/ste-href520-tvk.dtb: /soc: failed to match any schema with compatible: ['stericsson,db8500', 'simple-bus']
   arch/arm/boot/dts/st/ste-href520-tvk.dtb: sram@40020000 (mmio-sram): 'power-domains' does not match any of the regexes: '^([a-z0-9]+-)*sram(-section)?@[a-f0-9]+$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/sram/sram.yaml
   arch/arm/boot/dts/st/ste-href520-tvk.dtb: sram@40060000 (mmio-sram): 'power-domains' does not match any of the regexes: '^([a-z0-9]+-)*sram(-section)?@[a-f0-9]+$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/sram/sram.yaml
   arch/arm/boot/dts/st/ste-href520-tvk.dtb: scu@a0410000 (arm,cortex-a9-scu): 'power-domains' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/arm/arm,scu.yaml
   arch/arm/boot/dts/st/ste-href520-tvk.dtb: /soc/backupram@80150000: failed to match any schema with compatible: ['ste,dbx500-backupram']
>> arch/arm/boot/dts/st/ste-href520-tvk.dtb: clocks@8012f000 (stericsson,u8500-clks): 'power-domains' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/clock/stericsson,u8500-clks.yaml
   arch/arm/boot/dts/st/ste-href520-tvk.dtb: mtu@a03c6000 (st,nomadik-mtu): 'power-domains' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/timer/st,nomadik-mtu.yaml
   arch/arm/boot/dts/st/ste-href520-tvk.dtb: timer@a0410600 (arm,cortex-a9-twd-timer): 'power-domains' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/timer/arm,twd-timer.yaml
   arch/arm/boot/dts/st/ste-href520-tvk.dtb: watchdog@a0410620 (arm,cortex-a9-twd-wdt): 'power-domains' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/watchdog/arm,twd-wdt.yaml
   arch/arm/boot/dts/st/ste-href520-tvk.dtb: gpio@8012e000 (stericsson,db8500-gpio): compatible:0: 'stericsson,db8500-gpio' is not one of ['st,nomadik-gpio', 'mobileye,eyeq5-gpio']
   	from schema $id: http://devicetree.org/schemas/gpio/st,nomadik-gpio.yaml
   arch/arm/boot/dts/st/ste-href520-tvk.dtb: gpio@8012e000 (stericsson,db8500-gpio): compatible: ['stericsson,db8500-gpio', 'st,nomadik-gpio'] is too long
--
   arch/arm/boot/dts/st/ste-ux500-samsung-golden.dtb: soc (stericsson,db8500): replicator: 'ranges' is a required property
   	from schema $id: http://devicetree.org/schemas/simple-bus.yaml
   arch/arm/boot/dts/st/ste-ux500-samsung-golden.dtb: /soc: failed to match any schema with compatible: ['stericsson,db8500', 'simple-bus']
   arch/arm/boot/dts/st/ste-ux500-samsung-golden.dtb: sram@40020000 (mmio-sram): 'power-domains' does not match any of the regexes: '^([a-z0-9]+-)*sram(-section)?@[a-f0-9]+$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/sram/sram.yaml
   arch/arm/boot/dts/st/ste-ux500-samsung-golden.dtb: sram@40060000 (mmio-sram): 'power-domains' does not match any of the regexes: '^([a-z0-9]+-)*sram(-section)?@[a-f0-9]+$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/sram/sram.yaml
   arch/arm/boot/dts/st/ste-ux500-samsung-golden.dtb: scu@a0410000 (arm,cortex-a9-scu): 'power-domains' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/arm/arm,scu.yaml
   arch/arm/boot/dts/st/ste-ux500-samsung-golden.dtb: /soc/backupram@80150000: failed to match any schema with compatible: ['ste,dbx500-backupram']
>> arch/arm/boot/dts/st/ste-ux500-samsung-golden.dtb: clocks@8012f000 (stericsson,u8500-clks): 'power-domains' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/clock/stericsson,u8500-clks.yaml
   arch/arm/boot/dts/st/ste-ux500-samsung-golden.dtb: mtu@a03c6000 (st,nomadik-mtu): 'power-domains' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/timer/st,nomadik-mtu.yaml
   arch/arm/boot/dts/st/ste-ux500-samsung-golden.dtb: timer@a0410600 (arm,cortex-a9-twd-timer): 'power-domains' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/timer/arm,twd-timer.yaml
   arch/arm/boot/dts/st/ste-ux500-samsung-golden.dtb: watchdog@a0410620 (arm,cortex-a9-twd-wdt): 'power-domains' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/watchdog/arm,twd-wdt.yaml
   arch/arm/boot/dts/st/ste-ux500-samsung-golden.dtb: gpio@8012e000 (stericsson,db8500-gpio): compatible:0: 'stericsson,db8500-gpio' is not one of ['st,nomadik-gpio', 'mobileye,eyeq5-gpio']
   	from schema $id: http://devicetree.org/schemas/gpio/st,nomadik-gpio.yaml
   arch/arm/boot/dts/st/ste-ux500-samsung-golden.dtb: gpio@8012e000 (stericsson,db8500-gpio): compatible: ['stericsson,db8500-gpio', 'st,nomadik-gpio'] is too long
--
   arch/arm/boot/dts/st/ste-ux500-samsung-janice.dtb: soc (stericsson,db8500): power-controller: 'ranges' is a required property
   	from schema $id: http://devicetree.org/schemas/simple-bus.yaml
   arch/arm/boot/dts/st/ste-ux500-samsung-janice.dtb: /soc: failed to match any schema with compatible: ['stericsson,db8500', 'simple-bus']
   arch/arm/boot/dts/st/ste-ux500-samsung-janice.dtb: sram@40020000 (mmio-sram): 'power-domains' does not match any of the regexes: '^([a-z0-9]+-)*sram(-section)?@[a-f0-9]+$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/sram/sram.yaml
   arch/arm/boot/dts/st/ste-ux500-samsung-janice.dtb: sram@40060000 (mmio-sram): 'power-domains' does not match any of the regexes: '^([a-z0-9]+-)*sram(-section)?@[a-f0-9]+$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/sram/sram.yaml
   arch/arm/boot/dts/st/ste-ux500-samsung-janice.dtb: scu@a0410000 (arm,cortex-a9-scu): 'power-domains' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/arm/arm,scu.yaml
   arch/arm/boot/dts/st/ste-ux500-samsung-janice.dtb: /soc/backupram@80150000: failed to match any schema with compatible: ['ste,dbx500-backupram']
>> arch/arm/boot/dts/st/ste-ux500-samsung-janice.dtb: clocks@8012f000 (stericsson,u8500-clks): 'power-domains' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/clock/stericsson,u8500-clks.yaml
   arch/arm/boot/dts/st/ste-ux500-samsung-janice.dtb: mtu@a03c6000 (st,nomadik-mtu): 'power-domains' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/timer/st,nomadik-mtu.yaml
   arch/arm/boot/dts/st/ste-ux500-samsung-janice.dtb: timer@a0410600 (arm,cortex-a9-twd-timer): 'power-domains' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/timer/arm,twd-timer.yaml
   arch/arm/boot/dts/st/ste-ux500-samsung-janice.dtb: watchdog@a0410620 (arm,cortex-a9-twd-wdt): 'power-domains' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/watchdog/arm,twd-wdt.yaml
   arch/arm/boot/dts/st/ste-ux500-samsung-janice.dtb: gpio@8012e000 (stericsson,db8500-gpio): compatible:0: 'stericsson,db8500-gpio' is not one of ['st,nomadik-gpio', 'mobileye,eyeq5-gpio']
   	from schema $id: http://devicetree.org/schemas/gpio/st,nomadik-gpio.yaml
   arch/arm/boot/dts/st/ste-ux500-samsung-janice.dtb: gpio@8012e000 (stericsson,db8500-gpio): compatible: ['stericsson,db8500-gpio', 'st,nomadik-gpio'] is too long
--
   arch/arm/boot/dts/st/ste-ux500-samsung-gavini.dtb: soc (stericsson,db8500): power-controller: 'ranges' is a required property
   	from schema $id: http://devicetree.org/schemas/simple-bus.yaml
   arch/arm/boot/dts/st/ste-ux500-samsung-gavini.dtb: /soc: failed to match any schema with compatible: ['stericsson,db8500', 'simple-bus']
   arch/arm/boot/dts/st/ste-ux500-samsung-gavini.dtb: sram@40020000 (mmio-sram): 'power-domains' does not match any of the regexes: '^([a-z0-9]+-)*sram(-section)?@[a-f0-9]+$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/sram/sram.yaml
   arch/arm/boot/dts/st/ste-ux500-samsung-gavini.dtb: sram@40060000 (mmio-sram): 'power-domains' does not match any of the regexes: '^([a-z0-9]+-)*sram(-section)?@[a-f0-9]+$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/sram/sram.yaml
   arch/arm/boot/dts/st/ste-ux500-samsung-gavini.dtb: scu@a0410000 (arm,cortex-a9-scu): 'power-domains' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/arm/arm,scu.yaml
   arch/arm/boot/dts/st/ste-ux500-samsung-gavini.dtb: /soc/backupram@80150000: failed to match any schema with compatible: ['ste,dbx500-backupram']
>> arch/arm/boot/dts/st/ste-ux500-samsung-gavini.dtb: clocks@8012f000 (stericsson,u8500-clks): 'power-domains' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/clock/stericsson,u8500-clks.yaml
   arch/arm/boot/dts/st/ste-ux500-samsung-gavini.dtb: mtu@a03c6000 (st,nomadik-mtu): 'power-domains' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/timer/st,nomadik-mtu.yaml
   arch/arm/boot/dts/st/ste-ux500-samsung-gavini.dtb: timer@a0410600 (arm,cortex-a9-twd-timer): 'power-domains' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/timer/arm,twd-timer.yaml
   arch/arm/boot/dts/st/ste-ux500-samsung-gavini.dtb: watchdog@a0410620 (arm,cortex-a9-twd-wdt): 'power-domains' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/watchdog/arm,twd-wdt.yaml
   arch/arm/boot/dts/st/ste-ux500-samsung-gavini.dtb: gpio@8012e000 (stericsson,db8500-gpio): compatible:0: 'stericsson,db8500-gpio' is not one of ['st,nomadik-gpio', 'mobileye,eyeq5-gpio']
   	from schema $id: http://devicetree.org/schemas/gpio/st,nomadik-gpio.yaml
   arch/arm/boot/dts/st/ste-ux500-samsung-gavini.dtb: gpio@8012e000 (stericsson,db8500-gpio): compatible: ['stericsson,db8500-gpio', 'st,nomadik-gpio'] is too long
--
   arch/arm/boot/dts/st/ste-ux500-samsung-codina.dtb: soc (stericsson,db8500): pmu: 'ranges' is a required property
   	from schema $id: http://devicetree.org/schemas/simple-bus.yaml
   arch/arm/boot/dts/st/ste-ux500-samsung-codina.dtb: /soc: failed to match any schema with compatible: ['stericsson,db8500', 'simple-bus']
   arch/arm/boot/dts/st/ste-ux500-samsung-codina.dtb: sram@40020000 (mmio-sram): 'power-domains' does not match any of the regexes: '^([a-z0-9]+-)*sram(-section)?@[a-f0-9]+$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/sram/sram.yaml
   arch/arm/boot/dts/st/ste-ux500-samsung-codina.dtb: sram@40060000 (mmio-sram): 'power-domains' does not match any of the regexes: '^([a-z0-9]+-)*sram(-section)?@[a-f0-9]+$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/sram/sram.yaml
   arch/arm/boot/dts/st/ste-ux500-samsung-codina.dtb: scu@a0410000 (arm,cortex-a9-scu): 'power-domains' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/arm/arm,scu.yaml
   arch/arm/boot/dts/st/ste-ux500-samsung-codina.dtb: /soc/backupram@80150000: failed to match any schema with compatible: ['ste,dbx500-backupram']
>> arch/arm/boot/dts/st/ste-ux500-samsung-codina.dtb: clocks@8012f000 (stericsson,u8500-clks): 'power-domains' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/clock/stericsson,u8500-clks.yaml
   arch/arm/boot/dts/st/ste-ux500-samsung-codina.dtb: mtu@a03c6000 (st,nomadik-mtu): 'power-domains' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/timer/st,nomadik-mtu.yaml
   arch/arm/boot/dts/st/ste-ux500-samsung-codina.dtb: timer@a0410600 (arm,cortex-a9-twd-timer): 'power-domains' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/timer/arm,twd-timer.yaml
   arch/arm/boot/dts/st/ste-ux500-samsung-codina.dtb: watchdog@a0410620 (arm,cortex-a9-twd-wdt): 'power-domains' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/watchdog/arm,twd-wdt.yaml
   arch/arm/boot/dts/st/ste-ux500-samsung-codina.dtb: gpio@8012e000 (stericsson,db8500-gpio): compatible:0: 'stericsson,db8500-gpio' is not one of ['st,nomadik-gpio', 'mobileye,eyeq5-gpio']
   	from schema $id: http://devicetree.org/schemas/gpio/st,nomadik-gpio.yaml
   arch/arm/boot/dts/st/ste-ux500-samsung-codina.dtb: gpio@8012e000 (stericsson,db8500-gpio): compatible: ['stericsson,db8500-gpio', 'st,nomadik-gpio'] is too long
--
   arch/arm/boot/dts/st/ste-ux500-samsung-codina-tmo.dtb: soc (stericsson,db8500): power-controller: 'ranges' is a required property
   	from schema $id: http://devicetree.org/schemas/simple-bus.yaml
   arch/arm/boot/dts/st/ste-ux500-samsung-codina-tmo.dtb: /soc: failed to match any schema with compatible: ['stericsson,db8500', 'simple-bus']
   arch/arm/boot/dts/st/ste-ux500-samsung-codina-tmo.dtb: sram@40020000 (mmio-sram): 'power-domains' does not match any of the regexes: '^([a-z0-9]+-)*sram(-section)?@[a-f0-9]+$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/sram/sram.yaml
   arch/arm/boot/dts/st/ste-ux500-samsung-codina-tmo.dtb: sram@40060000 (mmio-sram): 'power-domains' does not match any of the regexes: '^([a-z0-9]+-)*sram(-section)?@[a-f0-9]+$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/sram/sram.yaml
   arch/arm/boot/dts/st/ste-ux500-samsung-codina-tmo.dtb: scu@a0410000 (arm,cortex-a9-scu): 'power-domains' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/arm/arm,scu.yaml
   arch/arm/boot/dts/st/ste-ux500-samsung-codina-tmo.dtb: /soc/backupram@80150000: failed to match any schema with compatible: ['ste,dbx500-backupram']
>> arch/arm/boot/dts/st/ste-ux500-samsung-codina-tmo.dtb: clocks@8012f000 (stericsson,u8500-clks): 'power-domains' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/clock/stericsson,u8500-clks.yaml
   arch/arm/boot/dts/st/ste-ux500-samsung-codina-tmo.dtb: mtu@a03c6000 (st,nomadik-mtu): 'power-domains' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/timer/st,nomadik-mtu.yaml
   arch/arm/boot/dts/st/ste-ux500-samsung-codina-tmo.dtb: timer@a0410600 (arm,cortex-a9-twd-timer): 'power-domains' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/timer/arm,twd-timer.yaml
   arch/arm/boot/dts/st/ste-ux500-samsung-codina-tmo.dtb: watchdog@a0410620 (arm,cortex-a9-twd-wdt): 'power-domains' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/watchdog/arm,twd-wdt.yaml
   arch/arm/boot/dts/st/ste-ux500-samsung-codina-tmo.dtb: gpio@8012e000 (stericsson,db8500-gpio): compatible:0: 'stericsson,db8500-gpio' is not one of ['st,nomadik-gpio', 'mobileye,eyeq5-gpio']
   	from schema $id: http://devicetree.org/schemas/gpio/st,nomadik-gpio.yaml
   arch/arm/boot/dts/st/ste-ux500-samsung-codina-tmo.dtb: gpio@8012e000 (stericsson,db8500-gpio): compatible: ['stericsson,db8500-gpio', 'st,nomadik-gpio'] is too long
--
   arch/arm/boot/dts/st/ste-ux500-samsung-skomer.dtb: soc (stericsson,db8500): pmu: 'ranges' is a required property
   	from schema $id: http://devicetree.org/schemas/simple-bus.yaml
   arch/arm/boot/dts/st/ste-ux500-samsung-skomer.dtb: /soc: failed to match any schema with compatible: ['stericsson,db8500', 'simple-bus']
   arch/arm/boot/dts/st/ste-ux500-samsung-skomer.dtb: sram@40020000 (mmio-sram): 'power-domains' does not match any of the regexes: '^([a-z0-9]+-)*sram(-section)?@[a-f0-9]+$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/sram/sram.yaml
   arch/arm/boot/dts/st/ste-ux500-samsung-skomer.dtb: sram@40060000 (mmio-sram): 'power-domains' does not match any of the regexes: '^([a-z0-9]+-)*sram(-section)?@[a-f0-9]+$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/sram/sram.yaml
   arch/arm/boot/dts/st/ste-ux500-samsung-skomer.dtb: scu@a0410000 (arm,cortex-a9-scu): 'power-domains' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/arm/arm,scu.yaml
   arch/arm/boot/dts/st/ste-ux500-samsung-skomer.dtb: /soc/backupram@80150000: failed to match any schema with compatible: ['ste,dbx500-backupram']
>> arch/arm/boot/dts/st/ste-ux500-samsung-skomer.dtb: clocks@8012f000 (stericsson,u8500-clks): 'power-domains' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/clock/stericsson,u8500-clks.yaml
   arch/arm/boot/dts/st/ste-ux500-samsung-skomer.dtb: mtu@a03c6000 (st,nomadik-mtu): 'power-domains' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/timer/st,nomadik-mtu.yaml
   arch/arm/boot/dts/st/ste-ux500-samsung-skomer.dtb: timer@a0410600 (arm,cortex-a9-twd-timer): 'power-domains' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/timer/arm,twd-timer.yaml
   arch/arm/boot/dts/st/ste-ux500-samsung-skomer.dtb: watchdog@a0410620 (arm,cortex-a9-twd-wdt): 'power-domains' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/watchdog/arm,twd-wdt.yaml
   arch/arm/boot/dts/st/ste-ux500-samsung-skomer.dtb: gpio@8012e000 (stericsson,db8500-gpio): compatible:0: 'stericsson,db8500-gpio' is not one of ['st,nomadik-gpio', 'mobileye,eyeq5-gpio']
   	from schema $id: http://devicetree.org/schemas/gpio/st,nomadik-gpio.yaml
   arch/arm/boot/dts/st/ste-ux500-samsung-skomer.dtb: gpio@8012e000 (stericsson,db8500-gpio): compatible: ['stericsson,db8500-gpio', 'st,nomadik-gpio'] is too long
--
   arch/arm/boot/dts/st/ste-ux500-samsung-kyle.dtb: soc (stericsson,db8500): pmu: 'ranges' is a required property
   	from schema $id: http://devicetree.org/schemas/simple-bus.yaml
   arch/arm/boot/dts/st/ste-ux500-samsung-kyle.dtb: /soc: failed to match any schema with compatible: ['stericsson,db8500', 'simple-bus']
   arch/arm/boot/dts/st/ste-ux500-samsung-kyle.dtb: sram@40020000 (mmio-sram): 'power-domains' does not match any of the regexes: '^([a-z0-9]+-)*sram(-section)?@[a-f0-9]+$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/sram/sram.yaml
   arch/arm/boot/dts/st/ste-ux500-samsung-kyle.dtb: sram@40060000 (mmio-sram): 'power-domains' does not match any of the regexes: '^([a-z0-9]+-)*sram(-section)?@[a-f0-9]+$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/sram/sram.yaml
   arch/arm/boot/dts/st/ste-ux500-samsung-kyle.dtb: scu@a0410000 (arm,cortex-a9-scu): 'power-domains' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/arm/arm,scu.yaml
   arch/arm/boot/dts/st/ste-ux500-samsung-kyle.dtb: /soc/backupram@80150000: failed to match any schema with compatible: ['ste,dbx500-backupram']
>> arch/arm/boot/dts/st/ste-ux500-samsung-kyle.dtb: clocks@8012f000 (stericsson,u8500-clks): 'power-domains' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/clock/stericsson,u8500-clks.yaml
   arch/arm/boot/dts/st/ste-ux500-samsung-kyle.dtb: mtu@a03c6000 (st,nomadik-mtu): 'power-domains' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/timer/st,nomadik-mtu.yaml
   arch/arm/boot/dts/st/ste-ux500-samsung-kyle.dtb: timer@a0410600 (arm,cortex-a9-twd-timer): 'power-domains' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/timer/arm,twd-timer.yaml
   arch/arm/boot/dts/st/ste-ux500-samsung-kyle.dtb: watchdog@a0410620 (arm,cortex-a9-twd-wdt): 'power-domains' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/watchdog/arm,twd-wdt.yaml
   arch/arm/boot/dts/st/ste-ux500-samsung-kyle.dtb: gpio@8012e000 (stericsson,db8500-gpio): compatible:0: 'stericsson,db8500-gpio' is not one of ['st,nomadik-gpio', 'mobileye,eyeq5-gpio']
   	from schema $id: http://devicetree.org/schemas/gpio/st,nomadik-gpio.yaml
   arch/arm/boot/dts/st/ste-ux500-samsung-kyle.dtb: gpio@8012e000 (stericsson,db8500-gpio): compatible: ['stericsson,db8500-gpio', 'st,nomadik-gpio'] is too long

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

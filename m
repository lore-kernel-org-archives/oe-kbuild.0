Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797328726;
	b=SeQyHHK5SfrxOEV8BzjaK4BxD448REXPjRgwn3ciB2Lymz5F9tzyv0KUaeu9fipTg9Bw
	 nDa69h9ecN9G+NhlB6j9kEjuFaBTykAYfnfLlH7PfNoiTh6OAE2Cx9Sa9paEwoJPLtbhv
	 pyGGrZh3zYz+N0g/I9+0Q0++8fxSDJ10QJG8W3XwOgNAXMlG/Hh3M4v0f6UqdOFaVSKP4
	 FJQ569c3BAn4YIT60/uOMJqM4SFYXy0MvsIsjPWBQG2JHdHeaPQM6gu5hmikvg3P8ck6D
	 44d6Eh9GX40XLEavF3Hnlfw7WKYW+hH94tmJk+Z+yszUYdBwslUeLdXot5NzcJ4MM/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328726;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=oi41yvsR3L5xfkEw3C6Defybh6EpalnULd+9avbX+/A=;
	b=NPa9Kslo/l6awHEJli3rHeMPfTW3O8I+WlD7XWV3Bdt3GO8m9rawEdwYK9F5pbhmc21l
	 98k+SrRPaiMQ72hF6i0mfeY2b25o6WNrlDtTs0XAdABuzqGVzY0iQ3lPIgZf+qaPYiOiO
	 4Y/NWjlck4Iye8Y25oxDgTz4CzIilY3S9c2CTwGx7w4xr6o6gzdDVDRZZ3CiT/ZHwsvXq
	 ETnGjvOyCLK4xVjakFNJ+1uaQcxaxet+SyLEcLsZbJpCcmEMrP9eXZ8kpI6CXMjvIoz0n
	 V+ENh/mAT8Un4VmqNpA4cRnx3mgwXfVlW/1CEkzHmIEqdRVzMDswmfoGxjI0CYL1QiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KLaBrhbJ;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C8F4606A33C
	for <oe-kbuild@lists.linux.dev>; Tue, 15 Dec 2026 09:58:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C8F4606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KLaBrhbJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797328725; x=1828864725;
  h=date:from:to:cc:subject:message-id;
  bh=oi41yvsR3L5xfkEw3C6Defybh6EpalnULd+9avbX+/A=;
  b=KLaBrhbJ9l5aWGySpS8YcJLBy2HgJ7MhUxexR5iZoERGRA8hPTuHvOLD
   s1zSN2rHbeOsUZ2hBiubPNYgaJciWdLI0e0wNJQr0+k+s8jBU4oaZmxtF
   hivlxHBgtSVsN65l32nUQzeFd/yANjw750iY1wcBoqsqB6NcHiSCk+4/Q
   p0icWozBBV9kRfruh/wk9Zj4mWTj7rKQCtVWWkctSo3vgj57L1ysJmVB0
   yLbQnLID5APeK07uhJRKMD2DTwhrtt6ZR+hRXAo03M13YMm3g9MFkcxsl
   xqvZEWyWU+6KUU0crQmU0D7jZCHnA2H43K8Mx+v9CjYAaGB+F52FhCW89
   g==;
X-CSE-ConnectionGUID: vTDB5ghrS8STs/D9xUMVkA==
X-CSE-MsgGUID: DuDwsMYxTx6Sa4AqK27ZVA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6230562"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6230562"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 01:58:44 -0800
X-CSE-ConnectionGUID: 4CQxbgUdQMeekvxuh7nM6w==
X-CSE-MsgGUID: 0qQCTC8nTYmG9F1NFOSHIg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="16871481"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa003.jf.intel.com with ESMTP; 15 Dec 2026 01:58:44 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdPIv-000000003En-1wF1;
	Tue, 15 Dec 2026 09:58:41 +0000
Date: Tue, 15 Dec 2026 10:58:05 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [linusw-nomadik:b4/ux500-dts-after-powerdomains 20/24]
 arch/arm/boot/dts/st/ste-snowball.dtb: clocks@8012f000
 (stericsson,u8500-clks): 'power-domains' does not match any of the regexes:
 '^pinctrl-[0-9]+$'
Message-ID: <20261215105122.H2NjFNB9-lkp@intel.com>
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
:::::: branch date: 11 days ago
:::::: commit date: 11 days ago
config: arm-allnoconfig (https://download.01.org/0day-ci/archive/20261215/20261215105122.H2NjFNB9-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261215/20261215105122.H2NjFNB9-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261215105122.H2NjFNB9-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
   arch/arm/boot/dts/st/ste-snowball.dtb: soc (stericsson,db8500): power-controller: 'ranges' is a required property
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
   arch/arm/boot/dts/st/ste-hrefprev60-stuib.dtb: soc (stericsson,db8500): power-controller: 'ranges' is a required property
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
   arch/arm/boot/dts/st/ste-hrefprev60-tvk.dtb: soc (stericsson,db8500): replicator: 'ranges' is a required property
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
   arch/arm/boot/dts/st/ste-hrefv60plus-stuib.dtb: soc (stericsson,db8500): pinctrl: 'ranges' is a required property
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
   arch/arm/boot/dts/st/ste-hrefv60plus-tvk.dtb: soc (stericsson,db8500): power-controller: 'ranges' is a required property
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
   arch/arm/boot/dts/st/ste-href520-tvk.dtb: soc (stericsson,db8500): power-controller: 'ranges' is a required property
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
   arch/arm/boot/dts/st/ste-ux500-samsung-janice.dtb: soc (stericsson,db8500): pinctrl: 'ranges' is a required property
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
   arch/arm/boot/dts/st/ste-ux500-samsung-gavini.dtb: soc (stericsson,db8500): replicator: 'ranges' is a required property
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
   arch/arm/boot/dts/st/ste-ux500-samsung-codina.dtb: soc (stericsson,db8500): pinctrl: 'ranges' is a required property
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
   arch/arm/boot/dts/st/ste-ux500-samsung-codina-tmo.dtb: soc (stericsson,db8500): replicator: 'ranges' is a required property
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
   arch/arm/boot/dts/st/ste-ux500-samsung-skomer.dtb: soc (stericsson,db8500): replicator: 'ranges' is a required property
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
   arch/arm/boot/dts/st/ste-ux500-samsung-kyle.dtb: soc (stericsson,db8500): pinctrl: 'ranges' is a required property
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

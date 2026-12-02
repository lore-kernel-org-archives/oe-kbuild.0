Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796184284;
	b=BAVj6MHkNYmyI3hA0DsBquWbP0Nm0h3hywaZrZwvLvWIcFoz87iXWZERAGMuUPQr+GTA
	 DSkZI/tYbHBIEwygunFYcVcmOmMKySQ9rxORlUlr0C57Y9CypUnLnO3XC5D5l7ZS5kcVY
	 SUMQpQl/TtvyyUQXDHtBzMf6y+MlR7Tp74qoC8qQf2bVxVJ08dqBUgCtogkS6nZPHrgT/
	 6WpU5m/UKwltIx2/0sj4URr5tn1VqV1J2t9dnOPCueUqdwiQ9eBV3+Q1+AY+U1rviJfJ5
	 TVktOOAqKqf38c7Z3gQ4jHkJeguVed/fNB8bVXLEsg5dwlMtzdUQgObG9f/hcE9Qqzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796184284;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=vpgOP6dlRPMZZWU77YW4JG4WRwiSSVW5LsV+yBBoYL4=;
	b=Do/HuLqD9o867wmbRsmZfFo6u05rNWXRmdPBh/jTXoMKCyISNaYTKxv+4I++3+hHsTJa
	 EMyxMWusl9nLATEXtnzEVHVZybxwc3s3zRKSzKSHW6esENyMupssvybhKzrQoFiNHYKqJ
	 61ZQfliG8P48vxH4L5FEnGEogvzl+Wa+C3jzr1mi9M4+X/rqt9D4TkLEVLVma3+JbImuw
	 m12N4jDH92iWN3DPPmn5suyWpxQnDppBLGWrjSHiOPbEj59NudmGSFaFZg2OhINpe9rsd
	 nmgxMq6ottt5LZ/YhLzNrTEQKc/h2qEYzq5SzoJVnuKBaZwYHtXruwFcDlimavNw2Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=C52uOk0t;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CBEA606A33C
	for <oe-kbuild@lists.linux.dev>; Wed,  2 Dec 2026 04:04:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CBEA606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=C52uOk0t
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796184283; x=1827720283;
  h=date:from:to:cc:subject:message-id;
  bh=vpgOP6dlRPMZZWU77YW4JG4WRwiSSVW5LsV+yBBoYL4=;
  b=C52uOk0taUClRGVj8phqIr8i8KItW0Qbak4GBAnpvf35mKH2ZwX0keVT
   +1AMCHH1NludJAVBBc1I6LypN3UqOcCfpAjRLyWyttKBLA0+FxUUFZO8z
   OAhAa/F45q8fvMceggLL5TcLYLowG6saeyIZfNj2o/K+0TPHnrqHRwUC8
   lDVA8SmMfAvosFaLtyWNLUAdwIcG1hw78lSHAqlxZw3O5O7YUWASleMQN
   Aj49uGdoufj5QFjhCVZ37yVCPQNRV69EUdR0uPRgvfcnrPKSHdqJPEhvO
   4+W1zxqdcqQAUxIAId/VHbTxFVwyWtKm4OeyoB8CHkF/lVRLztYbZpZM6
   w==;
X-CSE-ConnectionGUID: NuFB9vxpRPeuW63DiCjpuQ==
X-CSE-MsgGUID: 2J2chlYHRQy0A5RQeJGunQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5104685"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5104685"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 20:04:43 -0800
X-CSE-ConnectionGUID: no9TdipwQh6wS8ZMTiDepg==
X-CSE-MsgGUID: LyGYsDWRRi+QAhoKRYDQIw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="4870750"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 01 Dec 2026 20:04:41 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYbaB-000000002jO-20Qn;
	Wed, 02 Dec 2026 04:04:39 +0000
Date: Wed, 02 Dec 2026 05:03:51 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [geert-renesas-drivers:master 2/73]
 arch/arm64/boot/dts/renesas/r9a09g057h44-rzv2h-evk.dtb: isp-input@16040000
 (renesas,r9a09g057-ivc): 'interrupt-names' does not match any of the regexes:
 '^pinctrl-[0-9]+$'
Message-ID: <20261202045610.TdVfQcTr-lkp@intel.com>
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
TO: Daniel Scally <dan.scally@ideasonboard.com>
CC: Geert Uytterhoeven <geert+renesas@glider.be>
CC: Linus Walleij <linusw@kernel.org>
CC: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/geert/renesas-drivers.git master
head:   40dda8a5d83c49be6608066bf416001bf38bc0ca
commit: 9985f7af0531648f26a352bbc26e1087e41565cb [2/73] arm64: dts: renesas: r9a09g057: Add IVC and ISP nodes
:::::: branch date: 15 hours ago
:::::: commit date: 19 hours ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261202/20261202045610.TdVfQcTr-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261202/20261202045610.TdVfQcTr-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261202045610.TdVfQcTr-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
>> arch/arm64/boot/dts/renesas/r9a09g057h44-rzv2h-evk.dtb: isp-input@16040000 (renesas,r9a09g057-ivc): 'interrupt-names' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/media/renesas,r9a09g057-ivc.yaml
>> arch/arm64/boot/dts/renesas/r9a09g057h44-rzv2h-evk.dtb: isp-input@16040000 (renesas,r9a09g057-ivc): interrupts: [[0, 861, 1], [0, 860, 1], [0, 864, 4]] is too long
   	from schema $id: http://devicetree.org/schemas/media/renesas,r9a09g057-ivc.yaml
>> arch/arm64/boot/dts/renesas/r9a09g057h44-rzv2h-evk.dtb: isp@16080000 (arm,mali-c55): 'interrupt-names', 'power-domains' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/media/arm,mali-c55.yaml
>> arch/arm64/boot/dts/renesas/r9a09g057h44-rzv2h-evk.dtb: isp@16080000 (arm,mali-c55): interrupts: [[0, 859, 4], [0, 865, 1], [0, 866, 1]] is too long
   	from schema $id: http://devicetree.org/schemas/media/arm,mali-c55.yaml
--
>> arch/arm64/boot/dts/renesas/r9a09g057h48-kakip.dtb: isp-input@16040000 (renesas,r9a09g057-ivc): 'interrupt-names' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/media/renesas,r9a09g057-ivc.yaml
>> arch/arm64/boot/dts/renesas/r9a09g057h48-kakip.dtb: isp-input@16040000 (renesas,r9a09g057-ivc): interrupts: [[0, 861, 1], [0, 860, 1], [0, 864, 4]] is too long
   	from schema $id: http://devicetree.org/schemas/media/renesas,r9a09g057-ivc.yaml
>> arch/arm64/boot/dts/renesas/r9a09g057h48-kakip.dtb: isp@16080000 (arm,mali-c55): 'interrupt-names', 'power-domains' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/media/arm,mali-c55.yaml
>> arch/arm64/boot/dts/renesas/r9a09g057h48-kakip.dtb: isp@16080000 (arm,mali-c55): interrupts: [[0, 859, 4], [0, 865, 1], [0, 866, 1]] is too long
   	from schema $id: http://devicetree.org/schemas/media/arm,mali-c55.yaml
--
>> arch/arm64/boot/dts/renesas/r9a09g057h44-rzv2h-evk-cn15-emmc.dtb: isp-input@16040000 (renesas,r9a09g057-ivc): 'interrupt-names' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/media/renesas,r9a09g057-ivc.yaml
>> arch/arm64/boot/dts/renesas/r9a09g057h44-rzv2h-evk-cn15-emmc.dtb: isp-input@16040000 (renesas,r9a09g057-ivc): interrupts: [[0, 861, 1], [0, 860, 1], [0, 864, 4]] is too long
   	from schema $id: http://devicetree.org/schemas/media/renesas,r9a09g057-ivc.yaml
>> arch/arm64/boot/dts/renesas/r9a09g057h44-rzv2h-evk-cn15-emmc.dtb: isp@16080000 (arm,mali-c55): 'interrupt-names', 'power-domains' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/media/arm,mali-c55.yaml
>> arch/arm64/boot/dts/renesas/r9a09g057h44-rzv2h-evk-cn15-emmc.dtb: isp@16080000 (arm,mali-c55): interrupts: [[0, 859, 4], [0, 865, 1], [0, 866, 1]] is too long
   	from schema $id: http://devicetree.org/schemas/media/arm,mali-c55.yaml
--
>> arch/arm64/boot/dts/renesas/r9a09g057h44-rzv2h-evk-cn15-sd.dtb: isp-input@16040000 (renesas,r9a09g057-ivc): 'interrupt-names' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/media/renesas,r9a09g057-ivc.yaml
>> arch/arm64/boot/dts/renesas/r9a09g057h44-rzv2h-evk-cn15-sd.dtb: isp-input@16040000 (renesas,r9a09g057-ivc): interrupts: [[0, 861, 1], [0, 860, 1], [0, 864, 4]] is too long
   	from schema $id: http://devicetree.org/schemas/media/renesas,r9a09g057-ivc.yaml
>> arch/arm64/boot/dts/renesas/r9a09g057h44-rzv2h-evk-cn15-sd.dtb: isp@16080000 (arm,mali-c55): 'interrupt-names', 'power-domains' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/media/arm,mali-c55.yaml
>> arch/arm64/boot/dts/renesas/r9a09g057h44-rzv2h-evk-cn15-sd.dtb: isp@16080000 (arm,mali-c55): interrupts: [[0, 859, 4], [0, 865, 1], [0, 866, 1]] is too long
   	from schema $id: http://devicetree.org/schemas/media/arm,mali-c55.yaml
--
>> arch/arm64/boot/dts/renesas/r9a09g057h48-kakip-pixpaper.dtb: isp-input@16040000 (renesas,r9a09g057-ivc): 'interrupt-names' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/media/renesas,r9a09g057-ivc.yaml
>> arch/arm64/boot/dts/renesas/r9a09g057h48-kakip-pixpaper.dtb: isp-input@16040000 (renesas,r9a09g057-ivc): interrupts: [[0, 861, 1], [0, 860, 1], [0, 864, 4]] is too long
   	from schema $id: http://devicetree.org/schemas/media/renesas,r9a09g057-ivc.yaml
>> arch/arm64/boot/dts/renesas/r9a09g057h48-kakip-pixpaper.dtb: isp@16080000 (arm,mali-c55): 'interrupt-names', 'power-domains' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/media/arm,mali-c55.yaml
>> arch/arm64/boot/dts/renesas/r9a09g057h48-kakip-pixpaper.dtb: isp@16080000 (arm,mali-c55): interrupts: [[0, 859, 4], [0, 865, 1], [0, 866, 1]] is too long
   	from schema $id: http://devicetree.org/schemas/media/arm,mali-c55.yaml

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

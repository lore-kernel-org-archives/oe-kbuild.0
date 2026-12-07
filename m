Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796617176;
	b=EsjJX+j48JurFPLvSD/i3iWM49iKrfVU0vyMEfK6IE1ZfodLUypTMExWvNJ0GVjWq4U5
	 5DIoAnXo92gJusQCtofGJk7eatLGBrfYYWYbpuqmbo4HM8fh15fDskAZVptLLxpnFmMeu
	 b8fs5FMor68Dfrx5CYb2OP7xif/j5sYtCFftAXKdNyZfYqNA92I8UuOAYnGPBNwPzo/MN
	 Msv4Frjt7azypFwrCckOMc1HVhu0mAkhmXWSPBsrcdD+e0ImOL8HvAfv6OxWH3onbzYz+
	 hFrSIPB4a/TwCBK6ivpxb9y8NNQxMHGGpg6M/hNwii4Mvfie99GDmYj4Pm3qFXBQlOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617176;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=hOSDYi697Cfy6NS4gaURvAsOyZ4uA5gcRDK44VHJDq0=;
	b=fJl05KWhfOyDZLgLN1Pkub2rlPBzZCgZyGXCaVZftNn+ltHju1Y8TmeKc/czrr5ICQTV
	 GrqSMo6BA/34+aFb3+2jmQBX04/9pRcMLJ2V6v0fFhV7wBLazZdpTt7gQqk7o2M2Up2sF
	 wgbaZScbSnZYI4+ruxONjkTuEQxq904J1fbMo1qMrsRLCcVj9HzAYB/RTM03EzGp6mv/r
	 3hiPWxTXD/yFg9VCSm5f8VQ2AbbTKDpORff2CvHGS/nmuz5Ha5R1zGy/BecGRM6JiZ9dz
	 0LVNoWQvMs3+Ym8jyCuYQ6QffOGByBqTCu5MXUztLOtMNLquVffgaJWUGWmVi1sntyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SIrsuCpE;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3431C606A31D
	for <oe-kbuild@lists.linux.dev>; Mon,  7 Dec 2026 04:19:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3431C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SIrsuCpE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796617176; x=1828153176;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=hOSDYi697Cfy6NS4gaURvAsOyZ4uA5gcRDK44VHJDq0=;
  b=SIrsuCpEPRwVEB/ydSUYJckbFSH/ixa81VuPefamKEciSSqBkd7gdGHz
   TWeiIsQULHY+r4r4k7IJIljiEppyIPS3hwBNVRPaaFnd8mI9h0BQAI+vn
   SifFxec26dT+lVz+ODa/eh+XiU28Q2HIHepIrU0fdQ7quNWSCokRpnJ3D
   Ls0hhDdjNT/ZYr9EtR7ipF+meSIhxp6xkJ7o95d2gGXmAgQ8l+6qpXqIa
   X9hpkThDhbcFIuP5YqOgl2xgRe9CnHIo0Awn30N2ZXjE3SpUog4ewLarA
   beD3c8Zzv78lzfq0f6KcxapzujoBEfZTqtRGw58ItI4vgebQEXic2m6yP
   g==;
X-CSE-ConnectionGUID: KIlgbBE5SuC7asUMDdJq/w==
X-CSE-MsgGUID: KWWe+I8nRm25TGohEqW6GQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5405053"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5405053"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 20:19:35 -0800
X-CSE-ConnectionGUID: GbbKewARTs2+9YMiRhdD0Q==
X-CSE-MsgGUID: VtypTxSiQuOf2MSU4frubw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="16361903"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa011.fm.intel.com with ESMTP; 06 Dec 2026 20:19:34 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaQCJ-000000005Ne-3o7e;
	Mon, 07 Dec 2026 04:19:31 +0000
Date: Mon, 7 Dec 2026 05:19:22 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v6 3/5] arm64: dts: allwinner: add Radxa Cubie A7S board
Message-ID: <20261207051243.l3NTF2Gp-lkp@intel.com>
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

:::::: 
:::::: Manual check reason: "dtcheck: binding changes may go via different trees"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261126-a733-cubie-a7s-dt-v6-3@gmail.com>
References: <20261126-a733-cubie-a7s-dt-v6-3@gmail.com>
TO: Enzo Adriano <enzo.adriano.code@gmail.com>
TO: andre.przywara@arm.com
TO: robh@kernel.org
TO: krzk+dt@kernel.org
TO: conor+dt@kernel.org
TO: wens@kernel.org
TO: jernej.skrabec@gmail.com
TO: samuel@sholland.org
CC: Maxime Ripard <mripard@kernel.org>
CC: devicetree@vger.kernel.org
CC: linux-arm-kernel@lists.infradead.org
CC: linux-sunxi@lists.linux.dev
CC: linux-kernel@vger.kernel.org
CC: Junhui Liu <junhui.liu@pigmoral.tech>
CC: Jerome Brunet <jbrunet@baylibre.com>
CC: Pablo Mazzini <pmazzini@gmail.com>
CC: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
CC: Alexander Sverdlin <alex@sverdlin.org>
CC: Jun Yan <jerrysteve1101@gmail.com>
CC: Lukas Schmid <lukas.schmid@netcube.li>
CC: Cristian Filipescu <filipescu.cristian@gmail.com>
CC: Norman Herms <dockseed@proton.me>

Hi Enzo,

kernel test robot noticed the following build warnings:

[auto build test WARNING on abcb290978fbfddb56fc77171918dd8b8ef3e81b]

url:    https://github.com/intel-lab-lkp/linux/commits/Enzo-Adriano/dt-bindings-arm-sunxi-document-Radxa-Cubie-A7A-A7S-and-A7Z/20261126-153533
base:   abcb290978fbfddb56fc77171918dd8b8ef3e81b
patch link:    https://lore.kernel.org/r/20261126-a733-cubie-a7s-dt-v6-3%40gmail.com
patch subject: [PATCH v6 3/5] arm64: dts: allwinner: add Radxa Cubie A7S board
:::::: branch date: 10 days ago
:::::: commit date: 10 days ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261207/20261207051243.l3NTF2Gp-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261207/20261207051243.l3NTF2Gp-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261207051243.l3NTF2Gp-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
>> arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7s.dtb: pinctrl@2000000 (allwinner,sun60i-a733-pinctrl): interrupts: [[0, 69, 4, 0], [0, 71, 4, 0], [0, 73, 4, 0], [0, 75, 4, 0], [0, 77, 4, 0], [0, 79, 4, 0], [0, 81, 4, 0], [0, 83, 4, 0], [0, 85, 4, 0], [0, 87, 4, 0]] is too short
   	from schema $id: http://devicetree.org/schemas/pinctrl/allwinner,sun55i-a523-pinctrl.yaml
>> arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7s.dtb: serial@2500000 (allwinner,sun60i-a733-uart): compatible: 'oneOf' conditional failed, one must be fixed:
   	['allwinner,sun60i-a733-uart', 'snps,dw-apb-uart'] is too short
   	['allwinner,sun60i-a733-uart', 'snps,dw-apb-uart'] is too long
   	'renesas,r9a06g032-uart' was expected
   	'allwinner,sun60i-a733-uart' is not one of ['anlogic,dr1v90-uart', 'brcm,bcm11351-dw-apb-uart', 'brcm,bcm21664-dw-apb-uart', 'google,lga-uart', 'rockchip,px30-uart', 'rockchip,rk1808-uart', 'rockchip,rk3036-uart', 'rockchip,rk3066-uart', 'rockchip,rk3128-uart', 'rockchip,rk3188-uart', 'rockchip,rk3288-uart', 'rockchip,rk3308-uart', 'rockchip,rk3328-uart', 'rockchip,rk3368-uart', 'rockchip,rk3399-uart', 'rockchip,rk3506-uart', 'rockchip,rk3528-uart', 'rockchip,rk3562-uart', 'rockchip,rk3568-uart', 'rockchip,rk3576-uart', 'rockchip,rk3588-uart', 'rockchip,rv1103b-uart', 'rockchip,rv1106-uart', 'rockchip,rv1108-uart', 'rockchip,rv1126-uart', 'sophgo,sg2044-uart', 'starfive,jh7100-hsuart', 'starfive,jh7100-uart', 'starfive,jh7110-uart', 'syna,sl2610-uart', 'ti,tda54-uart', 'ultrarisc,dp1000-uart']
   	'snps,dw-apb-uart' was expected
   	'renesas,rzn1-uart' was expected
   	from schema $id: http://devicetree.org/schemas/serial/snps-dw-apb-uart.yaml
>> arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7s.dtb: /soc@0/serial@2500000: failed to match any schema with compatible: ['allwinner,sun60i-a733-uart', 'snps,dw-apb-uart']
   arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7s.dtb: serial@2501000 (allwinner,sun60i-a733-uart): compatible: 'oneOf' conditional failed, one must be fixed:
   	['allwinner,sun60i-a733-uart', 'snps,dw-apb-uart'] is too short
   	['allwinner,sun60i-a733-uart', 'snps,dw-apb-uart'] is too long
   	'renesas,r9a06g032-uart' was expected
   	'allwinner,sun60i-a733-uart' is not one of ['anlogic,dr1v90-uart', 'brcm,bcm11351-dw-apb-uart', 'brcm,bcm21664-dw-apb-uart', 'google,lga-uart', 'rockchip,px30-uart', 'rockchip,rk1808-uart', 'rockchip,rk3036-uart', 'rockchip,rk3066-uart', 'rockchip,rk3128-uart', 'rockchip,rk3188-uart', 'rockchip,rk3288-uart', 'rockchip,rk3308-uart', 'rockchip,rk3328-uart', 'rockchip,rk3368-uart', 'rockchip,rk3399-uart', 'rockchip,rk3506-uart', 'rockchip,rk3528-uart', 'rockchip,rk3562-uart', 'rockchip,rk3568-uart', 'rockchip,rk3576-uart', 'rockchip,rk3588-uart', 'rockchip,rv1103b-uart', 'rockchip,rv1106-uart', 'rockchip,rv1108-uart', 'rockchip,rv1126-uart', 'sophgo,sg2044-uart', 'starfive,jh7100-hsuart', 'starfive,jh7100-uart', 'starfive,jh7110-uart', 'syna,sl2610-uart', 'ti,tda54-uart', 'ultrarisc,dp1000-uart']
   	'snps,dw-apb-uart' was expected
   	'renesas,rzn1-uart' was expected
   	from schema $id: http://devicetree.org/schemas/serial/snps-dw-apb-uart.yaml
   arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7s.dtb: /soc@0/serial@2501000: failed to match any schema with compatible: ['allwinner,sun60i-a733-uart', 'snps,dw-apb-uart']
   arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7s.dtb: serial@2502000 (allwinner,sun60i-a733-uart): compatible: 'oneOf' conditional failed, one must be fixed:
--
   arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7s.dtb: /soc@0/serial@7080000: failed to match any schema with compatible: ['allwinner,sun60i-a733-uart', 'snps,dw-apb-uart']
   arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7s.dtb: serial@7081000 (allwinner,sun60i-a733-uart): compatible: 'oneOf' conditional failed, one must be fixed:
   	['allwinner,sun60i-a733-uart', 'snps,dw-apb-uart'] is too short
   	['allwinner,sun60i-a733-uart', 'snps,dw-apb-uart'] is too long
   	'renesas,r9a06g032-uart' was expected
   	'allwinner,sun60i-a733-uart' is not one of ['anlogic,dr1v90-uart', 'brcm,bcm11351-dw-apb-uart', 'brcm,bcm21664-dw-apb-uart', 'google,lga-uart', 'rockchip,px30-uart', 'rockchip,rk1808-uart', 'rockchip,rk3036-uart', 'rockchip,rk3066-uart', 'rockchip,rk3128-uart', 'rockchip,rk3188-uart', 'rockchip,rk3288-uart', 'rockchip,rk3308-uart', 'rockchip,rk3328-uart', 'rockchip,rk3368-uart', 'rockchip,rk3399-uart', 'rockchip,rk3506-uart', 'rockchip,rk3528-uart', 'rockchip,rk3562-uart', 'rockchip,rk3568-uart', 'rockchip,rk3576-uart', 'rockchip,rk3588-uart', 'rockchip,rv1103b-uart', 'rockchip,rv1106-uart', 'rockchip,rv1108-uart', 'rockchip,rv1126-uart', 'sophgo,sg2044-uart', 'starfive,jh7100-hsuart', 'starfive,jh7100-uart', 'starfive,jh7110-uart', 'syna,sl2610-uart', 'ti,tda54-uart', 'ultrarisc,dp1000-uart']
   	'snps,dw-apb-uart' was expected
   	'renesas,rzn1-uart' was expected
   	from schema $id: http://devicetree.org/schemas/serial/snps-dw-apb-uart.yaml
   arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7s.dtb: /soc@0/serial@7081000: failed to match any schema with compatible: ['allwinner,sun60i-a733-uart', 'snps,dw-apb-uart']
>> arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7s.dtb: /soc@0/i2c@7083000/pmic@36: failed to match any schema with compatible: ['x-powers,axp318w']

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305926;
	b=IgAlf9nMqctzv9tCbmCkBbVb2ZZZUfkvFjDbQZMNkA2JzIc4HLk4sWIg+W+9OIV/ORum
	 As+pMdalIiwpMWsCircoCL2VZzFLGD+EVepTE+TL1ZyW3Uk0vShnPBVkOZt11gPQHuLYK
	 AwIHFfiGsbuZnum8KME19sHYtAFvd86DxMbEQuGSQFWYV932I4cJp5+xod21EUIaN5TOs
	 8wvBV6mDSRdyJNGT7tBTWFff7CXDUrkEa7bRTJKPIpLK319nR1w8v2EvkRFelRCnGmR1n
	 qq2W4AL5lMKVu02a9gZSY67VGZ50EyHrjN5MKQWw+YzuEx7K6C/kqLOATM8iXsAslEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305926;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=kHUF0I5CshLLenmC7wBu33nrjNl9551bQoyFsNU+ScU=;
	b=HV8JTeMIGGFs7rzRbYI1VAWlUAS5Cr1jGaPA3+m7pajwWn0FC8QQ+QhKBt+Dznj0IvZ8
	 Rx7bLMLLo7vUS65Z9MBKIRSZu/oN2cDXJ7lq2S4PMPP/dNxS5LXI7dJs1ic3R/Jz8N33o
	 U/Lt7m3m9IyHV7mdRo9TiphoiPJiX6a72LVVbdlnvGTxrSl1fY6mu86Rm3YYLoRaDIlHu
	 k7GN/fF7UF5xtjSRLDoZQWix5f5rNu5dfdJDeFNffh5hnEzYRnrgVkVELZmXxd34qcqus
	 ZkU8pWutREh+MdglzuWNaYzMiz2EaSO1Mzu5+tuI8V/04+9EdEEUM6oBoYZzayWvb0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="Qa/SGHkG";
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F78D606A682
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 13:52:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F78D606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Qa/SGHkG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796305926; x=1827841926;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=kHUF0I5CshLLenmC7wBu33nrjNl9551bQoyFsNU+ScU=;
  b=Qa/SGHkGAlTGtA3KXikCXQ4Fby8Pg+LbEw8CAY/xG5Y3opyVgC27dkCv
   iH2ETZ05BVZ0AoW5ScADblpJ5OLy4jRC97CKREf6XcCH1Acrv0UwjV465
   TMCg8rRtOmDz8+eEAdx8uDo8PPVNDb3RMLwmXYnxNT4VpTFUj22a1zfRd
   0nnVNfUzL738Znv/bV3XfseA0J5IdhqmDdjrpRE7EQPtqtKmCnJIWyb6Y
   SeWh+VbwwQ2kgGFQJNWcZNfmgb+5LAaOglr0EdbN4QQQmKqKpf7gb6OR6
   afY3gGcH5Z3WIDp+kHjmCG2Ake+4EhXbauz0AulaFt7NhUz/2k8mNoOr0
   A==;
X-CSE-ConnectionGUID: Q25jajipTxaHYpcpSmWWNg==
X-CSE-MsgGUID: n4CXQQM6REmb2HLJGCFAmA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5172181"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5172181"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 05:52:05 -0800
X-CSE-ConnectionGUID: 7m1L2R8ARsmJuh0a1sKMNA==
X-CSE-MsgGUID: 9nH0CKntTe2BnVdtO6v7dw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="14202112"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa009.jf.intel.com with ESMTP; 03 Dec 2026 05:52:04 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ7EA-000000003lu-0NUD;
	Thu, 03 Dec 2026 13:52:02 +0000
Date: Thu, 3 Dec 2026 14:51:50 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v6 3/5] arm64: dts: allwinner: add Radxa Cubie A7S board
Message-ID: <20261203144824.Jb3O0fgj-lkp@intel.com>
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
:::::: branch date: 7 days ago
:::::: commit date: 7 days ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261203/20261203144824.Jb3O0fgj-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203144824.Jb3O0fgj-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203144824.Jb3O0fgj-lkp@intel.com/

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

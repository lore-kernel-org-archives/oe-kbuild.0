Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797673585;
	b=r/64FID5EgJAE3jC7Lrtz4bamUFihL8Y5TF+f0vOrg+3RXu4cOs+AFs6wM7GKohroqYO
	 MwCObeh99XYwJ9J5/t7iqMaIxmaWMyQ4xR/vvoPNLILea7AtKUJA4DO1eY49A1NviqPa4
	 U4M06C74jVx0Ci78+HE4tmrvlz4cCdGmg+RNd1t0Lr99qZkKerANH32GtHxgLXD4Sfcku
	 nMINjMbCs38KA1LgJEP3txY6iXVRhGfIgC8JwBdOdK9spTRXnpXcrUCVOt3MA8kXChvJK
	 A3Q9Hn468qp8Vt+3jBvd0jWZF6Ujc6YpVBj18xQD1FXHbfQ76bUurXifGv9dQA4AGuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797673585;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=0pyXDUpLwfHDfNDq1JyVwF0nNDvGKtDHE4yyro3zBuM=;
	b=KRlX578/VjeFuYwQWlUR7sUz1HEMTIRNTrkQU1Og7WXs1n9GHhbkAFJHU+HoGb/DYA7h
	 a26RLygUQfBsEdnoj8KsPnvCjAmc3FTm6wivZdKxk7JQz0eQKGgfxJlPpxAi1S3ivRVI+
	 ALYQ3kv5NC1nzdPiEeiMh5b3zsmssGAfV2c00ZuSHqL3343GExEhsxKKMAXM9sYa6ZkMg
	 L7O7+4nCThSJ8UlGHVWjC/kirP0Z/O3Fndkb+fLydtFKdF1jZIOcd7/Qi7oU2CjsPqEF7
	 /qx2tj+chiYXLDigu+wIBrei3MNWi0HwE3UmYYHqm9yn/HZx+wQljTranMvyYzb8wkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DR3s5xUZ;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27671606A32F
	for <oe-kbuild@lists.linux.dev>; Sat, 19 Dec 2026 09:46:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27671606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DR3s5xUZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797673584; x=1829209584;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=0pyXDUpLwfHDfNDq1JyVwF0nNDvGKtDHE4yyro3zBuM=;
  b=DR3s5xUZGl2T/aqltaUNxl3qAtda7Qec9RhVn2rgOLZTc0A99asIsKJ9
   /+3DllJ9gvV8Zh6ZpLopmnNmAoAxh6oNPgt4gxxh571y0H6Rn7VmlMCPu
   1Ab76rDNIGeGPIh1XF0iOM00xO7ocmKnxjTTAXdBIopb108blB3f5GRQO
   oE/YHEG9RoPMXxzo1iEMW7K8vcty644qGljE6mPVyGIz3Bpwm9z2Mj7FF
   J03DfD7ehh1tJz2o3TREFpOfPNrff5dEyXCTMS34QvOKxf96HBnw8AvZM
   jjnMNRNcUJqFC0bjDHAggrvD0Gf7f59wRV0A5OPy7e4KF9YFephxX9kb7
   w==;
X-CSE-ConnectionGUID: RZ5QNsHxTmeYnIMg8sZ3mQ==
X-CSE-MsgGUID: SU1UOWNHReSlo9c2PBgT5Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6718012"
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="6718012"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 19 Dec 2026 01:46:24 -0800
X-CSE-ConnectionGUID: nhFo42w4SRat3u9DAq/o2Q==
X-CSE-MsgGUID: qJzFebywRnyalF+75QVTeg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="19880650"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 19 Dec 2026 01:46:22 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xer1A-000000004uv-0n2o;
	Sat, 19 Dec 2026 09:46:20 +0000
Date: Sat, 19 Dec 2026 10:45:30 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v2 3/3] arm64: dts: rockchip: Add YourLand CodeBook
Message-ID: <20261219103812.SkprrdGL-lkp@intel.com>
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
In-Reply-To: <20261217165244.2284702-4-weihong.guan@gmail.com>
References: <20261217165244.2284702-4-weihong.guan@gmail.com>
TO: Weihong Guan <weihong.guan@gmail.com>
TO: Heiko Stuebner <heiko@sntech.de>
TO: Rob Herring <robh@kernel.org>
TO: Krzysztof Kozlowski <krzk@kernel.org>
TO: Conor Dooley <conor+dt@kernel.org>
CC: Zhang Yinkui <yinkui.zhang@nanocode.cn>
CC: devicetree@vger.kernel.org
CC: linux-arm-kernel@lists.infradead.org
CC: linux-rockchip@lists.infradead.org
CC: linux-kernel@vger.kernel.org
CC: Weihong Guan <weihong.guan@gmail.com>

Hi Weihong,

kernel test robot noticed the following build warnings:

[auto build test WARNING on b26739a0015c6bf48c488be6965c86b4ae0e95b9]

url:    https://github.com/intel-lab-lkp/linux/commits/Weihong-Guan/dt-bindings-vendor-prefixes-Add-Gedu-Information-Technology/20261217-165242
base:   b26739a0015c6bf48c488be6965c86b4ae0e95b9
patch link:    https://lore.kernel.org/r/20261217165244.2284702-4-weihong.guan%40gmail.com
patch subject: [PATCH v2 3/3] arm64: dts: rockchip: Add YourLand CodeBook
:::::: branch date: 2 days ago
:::::: commit date: 2 days ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261219/20261219103812.SkprrdGL-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261219/20261219103812.SkprrdGL-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261219103812.SkprrdGL-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
>> arch/arm64/boot/dts/rockchip/rk3588-nanocode-codebook.dtb: vop@fdd90000 (rockchip,rk3588-vop): 'reset-names', 'resets' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/display/rockchip/rockchip-vop2.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-nanocode-codebook.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names:0: 'pclk_ddr_mon' was expected
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-nanocode-codebook.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names: ['pclk_ddr_mon_ch0', 'pclk_ddr_mon_ch1', 'pclk_ddr_mon_ch2', 'pclk_ddr_mon_ch3'] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-nanocode-codebook.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clocks: [[33, 726], [33, 727], [33, 728], [33, 729]] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
   arch/arm64/boot/dts/rockchip/rk3588-nanocode-codebook.dtb: bluetooth (brcm,bcm43752-bt): compatible: 'oneOf' conditional failed, one must be fixed:
   	['brcm,bcm43752-bt', 'brcm,bcm4329-bt'] is too long
   	'brcm,bcm43752-bt' is not one of ['infineon,cyw43439-bt']
   	'brcm,bcm43752-bt' is not one of ['brcm,bcm20702a1', 'brcm,bcm4329-bt', 'brcm,bcm4330-bt', 'brcm,bcm4334-bt', 'brcm,bcm43430a0-bt', 'brcm,bcm43430a1-bt', 'brcm,bcm43438-bt', 'brcm,bcm4345c5', 'brcm,bcm43540-bt', 'brcm,bcm4335a0', 'brcm,bcm4349-bt', 'brcm,bcm4384-bt', 'cypress,cyw4373a0-bt', 'infineon,cyw55572-bt']
   	from schema $id: http://devicetree.org/schemas/net/bluetooth/brcm,bluetooth.yaml
   arch/arm64/boot/dts/rockchip/rk3588-nanocode-codebook.dtb: /serial@feb40000/bluetooth: failed to match any schema with compatible: ['brcm,bcm43752-bt', 'brcm,bcm4329-bt']

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797975583;
	b=B1d1B0LflFre3kLwrz3JfJZFqgF6vU3VSnGeKEuGVtzeNTRGY69tHx2z8RM+a0Y0HHlI
	 vEjN5k3gi4pbegovOZoB7y2v3vvUOM8LwnsIUR9sftUJZHRE6nFRlopf0MHx1HNwiDwOc
	 u8z/IGh9rbuWOvlUt8k/ikhADz2H52hySVf29rIOYObv3BU/gItH8DZScvpG59SAisgZs
	 0/fGXTj+kRlGscxo5C+JvFpByBYaoXVAhrfJgeawZEVl4HnxBeKFbodP4JaoBZoXLvLZP
	 ykt2TZ7gkFppHt+mD8p1pxda9Ox0+Xk3rOiKbovMp9LwE4d3tUc9JNtGq/XIRlAmZvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797975583;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=Kz4hDthRUdE4DCcIyaOjtkxdVSvGQ/4cQpVrhoNOeeI=;
	b=QqUeVzF/psXu3G5tp4uXHlQrmSd/yCpOceyOSz5A5kuUTbLvhW/I9KEUbnGB4KhzRqME
	 aU15hdMt2UiTBbuzIqe398DCvSBiDiHO5feOOT8uZ6bEM38bGHxtMo7ipyX2q/bJZ5I+6
	 iAMIUsjA2rCfWjhWlqstcweHzKhoBv4OvuLbyt9UvmF9pUVxCc8RptVFbqx5WoR8HebN/
	 zG0B/zoBUlSx5tAtHQy0NQASk5OemHx8HKSZvRxxG6PqUKdQATa2iqlmCkDqLFiNxU+KO
	 zx0jCVmitkE55j35WcyYuqxfOzX8DrHVJA/yml0oC7SO9wDtEH+9ZLx2QfS6L95XsBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="Az8/RAwY";
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4067606A334
	for <oe-kbuild@lists.linux.dev>; Tue, 22 Dec 2026 21:39:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4067606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Az8/RAwY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797975583; x=1829511583;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=Kz4hDthRUdE4DCcIyaOjtkxdVSvGQ/4cQpVrhoNOeeI=;
  b=Az8/RAwY/oEAL6m26COf8+eSD5CRPFhLMKyM61bynIv4G+Cas88r5qMT
   sHmuAAWk1fx4o3aeahmmRBbgMCpZ7tNjQliJo8Ra8/md1PrWMD+Iqwr17
   H9tmQBT0FtgKoIeiZpaBPW3sDz/UOS7Q2stSbzOZm5SNP2ayH0dF9taIh
   TDZWFg1uo1fXL+OEI4BfiJG6Qs7BjURmNqfv5tLme9ZI+2Gd7lXp94kMw
   TzAwNGBTvyNg2XYl2jNHP9IC0Rzt3jJf2U5xcdlk4VyvEaDxG54C3IeR9
   Ohua6HlTUkeNA7ODw8CjAU1a/PPJuZlgceOi9dKJmzs3898rlodWI2Wa/
   g==;
X-CSE-ConnectionGUID: x/Ep7C+iSsqyWcVizSjdZg==
X-CSE-MsgGUID: x5FWYa0EQEKXU2QC3x2+CQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7026524"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="7026524"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 13:39:41 -0800
X-CSE-ConnectionGUID: Hvx3PpAVQ+SLmcaAR0r2Yw==
X-CSE-MsgGUID: hkG1Yzn/Rqi0jWCH1QD2Og==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="20797209"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 22 Dec 2026 13:39:40 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xg7a5-0000000012r-48hp;
	Tue, 22 Dec 2026 21:39:37 +0000
Date: Tue, 22 Dec 2026 22:38:53 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v2 3/3] arm64: dts: rockchip: Add YourLand CodeBook
Message-ID: <20261222222814.IDyeEKCq-lkp@intel.com>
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
:::::: branch date: 5 days ago
:::::: commit date: 5 days ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261222/20261222222814.IDyeEKCq-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261222/20261222222814.IDyeEKCq-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261222222814.IDyeEKCq-lkp@intel.com/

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

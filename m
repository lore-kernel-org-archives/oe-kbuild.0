Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796037248;
	b=GWYIte1rjiEheKJj65vYHyT5qjLsY4Cm9/O4nvmbJwcSQei/e69VZa8CtMgUiLmbOuXh
	 CN3V81O3WRLsqqH7TBp/rbwJet/T/8oZVIedlBJ7JCMOMx1k+QItS9mGYY2iDldggdBxu
	 Mj+OZwD5ff4P7hGTgksTtlt1Gt9CXvLGczScTsDNR3Vv9MDWifFf1gqk0G6yRcuviT0mZ
	 TXPosmbPEdZeaqjnyBoWukrnX1uiqoRmzmhXldQjN1gMbniHy0nDwHb00yKaZMHW88emA
	 bcsICkepPrvZWIT3upOxsAVxYTGO/6/rBbp3kt8cJqG59+Up46VvbEVs426v/dmjMNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796037248;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=qwCRqg1ZsFLaZ4eEmj3hzKw8NF1VmjWOyaaSGO2xHbA=;
	b=2DnDtw6pvQkfO47b9WHBuuuPhTrwzaGgXKvbJp80hhV0KnU4zFTHtTHawEHul6XM+5rF
	 Xf8Ty55lmvV6+0/BmX/TyutHfRy4OmV656z+eus6G2GZyXe6LoaQCk21L6LsxCpnbNCD/
	 s7Yjvbrkkm8k4FPazBwLnEouTzeS1gkXULtxC18X0bdkwUDMr23GnH8YWCYPd9oU2f0//
	 +4qgp5osHSzegqpmQSaFHJZMEBagSJuuDHtK3tAtp61a5UqPBXCFiw5UMQ1S41CMLOPvp
	 4SqwdyrfovTn50/TZbxfShDBburBs04gqEdqYhab+zwEKT2Shsmd0RtegtsvkD1Z0kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=a7FYb8V2;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3AD2606A32A
	for <oe-kbuild@lists.linux.dev>; Mon, 30 Nov 2026 11:14:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3AD2606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=a7FYb8V2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796037247; x=1827573247;
  h=date:from:to:cc:subject:message-id;
  bh=qwCRqg1ZsFLaZ4eEmj3hzKw8NF1VmjWOyaaSGO2xHbA=;
  b=a7FYb8V2ey/V/Gm9vghe5YwXHwiXFCUG6Z6zTUoxzQVvcF5kz5KSXOf1
   RQV8+Bhy9MuHiCXjSBRVvQigaz8A4buzJQuWN3SfUY7o9g2ZwsgLomxm9
   e5ksjAv32q8veg+haRjGGHkpkPYtwaHssZpGLrUkOW4AFihYMYedWS2Y+
   JAru4RKJvRvewXMMPwAYu9HuImImAJ6VIDPjGJKBV8xP9MSsGDhH5LQi7
   RId+LSwqoRgOwHtMdH64heFQ4jrWpi1IuzJXFwgUXPlA8cCAGZUdhTEIL
   pdxEGMVqAuH2BZuYAwApeVEUYiDzstpjXkXFveIvD89iw080KEJmxjlyX
   g==;
X-CSE-ConnectionGUID: B7pzp6KuSY6puOW4zSGzPg==
X-CSE-MsgGUID: P7wwHOf+RruMXVA7EPlq3w==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4851892"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4851892"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 03:14:07 -0800
X-CSE-ConnectionGUID: mnHoFM7XQ2+aUb7mRddUlw==
X-CSE-MsgGUID: D6XNB+C9ToiOjpaLs3K3Mw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="13037495"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa005.fm.intel.com with ESMTP; 30 Nov 2026 03:14:05 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXzKd-000000001Ls-0izb;
	Mon, 30 Nov 2026 11:14:03 +0000
Date: Mon, 30 Nov 2026 12:13:26 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [rockchip:v7.5-armsoc/dts64 98/98]
 arch/arm64/boot/dts/rockchip/rk3566-anbernic-rg-arc-d.dtb: /syscon@fdcb0000:
 failed to match any schema with compatible: ['rockchip,rk3568-edp-phy-grf',
 'syscon', 'simple-mfd']
Message-ID: <20261130121213.GI3uIxMd-lkp@intel.com>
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
CC: linux-rockchip@lists.infradead.org
TO: Damon Ding <damon.ding@rock-chips.com>
CC: Heiko Stuebner <heiko@sntech.de>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/mmind/linux-rockchip.git v7.5-armsoc/dts64
head:   3e016cc87fb9ff7b4174f9338cbd31314428c1a7
commit: 3e016cc87fb9ff7b4174f9338cbd31314428c1a7 [98/98] arm64: dts: rockchip: Add rk356x eDP controller and phy nodes
:::::: branch date: 17 hours ago
:::::: commit date: 17 hours ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261130/20261130121213.GI3uIxMd-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261130/20261130121213.GI3uIxMd-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261130121213.GI3uIxMd-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
>> arch/arm64/boot/dts/rockchip/rk3566-anbernic-rg-arc-d.dtb: /syscon@fdcb0000: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy-grf', 'syscon', 'simple-mfd']
>> arch/arm64/boot/dts/rockchip/rk3566-anbernic-rg-arc-d.dtb: /syscon@fdcb0000/phy@0: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy']
>> arch/arm64/boot/dts/rockchip/rk3566-anbernic-rg-arc-d.dtb: /edp@fe0c0000: failed to match any schema with compatible: ['rockchip,rk3568-edp']
--
>> arch/arm64/boot/dts/rockchip/rk3566-anbernic-rg-arc-s.dtb: /syscon@fdcb0000: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy-grf', 'syscon', 'simple-mfd']
>> arch/arm64/boot/dts/rockchip/rk3566-anbernic-rg-arc-s.dtb: /syscon@fdcb0000/phy@0: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy']
>> arch/arm64/boot/dts/rockchip/rk3566-anbernic-rg-arc-s.dtb: /edp@fe0c0000: failed to match any schema with compatible: ['rockchip,rk3568-edp']
--
>> arch/arm64/boot/dts/rockchip/rk3566-anbernic-rg353p.dtb: /syscon@fdcb0000: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy-grf', 'syscon', 'simple-mfd']
>> arch/arm64/boot/dts/rockchip/rk3566-anbernic-rg353p.dtb: /syscon@fdcb0000/phy@0: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy']
>> arch/arm64/boot/dts/rockchip/rk3566-anbernic-rg353p.dtb: /edp@fe0c0000: failed to match any schema with compatible: ['rockchip,rk3568-edp']
--
>> arch/arm64/boot/dts/rockchip/rk3566-anbernic-rg353ps.dtb: /syscon@fdcb0000: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy-grf', 'syscon', 'simple-mfd']
>> arch/arm64/boot/dts/rockchip/rk3566-anbernic-rg353ps.dtb: /syscon@fdcb0000/phy@0: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy']
>> arch/arm64/boot/dts/rockchip/rk3566-anbernic-rg353ps.dtb: /edp@fe0c0000: failed to match any schema with compatible: ['rockchip,rk3568-edp']
--
>> arch/arm64/boot/dts/rockchip/rk3566-anbernic-rg353v.dtb: /syscon@fdcb0000: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy-grf', 'syscon', 'simple-mfd']
>> arch/arm64/boot/dts/rockchip/rk3566-anbernic-rg353v.dtb: /syscon@fdcb0000/phy@0: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy']
>> arch/arm64/boot/dts/rockchip/rk3566-anbernic-rg353v.dtb: /edp@fe0c0000: failed to match any schema with compatible: ['rockchip,rk3568-edp']
--
>> arch/arm64/boot/dts/rockchip/rk3566-anbernic-rg353vs.dtb: /syscon@fdcb0000: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy-grf', 'syscon', 'simple-mfd']
>> arch/arm64/boot/dts/rockchip/rk3566-anbernic-rg353vs.dtb: /syscon@fdcb0000/phy@0: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy']
>> arch/arm64/boot/dts/rockchip/rk3566-anbernic-rg353vs.dtb: /edp@fe0c0000: failed to match any schema with compatible: ['rockchip,rk3568-edp']
--
>> arch/arm64/boot/dts/rockchip/rk3566-anbernic-rg503.dtb: /syscon@fdcb0000: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy-grf', 'syscon', 'simple-mfd']
>> arch/arm64/boot/dts/rockchip/rk3566-anbernic-rg503.dtb: /syscon@fdcb0000/phy@0: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy']
>> arch/arm64/boot/dts/rockchip/rk3566-anbernic-rg503.dtb: /edp@fe0c0000: failed to match any schema with compatible: ['rockchip,rk3568-edp']
--
>> arch/arm64/boot/dts/rockchip/rk3566-odroid-m1s.dtb: /syscon@fdcb0000: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy-grf', 'syscon', 'simple-mfd']
>> arch/arm64/boot/dts/rockchip/rk3566-odroid-m1s.dtb: /syscon@fdcb0000/phy@0: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy']
>> arch/arm64/boot/dts/rockchip/rk3566-odroid-m1s.dtb: /edp@fe0c0000: failed to match any schema with compatible: ['rockchip,rk3568-edp']
--
>> arch/arm64/boot/dts/rockchip/rk3566-onething-edge-cube.dtb: /syscon@fdcb0000: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy-grf', 'syscon', 'simple-mfd']
>> arch/arm64/boot/dts/rockchip/rk3566-onething-edge-cube.dtb: /syscon@fdcb0000/phy@0: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy']
>> arch/arm64/boot/dts/rockchip/rk3566-onething-edge-cube.dtb: /edp@fe0c0000: failed to match any schema with compatible: ['rockchip,rk3568-edp']
--
>> arch/arm64/boot/dts/rockchip/rk3566-orangepi-3b-v1.1.dtb: /syscon@fdcb0000: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy-grf', 'syscon', 'simple-mfd']
>> arch/arm64/boot/dts/rockchip/rk3566-orangepi-3b-v1.1.dtb: /syscon@fdcb0000/phy@0: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy']
>> arch/arm64/boot/dts/rockchip/rk3566-orangepi-3b-v1.1.dtb: /edp@fe0c0000: failed to match any schema with compatible: ['rockchip,rk3568-edp']
--
>> arch/arm64/boot/dts/rockchip/rk3566-orangepi-3b-v2.1.dtb: /syscon@fdcb0000: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy-grf', 'syscon', 'simple-mfd']
>> arch/arm64/boot/dts/rockchip/rk3566-orangepi-3b-v2.1.dtb: /syscon@fdcb0000/phy@0: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy']
>> arch/arm64/boot/dts/rockchip/rk3566-orangepi-3b-v2.1.dtb: /edp@fe0c0000: failed to match any schema with compatible: ['rockchip,rk3568-edp']
--
>> arch/arm64/boot/dts/rockchip/rk3566-pinenote-v1.1.dtb: /syscon@fdcb0000: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy-grf', 'syscon', 'simple-mfd']
>> arch/arm64/boot/dts/rockchip/rk3566-pinenote-v1.1.dtb: /syscon@fdcb0000/phy@0: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy']
>> arch/arm64/boot/dts/rockchip/rk3566-pinenote-v1.1.dtb: /edp@fe0c0000: failed to match any schema with compatible: ['rockchip,rk3568-edp']
   arch/arm64/boot/dts/rockchip/rk3566-pinenote-v1.1.dtb: usb2phy@fe8a0000 (rockchip,rk3568-usb2phy): otg-port: 'port' does not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/phy/rockchip,inno-usb2phy.yaml
--
>> arch/arm64/boot/dts/rockchip/rk3566-pinetab2-v0.1.dtb: /syscon@fdcb0000: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy-grf', 'syscon', 'simple-mfd']
>> arch/arm64/boot/dts/rockchip/rk3566-pinetab2-v0.1.dtb: /syscon@fdcb0000/phy@0: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy']
>> arch/arm64/boot/dts/rockchip/rk3566-pinetab2-v0.1.dtb: /edp@fe0c0000: failed to match any schema with compatible: ['rockchip,rk3568-edp']
--
>> arch/arm64/boot/dts/rockchip/rk3566-pinetab2-v2.0.dtb: /syscon@fdcb0000: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy-grf', 'syscon', 'simple-mfd']
>> arch/arm64/boot/dts/rockchip/rk3566-pinetab2-v2.0.dtb: /syscon@fdcb0000/phy@0: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy']
>> arch/arm64/boot/dts/rockchip/rk3566-pinetab2-v2.0.dtb: /edp@fe0c0000: failed to match any schema with compatible: ['rockchip,rk3568-edp']
--
>> arch/arm64/boot/dts/rockchip/rk3566-powkiddy-rgb10max3.dtb: /syscon@fdcb0000: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy-grf', 'syscon', 'simple-mfd']
>> arch/arm64/boot/dts/rockchip/rk3566-powkiddy-rgb10max3.dtb: /syscon@fdcb0000/phy@0: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy']
>> arch/arm64/boot/dts/rockchip/rk3566-powkiddy-rgb10max3.dtb: /edp@fe0c0000: failed to match any schema with compatible: ['rockchip,rk3568-edp']
--
>> arch/arm64/boot/dts/rockchip/rk3566-powkiddy-rgb20sx.dtb: /syscon@fdcb0000: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy-grf', 'syscon', 'simple-mfd']
>> arch/arm64/boot/dts/rockchip/rk3566-powkiddy-rgb20sx.dtb: /syscon@fdcb0000/phy@0: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy']
>> arch/arm64/boot/dts/rockchip/rk3566-powkiddy-rgb20sx.dtb: /edp@fe0c0000: failed to match any schema with compatible: ['rockchip,rk3568-edp']
--
>> arch/arm64/boot/dts/rockchip/rk3566-powkiddy-rgb30.dtb: /syscon@fdcb0000: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy-grf', 'syscon', 'simple-mfd']
>> arch/arm64/boot/dts/rockchip/rk3566-powkiddy-rgb30.dtb: /syscon@fdcb0000/phy@0: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy']
>> arch/arm64/boot/dts/rockchip/rk3566-powkiddy-rgb30.dtb: /edp@fe0c0000: failed to match any schema with compatible: ['rockchip,rk3568-edp']
--
>> arch/arm64/boot/dts/rockchip/rk3566-powkiddy-rk2023.dtb: /syscon@fdcb0000: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy-grf', 'syscon', 'simple-mfd']
>> arch/arm64/boot/dts/rockchip/rk3566-powkiddy-rk2023.dtb: /syscon@fdcb0000/phy@0: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy']
>> arch/arm64/boot/dts/rockchip/rk3566-powkiddy-rk2023.dtb: /edp@fe0c0000: failed to match any schema with compatible: ['rockchip,rk3568-edp']
--
>> arch/arm64/boot/dts/rockchip/rk3566-powkiddy-x55.dtb: /syscon@fdcb0000: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy-grf', 'syscon', 'simple-mfd']
>> arch/arm64/boot/dts/rockchip/rk3566-powkiddy-x55.dtb: /syscon@fdcb0000/phy@0: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy']
>> arch/arm64/boot/dts/rockchip/rk3566-powkiddy-x55.dtb: /edp@fe0c0000: failed to match any schema with compatible: ['rockchip,rk3568-edp']
--
>> arch/arm64/boot/dts/rockchip/rk3566-qnap-ts133.dtb: /syscon@fdcb0000: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy-grf', 'syscon', 'simple-mfd']
>> arch/arm64/boot/dts/rockchip/rk3566-qnap-ts133.dtb: /syscon@fdcb0000/phy@0: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy']
>> arch/arm64/boot/dts/rockchip/rk3566-qnap-ts133.dtb: /edp@fe0c0000: failed to match any schema with compatible: ['rockchip,rk3568-edp']
--
>> arch/arm64/boot/dts/rockchip/rk3566-quartz64-a.dtb: /syscon@fdcb0000: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy-grf', 'syscon', 'simple-mfd']
>> arch/arm64/boot/dts/rockchip/rk3566-quartz64-a.dtb: /syscon@fdcb0000/phy@0: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy']
>> arch/arm64/boot/dts/rockchip/rk3566-quartz64-a.dtb: /edp@fe0c0000: failed to match any schema with compatible: ['rockchip,rk3568-edp']
--
>> arch/arm64/boot/dts/rockchip/rk3566-quartz64-b.dtb: /syscon@fdcb0000: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy-grf', 'syscon', 'simple-mfd']
>> arch/arm64/boot/dts/rockchip/rk3566-quartz64-b.dtb: /syscon@fdcb0000/phy@0: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy']
>> arch/arm64/boot/dts/rockchip/rk3566-quartz64-b.dtb: /edp@fe0c0000: failed to match any schema with compatible: ['rockchip,rk3568-edp']
--
>> arch/arm64/boot/dts/rockchip/rk3566-radxa-cm3-io.dtb: /syscon@fdcb0000: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy-grf', 'syscon', 'simple-mfd']
>> arch/arm64/boot/dts/rockchip/rk3566-radxa-cm3-io.dtb: /syscon@fdcb0000/phy@0: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy']
>> arch/arm64/boot/dts/rockchip/rk3566-radxa-cm3-io.dtb: /edp@fe0c0000: failed to match any schema with compatible: ['rockchip,rk3568-edp']
--
>> arch/arm64/boot/dts/rockchip/rk3566-radxa-zero-3e.dtb: /syscon@fdcb0000: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy-grf', 'syscon', 'simple-mfd']
>> arch/arm64/boot/dts/rockchip/rk3566-radxa-zero-3e.dtb: /syscon@fdcb0000/phy@0: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy']
>> arch/arm64/boot/dts/rockchip/rk3566-radxa-zero-3e.dtb: /edp@fe0c0000: failed to match any schema with compatible: ['rockchip,rk3568-edp']
--
>> arch/arm64/boot/dts/rockchip/rk3566-radxa-zero-3w.dtb: /syscon@fdcb0000: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy-grf', 'syscon', 'simple-mfd']
>> arch/arm64/boot/dts/rockchip/rk3566-radxa-zero-3w.dtb: /syscon@fdcb0000/phy@0: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy']
>> arch/arm64/boot/dts/rockchip/rk3566-radxa-zero-3w.dtb: /edp@fe0c0000: failed to match any schema with compatible: ['rockchip,rk3568-edp']
--
>> arch/arm64/boot/dts/rockchip/rk3566-roc-pc.dtb: /syscon@fdcb0000: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy-grf', 'syscon', 'simple-mfd']
>> arch/arm64/boot/dts/rockchip/rk3566-roc-pc.dtb: /syscon@fdcb0000/phy@0: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy']
>> arch/arm64/boot/dts/rockchip/rk3566-roc-pc.dtb: /edp@fe0c0000: failed to match any schema with compatible: ['rockchip,rk3568-edp']
--
>> arch/arm64/boot/dts/rockchip/rk3566-rock-3c.dtb: /syscon@fdcb0000: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy-grf', 'syscon', 'simple-mfd']
>> arch/arm64/boot/dts/rockchip/rk3566-rock-3c.dtb: /syscon@fdcb0000/phy@0: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy']
>> arch/arm64/boot/dts/rockchip/rk3566-rock-3c.dtb: /edp@fe0c0000: failed to match any schema with compatible: ['rockchip,rk3568-edp']
--
>> arch/arm64/boot/dts/rockchip/rk3566-soquartz-blade.dtb: /syscon@fdcb0000: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy-grf', 'syscon', 'simple-mfd']
>> arch/arm64/boot/dts/rockchip/rk3566-soquartz-blade.dtb: /syscon@fdcb0000/phy@0: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy']
>> arch/arm64/boot/dts/rockchip/rk3566-soquartz-blade.dtb: /edp@fe0c0000: failed to match any schema with compatible: ['rockchip,rk3568-edp']
--
>> arch/arm64/boot/dts/rockchip/rk3566-soquartz-cm4.dtb: /syscon@fdcb0000: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy-grf', 'syscon', 'simple-mfd']
>> arch/arm64/boot/dts/rockchip/rk3566-soquartz-cm4.dtb: /syscon@fdcb0000/phy@0: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy']
>> arch/arm64/boot/dts/rockchip/rk3566-soquartz-cm4.dtb: /edp@fe0c0000: failed to match any schema with compatible: ['rockchip,rk3568-edp']
--
>> arch/arm64/boot/dts/rockchip/rk3566-soquartz-model-a.dtb: /syscon@fdcb0000: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy-grf', 'syscon', 'simple-mfd']
>> arch/arm64/boot/dts/rockchip/rk3566-soquartz-model-a.dtb: /syscon@fdcb0000/phy@0: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy']
>> arch/arm64/boot/dts/rockchip/rk3566-soquartz-model-a.dtb: /edp@fe0c0000: failed to match any schema with compatible: ['rockchip,rk3568-edp']
--
>> arch/arm64/boot/dts/rockchip/rk3566-box-demo.dtb: /syscon@fdcb0000: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy-grf', 'syscon', 'simple-mfd']
>> arch/arm64/boot/dts/rockchip/rk3566-box-demo.dtb: /syscon@fdcb0000/phy@0: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy']
>> arch/arm64/boot/dts/rockchip/rk3566-box-demo.dtb: /edp@fe0c0000: failed to match any schema with compatible: ['rockchip,rk3568-edp']
--
>> arch/arm64/boot/dts/rockchip/rk3566-lckfb-tspi.dtb: /syscon@fdcb0000: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy-grf', 'syscon', 'simple-mfd']
>> arch/arm64/boot/dts/rockchip/rk3566-lckfb-tspi.dtb: /syscon@fdcb0000/phy@0: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy']
>> arch/arm64/boot/dts/rockchip/rk3566-lckfb-tspi.dtb: /edp@fe0c0000: failed to match any schema with compatible: ['rockchip,rk3568-edp']
--
>> arch/arm64/boot/dts/rockchip/rk3566-lubancat-1.dtb: /syscon@fdcb0000: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy-grf', 'syscon', 'simple-mfd']
>> arch/arm64/boot/dts/rockchip/rk3566-lubancat-1.dtb: /syscon@fdcb0000/phy@0: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy']
>> arch/arm64/boot/dts/rockchip/rk3566-lubancat-1.dtb: /edp@fe0c0000: failed to match any schema with compatible: ['rockchip,rk3568-edp']
--
>> arch/arm64/boot/dts/rockchip/rk3566-nanopi-r3s.dtb: /syscon@fdcb0000: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy-grf', 'syscon', 'simple-mfd']
>> arch/arm64/boot/dts/rockchip/rk3566-nanopi-r3s.dtb: /syscon@fdcb0000/phy@0: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy']
>> arch/arm64/boot/dts/rockchip/rk3566-nanopi-r3s.dtb: /edp@fe0c0000: failed to match any schema with compatible: ['rockchip,rk3568-edp']
--
>> arch/arm64/boot/dts/rockchip/rk3566-bigtreetech-cb2-manta.dtb: /syscon@fdcb0000: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy-grf', 'syscon', 'simple-mfd']
>> arch/arm64/boot/dts/rockchip/rk3566-bigtreetech-cb2-manta.dtb: /syscon@fdcb0000/phy@0: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy']
>> arch/arm64/boot/dts/rockchip/rk3566-bigtreetech-cb2-manta.dtb: /edp@fe0c0000: failed to match any schema with compatible: ['rockchip,rk3568-edp']
--
>> arch/arm64/boot/dts/rockchip/rk3566-bigtreetech-pi2.dtb: /syscon@fdcb0000: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy-grf', 'syscon', 'simple-mfd']
>> arch/arm64/boot/dts/rockchip/rk3566-bigtreetech-pi2.dtb: /syscon@fdcb0000/phy@0: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy']
>> arch/arm64/boot/dts/rockchip/rk3566-bigtreetech-pi2.dtb: /edp@fe0c0000: failed to match any schema with compatible: ['rockchip,rk3568-edp']
--
>> arch/arm64/boot/dts/rockchip/rk3566-tinker-board-3.dtb: /syscon@fdcb0000: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy-grf', 'syscon', 'simple-mfd']
>> arch/arm64/boot/dts/rockchip/rk3566-tinker-board-3.dtb: /syscon@fdcb0000/phy@0: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy']
>> arch/arm64/boot/dts/rockchip/rk3566-tinker-board-3.dtb: /edp@fe0c0000: failed to match any schema with compatible: ['rockchip,rk3568-edp']
--
>> arch/arm64/boot/dts/rockchip/rk3566-tinker-board-3s.dtb: /syscon@fdcb0000: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy-grf', 'syscon', 'simple-mfd']
>> arch/arm64/boot/dts/rockchip/rk3566-tinker-board-3s.dtb: /syscon@fdcb0000/phy@0: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy']
>> arch/arm64/boot/dts/rockchip/rk3566-tinker-board-3s.dtb: /edp@fe0c0000: failed to match any schema with compatible: ['rockchip,rk3568-edp']
--
>> arch/arm64/boot/dts/rockchip/rk3568-9tripod-x3568-v4.dtb: /syscon@fdcb0000: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy-grf', 'syscon', 'simple-mfd']
>> arch/arm64/boot/dts/rockchip/rk3568-9tripod-x3568-v4.dtb: /syscon@fdcb0000/phy@0: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy']
>> arch/arm64/boot/dts/rockchip/rk3568-9tripod-x3568-v4.dtb: /edp@fe0c0000: failed to match any schema with compatible: ['rockchip,rk3568-edp']
--
>> arch/arm64/boot/dts/rockchip/rk3568-anbernic-rg-ds.dtb: /syscon@fdcb0000: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy-grf', 'syscon', 'simple-mfd']
>> arch/arm64/boot/dts/rockchip/rk3568-anbernic-rg-ds.dtb: /syscon@fdcb0000/phy@0: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy']
>> arch/arm64/boot/dts/rockchip/rk3568-anbernic-rg-ds.dtb: /edp@fe0c0000: failed to match any schema with compatible: ['rockchip,rk3568-edp']
--
>> arch/arm64/boot/dts/rockchip/rk3568-bpi-r2-pro.dtb: /syscon@fdcb0000: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy-grf', 'syscon', 'simple-mfd']
>> arch/arm64/boot/dts/rockchip/rk3568-bpi-r2-pro.dtb: /syscon@fdcb0000/phy@0: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy']
>> arch/arm64/boot/dts/rockchip/rk3568-bpi-r2-pro.dtb: /edp@fe0c0000: failed to match any schema with compatible: ['rockchip,rk3568-edp']
--
>> arch/arm64/boot/dts/rockchip/rk3568-easepi-r1.dtb: /syscon@fdcb0000: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy-grf', 'syscon', 'simple-mfd']
>> arch/arm64/boot/dts/rockchip/rk3568-easepi-r1.dtb: /syscon@fdcb0000/phy@0: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy']
>> arch/arm64/boot/dts/rockchip/rk3568-easepi-r1.dtb: /edp@fe0c0000: failed to match any schema with compatible: ['rockchip,rk3568-edp']
--
>> arch/arm64/boot/dts/rockchip/rk3568-evb1-v10.dtb: /syscon@fdcb0000: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy-grf', 'syscon', 'simple-mfd']
>> arch/arm64/boot/dts/rockchip/rk3568-evb1-v10.dtb: /syscon@fdcb0000/phy@0: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy']
>> arch/arm64/boot/dts/rockchip/rk3568-evb1-v10.dtb: /edp@fe0c0000: failed to match any schema with compatible: ['rockchip,rk3568-edp']
--
>> arch/arm64/boot/dts/rockchip/rk3568-fastrhino-r66s.dtb: /syscon@fdcb0000: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy-grf', 'syscon', 'simple-mfd']
>> arch/arm64/boot/dts/rockchip/rk3568-fastrhino-r66s.dtb: /syscon@fdcb0000/phy@0: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy']
>> arch/arm64/boot/dts/rockchip/rk3568-fastrhino-r66s.dtb: /edp@fe0c0000: failed to match any schema with compatible: ['rockchip,rk3568-edp']
--
>> arch/arm64/boot/dts/rockchip/rk3568-fastrhino-r68s.dtb: /syscon@fdcb0000: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy-grf', 'syscon', 'simple-mfd']
>> arch/arm64/boot/dts/rockchip/rk3568-fastrhino-r68s.dtb: /syscon@fdcb0000/phy@0: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy']
>> arch/arm64/boot/dts/rockchip/rk3568-fastrhino-r68s.dtb: /edp@fe0c0000: failed to match any schema with compatible: ['rockchip,rk3568-edp']
--
>> arch/arm64/boot/dts/rockchip/rk3568-graperain-g3568-v2.dtb: /syscon@fdcb0000: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy-grf', 'syscon', 'simple-mfd']
>> arch/arm64/boot/dts/rockchip/rk3568-graperain-g3568-v2.dtb: /syscon@fdcb0000/phy@0: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy']
>> arch/arm64/boot/dts/rockchip/rk3568-graperain-g3568-v2.dtb: /edp@fe0c0000: failed to match any schema with compatible: ['rockchip,rk3568-edp']
--
>> arch/arm64/boot/dts/rockchip/rk3568-hinlink-h66k.dtb: /syscon@fdcb0000: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy-grf', 'syscon', 'simple-mfd']
>> arch/arm64/boot/dts/rockchip/rk3568-hinlink-h66k.dtb: /syscon@fdcb0000/phy@0: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy']
>> arch/arm64/boot/dts/rockchip/rk3568-hinlink-h66k.dtb: /edp@fe0c0000: failed to match any schema with compatible: ['rockchip,rk3568-edp']
--
>> arch/arm64/boot/dts/rockchip/rk3568-hinlink-h68k.dtb: /syscon@fdcb0000: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy-grf', 'syscon', 'simple-mfd']
>> arch/arm64/boot/dts/rockchip/rk3568-hinlink-h68k.dtb: /syscon@fdcb0000/phy@0: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy']
>> arch/arm64/boot/dts/rockchip/rk3568-hinlink-h68k.dtb: /edp@fe0c0000: failed to match any schema with compatible: ['rockchip,rk3568-edp']
--
>> arch/arm64/boot/dts/rockchip/rk3568-lincstation-e1.dtb: /syscon@fdcb0000: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy-grf', 'syscon', 'simple-mfd']
>> arch/arm64/boot/dts/rockchip/rk3568-lincstation-e1.dtb: /syscon@fdcb0000/phy@0: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy']
>> arch/arm64/boot/dts/rockchip/rk3568-lincstation-e1.dtb: /edp@fe0c0000: failed to match any schema with compatible: ['rockchip,rk3568-edp']
--
>> arch/arm64/boot/dts/rockchip/rk3568-lubancat-2.dtb: /syscon@fdcb0000: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy-grf', 'syscon', 'simple-mfd']
>> arch/arm64/boot/dts/rockchip/rk3568-lubancat-2.dtb: /syscon@fdcb0000/phy@0: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy']
>> arch/arm64/boot/dts/rockchip/rk3568-lubancat-2.dtb: /edp@fe0c0000: failed to match any schema with compatible: ['rockchip,rk3568-edp']
--
>> arch/arm64/boot/dts/rockchip/rk3568-mecsbc.dtb: /syscon@fdcb0000: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy-grf', 'syscon', 'simple-mfd']
>> arch/arm64/boot/dts/rockchip/rk3568-mecsbc.dtb: /syscon@fdcb0000/phy@0: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy']
>> arch/arm64/boot/dts/rockchip/rk3568-mecsbc.dtb: /edp@fe0c0000: failed to match any schema with compatible: ['rockchip,rk3568-edp']
--
>> arch/arm64/boot/dts/rockchip/rk3568-nanopi-r5c.dtb: /syscon@fdcb0000: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy-grf', 'syscon', 'simple-mfd']
>> arch/arm64/boot/dts/rockchip/rk3568-nanopi-r5c.dtb: /syscon@fdcb0000/phy@0: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy']
>> arch/arm64/boot/dts/rockchip/rk3568-nanopi-r5c.dtb: /edp@fe0c0000: failed to match any schema with compatible: ['rockchip,rk3568-edp']
--
>> arch/arm64/boot/dts/rockchip/rk3568-nanopi-r5s.dtb: /syscon@fdcb0000: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy-grf', 'syscon', 'simple-mfd']
>> arch/arm64/boot/dts/rockchip/rk3568-nanopi-r5s.dtb: /syscon@fdcb0000/phy@0: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy']
>> arch/arm64/boot/dts/rockchip/rk3568-nanopi-r5s.dtb: /edp@fe0c0000: failed to match any schema with compatible: ['rockchip,rk3568-edp']
--
>> arch/arm64/boot/dts/rockchip/rk3568-odroid-m1.dtb: /syscon@fdcb0000: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy-grf', 'syscon', 'simple-mfd']
>> arch/arm64/boot/dts/rockchip/rk3568-odroid-m1.dtb: /syscon@fdcb0000/phy@0: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy']
>> arch/arm64/boot/dts/rockchip/rk3568-odroid-m1.dtb: /edp@fe0c0000: failed to match any schema with compatible: ['rockchip,rk3568-edp']
--
>> arch/arm64/boot/dts/rockchip/rk3568-ok3568-c.dtb: /syscon@fdcb0000: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy-grf', 'syscon', 'simple-mfd']
>> arch/arm64/boot/dts/rockchip/rk3568-ok3568-c.dtb: /syscon@fdcb0000/phy@0: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy']
>> arch/arm64/boot/dts/rockchip/rk3568-ok3568-c.dtb: /edp@fe0c0000: failed to match any schema with compatible: ['rockchip,rk3568-edp']
--
>> arch/arm64/boot/dts/rockchip/rk3568-photonicat.dtb: /syscon@fdcb0000: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy-grf', 'syscon', 'simple-mfd']
>> arch/arm64/boot/dts/rockchip/rk3568-photonicat.dtb: /syscon@fdcb0000/phy@0: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy']
>> arch/arm64/boot/dts/rockchip/rk3568-photonicat.dtb: /edp@fe0c0000: failed to match any schema with compatible: ['rockchip,rk3568-edp']
--
>> arch/arm64/boot/dts/rockchip/rk3568-qnap-ts233.dtb: /syscon@fdcb0000: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy-grf', 'syscon', 'simple-mfd']
>> arch/arm64/boot/dts/rockchip/rk3568-qnap-ts233.dtb: /syscon@fdcb0000/phy@0: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy']
>> arch/arm64/boot/dts/rockchip/rk3568-qnap-ts233.dtb: /edp@fe0c0000: failed to match any schema with compatible: ['rockchip,rk3568-edp']
--
>> arch/arm64/boot/dts/rockchip/rk3568-qnap-ts433.dtb: /syscon@fdcb0000: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy-grf', 'syscon', 'simple-mfd']
>> arch/arm64/boot/dts/rockchip/rk3568-qnap-ts433.dtb: /syscon@fdcb0000/phy@0: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy']
>> arch/arm64/boot/dts/rockchip/rk3568-qnap-ts433.dtb: /edp@fe0c0000: failed to match any schema with compatible: ['rockchip,rk3568-edp']
--
>> arch/arm64/boot/dts/rockchip/rk3568-radxa-cm3j-rpi-cm4.dtb: /syscon@fdcb0000: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy-grf', 'syscon', 'simple-mfd']
>> arch/arm64/boot/dts/rockchip/rk3568-radxa-cm3j-rpi-cm4.dtb: /syscon@fdcb0000/phy@0: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy']
>> arch/arm64/boot/dts/rockchip/rk3568-radxa-cm3j-rpi-cm4.dtb: /edp@fe0c0000: failed to match any schema with compatible: ['rockchip,rk3568-edp']
--
>> arch/arm64/boot/dts/rockchip/rk3568-radxa-e25.dtb: /syscon@fdcb0000: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy-grf', 'syscon', 'simple-mfd']
>> arch/arm64/boot/dts/rockchip/rk3568-radxa-e25.dtb: /syscon@fdcb0000/phy@0: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy']
>> arch/arm64/boot/dts/rockchip/rk3568-radxa-e25.dtb: /edp@fe0c0000: failed to match any schema with compatible: ['rockchip,rk3568-edp']
--
>> arch/arm64/boot/dts/rockchip/rk3568-roc-pc.dtb: /syscon@fdcb0000: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy-grf', 'syscon', 'simple-mfd']
>> arch/arm64/boot/dts/rockchip/rk3568-roc-pc.dtb: /syscon@fdcb0000/phy@0: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy']
>> arch/arm64/boot/dts/rockchip/rk3568-roc-pc.dtb: /edp@fe0c0000: failed to match any schema with compatible: ['rockchip,rk3568-edp']
--
>> arch/arm64/boot/dts/rockchip/rk3568-rock-3a.dtb: /syscon@fdcb0000: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy-grf', 'syscon', 'simple-mfd']
>> arch/arm64/boot/dts/rockchip/rk3568-rock-3a.dtb: /syscon@fdcb0000/phy@0: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy']
>> arch/arm64/boot/dts/rockchip/rk3568-rock-3a.dtb: /edp@fe0c0000: failed to match any schema with compatible: ['rockchip,rk3568-edp']
--
>> arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dtb: /syscon@fdcb0000: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy-grf', 'syscon', 'simple-mfd']
>> arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dtb: /syscon@fdcb0000/phy@0: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy']
>> arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dtb: /edp@fe0c0000: failed to match any schema with compatible: ['rockchip,rk3568-edp']
--
>> arch/arm64/boot/dts/rockchip/rk3568-wolfvision-pf5.dtb: /syscon@fdcb0000: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy-grf', 'syscon', 'simple-mfd']
>> arch/arm64/boot/dts/rockchip/rk3568-wolfvision-pf5.dtb: /syscon@fdcb0000/phy@0: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy']
>> arch/arm64/boot/dts/rockchip/rk3568-wolfvision-pf5.dtb: /edp@fe0c0000: failed to match any schema with compatible: ['rockchip,rk3568-edp']
--
>> arch/arm64/boot/dts/rockchip/rk3568-ok3568-c-fit-pcie-sata.dtb: /syscon@fdcb0000: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy-grf', 'syscon', 'simple-mfd']
>> arch/arm64/boot/dts/rockchip/rk3568-ok3568-c-fit-pcie-sata.dtb: /syscon@fdcb0000/phy@0: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy']
>> arch/arm64/boot/dts/rockchip/rk3568-ok3568-c-fit-pcie-sata.dtb: /edp@fe0c0000: failed to match any schema with compatible: ['rockchip,rk3568-edp']
--
>> arch/arm64/boot/dts/rockchip/rk3566-qnap-ts133-pcb-13.dtb: /syscon@fdcb0000: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy-grf', 'syscon', 'simple-mfd']
>> arch/arm64/boot/dts/rockchip/rk3566-qnap-ts133-pcb-13.dtb: /syscon@fdcb0000/phy@0: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy']
>> arch/arm64/boot/dts/rockchip/rk3566-qnap-ts133-pcb-13.dtb: /edp@fe0c0000: failed to match any schema with compatible: ['rockchip,rk3568-edp']
--
>> arch/arm64/boot/dts/rockchip/rk3568-qnap-ts233-pcb-12-11.dtb: /syscon@fdcb0000: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy-grf', 'syscon', 'simple-mfd']
>> arch/arm64/boot/dts/rockchip/rk3568-qnap-ts233-pcb-12-11.dtb: /syscon@fdcb0000/phy@0: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy']
>> arch/arm64/boot/dts/rockchip/rk3568-qnap-ts233-pcb-12-11.dtb: /edp@fe0c0000: failed to match any schema with compatible: ['rockchip,rk3568-edp']
--
>> arch/arm64/boot/dts/rockchip/rk3568-qnap-ts433-pcb-12-10.dtb: /syscon@fdcb0000: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy-grf', 'syscon', 'simple-mfd']
>> arch/arm64/boot/dts/rockchip/rk3568-qnap-ts433-pcb-12-10.dtb: /syscon@fdcb0000/phy@0: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy']
>> arch/arm64/boot/dts/rockchip/rk3568-qnap-ts433-pcb-12-10.dtb: /edp@fe0c0000: failed to match any schema with compatible: ['rockchip,rk3568-edp']
--
>> arch/arm64/boot/dts/rockchip/rk3568-wolfvision-pf5-vz-2-uhd.dtb: /syscon@fdcb0000: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy-grf', 'syscon', 'simple-mfd']
>> arch/arm64/boot/dts/rockchip/rk3568-wolfvision-pf5-vz-2-uhd.dtb: /syscon@fdcb0000/phy@0: failed to match any schema with compatible: ['rockchip,rk3568-edp-phy']
>> arch/arm64/boot/dts/rockchip/rk3568-wolfvision-pf5-vz-2-uhd.dtb: /edp@fe0c0000: failed to match any schema with compatible: ['rockchip,rk3568-edp']

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

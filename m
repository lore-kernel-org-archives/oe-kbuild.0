Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795997981;
	b=gF0rzs62iovgHj2XLogyNg4nZTBMWXed97I6U8h0JdUOmeKierhfs140ZsHnOhStbF/p
	 3aRZT4k3wno/UH/x9ennLQh43Haivd+kN4ZykP6SRFtCFZgvQpycuQW2sUW/aqWUb11JI
	 5/M8DBoedwBYYuqoo5D0fsIwp05cxcBDNj5GUFPixbXQHAItWZ2HfOdg06gO37HXWv0/+
	 iL8Z1kFDxIOBmKSaZo1yNCl+lvWGko4Sx2ZSzgRmD7a5VKKLH5zASzqidCq69ZQ+lEG0o
	 R8kH7SmCSTQTrWYATlACLlQTGV9rBsF5aM4xYW2fqpZP0/1c5NpFxcfIEu8eUPcctdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795997981;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=OFnhbiHRNBdtEX763qwsNivWhhq/jeJbL7ym2kNVtIo=;
	b=GKNwJ9xxQKRrFf6WbJhobxamPkbgeuLPgidZGU6tIbsGbd1DvUC5vayftGfLtdKh0BU0
	 muWqGAJL+xPAGdGsRMpzI7tPlzJrX963T1u3NV4e+fDRjH5zBslpIFWrdZwlR4UUTKd9m
	 s8PLDzdklYGbs8yDDCTl4oMYjYoh5u9dpQatDj7Ixg9uno2u0k1epWUy5WAiWNlZbXirY
	 UJMfqquLC4NpToCRBtH5SFMy2bg8x2S/9nmudYQYhre0yoE5k/ojX03poyfF3lr199lEc
	 uI8JKRp9iLJ6S7RbwCKJBdPMqV91pXBRcuxfNy08au6d2prIfDXUJqgITBiGiDqQ9Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SqQGlg0q;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B8E9606A31C
	for <oe-kbuild@lists.linux.dev>; Mon, 30 Nov 2026 00:19:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B8E9606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SqQGlg0q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1795997981; x=1827533981;
  h=date:from:to:cc:subject:message-id;
  bh=mK6MX2WHXgICgRrGO48lHjYqgymmN+agU6E8K+rAd0M=;
  b=SqQGlg0qKOagnnIRFSvP+M00I4/bU041Qk/Fp5R83bcEfTIelCwpZ3aY
   1T0kjj/XZ/fA0kgkGRkMVjKCRFRiv7V4cDuE7gAOlDaTXzzlgYg4tcxIS
   xzX6G3A5YAUPyKovH7wHNvF8RphRFU0YxRyl5fV1WoQB+7tE3xOfdLPfD
   5oD15sRUhyhPFQAN0YZMmbevB4TpAt5In7GMJCCCqXz3CbwrHTHJqiAaQ
   m7+lYFzUJkoi7GGavXy7S08nNHq10udnGRmQy8Z8lokqb6OkL2bUZ/QLR
   YngYh16leeNGy0L70YmKR4/CNIP+ucOT2c4YDFht59ZUcKfRpU7zokUaC
   Q==;
X-CSE-ConnectionGUID: TTncO3G2TQiTuD30drsopw==
X-CSE-MsgGUID: hP86BriGT9WU1jq1LEEsPA==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4709506"
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="4709506"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 16:19:39 -0800
X-CSE-ConnectionGUID: jxjag3dkRq6s/1VAaV5P7A==
X-CSE-MsgGUID: 0gu0fmJ5T46acHpjueYBIQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="12706785"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa003.jf.intel.com with ESMTP; 29 Nov 2026 16:19:36 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXp7G-000000001C0-3R4s;
	Mon, 30 Nov 2026 00:19:34 +0000
Date: Mon, 30 Nov 2026 01:19:21 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [rockchip:v7.5-armsoc/dts64 96/98]
 arch/arm64/boot/dts/rockchip/rk3582-radxa-e52c.dtb: dfi@fe060000
 (rockchip,rk3588-dfi): clock-names:0: 'pclk_ddr_mon' was expected
Message-ID: <20261130011036.3f6Cbd39-lkp@intel.com>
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
TO: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
CC: Heiko Stuebner <heiko@sntech.de>
CC: Sebastian Reichel <sebastian.reichel@collabora.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/mmind/linux-rockchip.git v7.5-armsoc/dts64
head:   3e016cc87fb9ff7b4174f9338cbd31314428c1a7
commit: 6046a394edaff1e6f67911ebe4ef0f508a9f82cf [96/98] arm64: dts: rockchip: add dfi clocks on RK3588
:::::: branch date: 6 hours ago
:::::: commit date: 2 days ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261130/20261130011036.3f6Cbd39-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261130/20261130011036.3f6Cbd39-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261130011036.3f6Cbd39-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
   arch/arm64/boot/dts/rockchip/rk3582-radxa-e52c.dtb: vop@fdd90000 (rockchip,rk3588-vop): 'reset-names', 'resets' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/display/rockchip/rockchip-vop2.yaml
>> arch/arm64/boot/dts/rockchip/rk3582-radxa-e52c.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names:0: 'pclk_ddr_mon' was expected
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3582-radxa-e52c.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names: ['pclk_ddr_mon_ch0', 'pclk_ddr_mon_ch1', 'pclk_ddr_mon_ch2', 'pclk_ddr_mon_ch3'] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3582-radxa-e52c.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clocks: [[33, 726], [33, 727], [33, 728], [33, 729]] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
--
   arch/arm64/boot/dts/rockchip/rk3582-radxa-e54c.dtb: vop@fdd90000 (rockchip,rk3588-vop): 'reset-names', 'resets' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/display/rockchip/rockchip-vop2.yaml
>> arch/arm64/boot/dts/rockchip/rk3582-radxa-e54c.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names:0: 'pclk_ddr_mon' was expected
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3582-radxa-e54c.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names: ['pclk_ddr_mon_ch0', 'pclk_ddr_mon_ch1', 'pclk_ddr_mon_ch2', 'pclk_ddr_mon_ch3'] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3582-radxa-e54c.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clocks: [[33, 726], [33, 727], [33, 728], [33, 729]] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
   arch/arm64/boot/dts/rockchip/rk3582-radxa-e54c.dtb: ethernet-switch@29 (realtek,rtl8365mb): False schema does not allow {'#address-cells': 1, '#size-cells': 0, 'ethernet-phy@0': {'reg': [[0]], 'interrupt-parent': [[164]], 'interrupts': [[0]], 'phandle': 166}, 'ethernet-phy@1': {'reg': [[1]], 'interrupt-parent': [[164]], 'interrupts': [[1]], 'phandle': 168}, 'ethernet-phy@2': {'reg': [[2]], 'interrupt-parent': [[164]], 'interrupts': [[2]], 'phandle': 170}, 'ethernet-phy@3': {'reg': [[3]], 'interrupt-parent': [[164]], 'interrupts': [[3]], 'phandle': 172}, 'ethernet-phy@4': {'reg': [[4]], 'interrupt-parent': [[164]], 'interrupts': [[4]]}}
   	from schema $id: http://devicetree.org/schemas/net/dsa/realtek.yaml
--
   arch/arm64/boot/dts/rockchip/rk3588-armsom-sige7.dtb: vop@fdd90000 (rockchip,rk3588-vop): 'reset-names', 'resets' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/display/rockchip/rockchip-vop2.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-armsom-sige7.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names:0: 'pclk_ddr_mon' was expected
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-armsom-sige7.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names: ['pclk_ddr_mon_ch0', 'pclk_ddr_mon_ch1', 'pclk_ddr_mon_ch2', 'pclk_ddr_mon_ch3'] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-armsom-sige7.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clocks: [[33, 726], [33, 727], [33, 728], [33, 729]] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
--
   arch/arm64/boot/dts/rockchip/rk3588-armsom-w3.dtb: vop@fdd90000 (rockchip,rk3588-vop): 'reset-names', 'resets' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/display/rockchip/rockchip-vop2.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-armsom-w3.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names:0: 'pclk_ddr_mon' was expected
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-armsom-w3.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names: ['pclk_ddr_mon_ch0', 'pclk_ddr_mon_ch1', 'pclk_ddr_mon_ch2', 'pclk_ddr_mon_ch3'] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-armsom-w3.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clocks: [[33, 726], [33, 727], [33, 728], [33, 729]] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
--
   arch/arm64/boot/dts/rockchip/rk3588-axelera-embedded-111c.dtb: vop@fdd90000 (rockchip,rk3588-vop): 'reset-names', 'resets' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/display/rockchip/rockchip-vop2.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-axelera-embedded-111c.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names:0: 'pclk_ddr_mon' was expected
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-axelera-embedded-111c.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names: ['pclk_ddr_mon_ch0', 'pclk_ddr_mon_ch1', 'pclk_ddr_mon_ch2', 'pclk_ddr_mon_ch3'] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-axelera-embedded-111c.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clocks: [[33, 726], [33, 727], [33, 728], [33, 729]] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
--
   arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5-evb.dtb: vop@fdd90000 (rockchip,rk3588-vop): 'reset-names', 'resets' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/display/rockchip/rockchip-vop2.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5-evb.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names:0: 'pclk_ddr_mon' was expected
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5-evb.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names: ['pclk_ddr_mon_ch0', 'pclk_ddr_mon_ch1', 'pclk_ddr_mon_ch2', 'pclk_ddr_mon_ch3'] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5-evb.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clocks: [[33, 726], [33, 727], [33, 728], [33, 729]] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
--
   arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5-genbook.dtb: vop@fdd90000 (rockchip,rk3588-vop): 'reset-names', 'resets' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/display/rockchip/rockchip-vop2.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5-genbook.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names:0: 'pclk_ddr_mon' was expected
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5-genbook.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names: ['pclk_ddr_mon_ch0', 'pclk_ddr_mon_ch1', 'pclk_ddr_mon_ch2', 'pclk_ddr_mon_ch3'] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5-genbook.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clocks: [[33, 726], [33, 727], [33, 728], [33, 729]] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
--
   arch/arm64/boot/dts/rockchip/rk3588-edgeble-neu6a-io.dtb: vop@fdd90000 (rockchip,rk3588-vop): 'reset-names', 'resets' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/display/rockchip/rockchip-vop2.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-edgeble-neu6a-io.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names:0: 'pclk_ddr_mon' was expected
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-edgeble-neu6a-io.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names: ['pclk_ddr_mon_ch0', 'pclk_ddr_mon_ch1', 'pclk_ddr_mon_ch2', 'pclk_ddr_mon_ch3'] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-edgeble-neu6a-io.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clocks: [[33, 726], [33, 727], [33, 728], [33, 729]] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
--
   arch/arm64/boot/dts/rockchip/rk3588-edgeble-neu6b-io.dtb: vop@fdd90000 (rockchip,rk3588-vop): 'reset-names', 'resets' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/display/rockchip/rockchip-vop2.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-edgeble-neu6b-io.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names:0: 'pclk_ddr_mon' was expected
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-edgeble-neu6b-io.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names: ['pclk_ddr_mon_ch0', 'pclk_ddr_mon_ch1', 'pclk_ddr_mon_ch2', 'pclk_ddr_mon_ch3'] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-edgeble-neu6b-io.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clocks: [[33, 726], [33, 727], [33, 728], [33, 729]] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
--
   arch/arm64/boot/dts/rockchip/rk3588-evb1-v10.dtb: vop@fdd90000 (rockchip,rk3588-vop): 'reset-names', 'resets' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/display/rockchip/rockchip-vop2.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-evb1-v10.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names:0: 'pclk_ddr_mon' was expected
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-evb1-v10.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names: ['pclk_ddr_mon_ch0', 'pclk_ddr_mon_ch1', 'pclk_ddr_mon_ch2', 'pclk_ddr_mon_ch3'] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-evb1-v10.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clocks: [[33, 726], [33, 727], [33, 728], [33, 729]] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
--
   arch/arm64/boot/dts/rockchip/rk3588-evb2-v10.dtb: vop@fdd90000 (rockchip,rk3588-vop): 'reset-names', 'resets' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/display/rockchip/rockchip-vop2.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-evb2-v10.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names:0: 'pclk_ddr_mon' was expected
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-evb2-v10.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names: ['pclk_ddr_mon_ch0', 'pclk_ddr_mon_ch1', 'pclk_ddr_mon_ch2', 'pclk_ddr_mon_ch3'] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-evb2-v10.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clocks: [[30, 726], [30, 727], [30, 728], [30, 729]] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
--
   arch/arm64/boot/dts/rockchip/rk3588-firefly-itx-3588j.dtb: vop@fdd90000 (rockchip,rk3588-vop): 'reset-names', 'resets' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/display/rockchip/rockchip-vop2.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-firefly-itx-3588j.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names:0: 'pclk_ddr_mon' was expected
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-firefly-itx-3588j.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names: ['pclk_ddr_mon_ch0', 'pclk_ddr_mon_ch1', 'pclk_ddr_mon_ch2', 'pclk_ddr_mon_ch3'] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-firefly-itx-3588j.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clocks: [[33, 726], [33, 727], [33, 728], [33, 729]] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
--
   arch/arm64/boot/dts/rockchip/rk3588-friendlyelec-cm3588-nas.dtb: vop@fdd90000 (rockchip,rk3588-vop): 'reset-names', 'resets' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/display/rockchip/rockchip-vop2.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-friendlyelec-cm3588-nas.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names:0: 'pclk_ddr_mon' was expected
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-friendlyelec-cm3588-nas.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names: ['pclk_ddr_mon_ch0', 'pclk_ddr_mon_ch1', 'pclk_ddr_mon_ch2', 'pclk_ddr_mon_ch3'] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-friendlyelec-cm3588-nas.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clocks: [[33, 726], [33, 727], [33, 728], [33, 729]] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
--
   arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dtb: vop@fdd90000 (rockchip,rk3588-vop): 'reset-names', 'resets' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/display/rockchip/rockchip-vop2.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names:0: 'pclk_ddr_mon' was expected
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names: ['pclk_ddr_mon_ch0', 'pclk_ddr_mon_ch1', 'pclk_ddr_mon_ch2', 'pclk_ddr_mon_ch3'] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clocks: [[33, 726], [33, 727], [33, 728], [33, 729]] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
--
   arch/arm64/boot/dts/rockchip/rk3588-jaguar.dtb: vop@fdd90000 (rockchip,rk3588-vop): 'reset-names', 'resets' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/display/rockchip/rockchip-vop2.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-jaguar.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names:0: 'pclk_ddr_mon' was expected
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-jaguar.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names: ['pclk_ddr_mon_ch0', 'pclk_ddr_mon_ch1', 'pclk_ddr_mon_ch2', 'pclk_ddr_mon_ch3'] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-jaguar.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clocks: [[33, 726], [33, 727], [33, 728], [33, 729]] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
--
   arch/arm64/boot/dts/rockchip/rk3588-lubancat-5io.dtb: vop@fdd90000 (rockchip,rk3588-vop): 'reset-names', 'resets' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/display/rockchip/rockchip-vop2.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-lubancat-5io.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names:0: 'pclk_ddr_mon' was expected
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-lubancat-5io.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names: ['pclk_ddr_mon_ch0', 'pclk_ddr_mon_ch1', 'pclk_ddr_mon_ch2', 'pclk_ddr_mon_ch3'] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-lubancat-5io.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clocks: [[33, 726], [33, 727], [33, 728], [33, 729]] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
--
   arch/arm64/boot/dts/rockchip/rk3588-mnt-reform2.dtb: vop@fdd90000 (rockchip,rk3588-vop): 'reset-names', 'resets' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/display/rockchip/rockchip-vop2.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-mnt-reform2.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names:0: 'pclk_ddr_mon' was expected
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-mnt-reform2.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names: ['pclk_ddr_mon_ch0', 'pclk_ddr_mon_ch1', 'pclk_ddr_mon_ch2', 'pclk_ddr_mon_ch3'] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-mnt-reform2.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clocks: [[33, 726], [33, 727], [33, 728], [33, 729]] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
--
   arch/arm64/boot/dts/rockchip/rk3588-nanopc-t6.dtb: vop@fdd90000 (rockchip,rk3588-vop): 'reset-names', 'resets' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/display/rockchip/rockchip-vop2.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-nanopc-t6.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names:0: 'pclk_ddr_mon' was expected
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-nanopc-t6.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names: ['pclk_ddr_mon_ch0', 'pclk_ddr_mon_ch1', 'pclk_ddr_mon_ch2', 'pclk_ddr_mon_ch3'] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-nanopc-t6.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clocks: [[33, 726], [33, 727], [33, 728], [33, 729]] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
--
   arch/arm64/boot/dts/rockchip/rk3588-nanopc-t6-lts.dtb: vop@fdd90000 (rockchip,rk3588-vop): 'reset-names', 'resets' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/display/rockchip/rockchip-vop2.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-nanopc-t6-lts.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names:0: 'pclk_ddr_mon' was expected
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-nanopc-t6-lts.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names: ['pclk_ddr_mon_ch0', 'pclk_ddr_mon_ch1', 'pclk_ddr_mon_ch2', 'pclk_ddr_mon_ch3'] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-nanopc-t6-lts.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clocks: [[33, 726], [33, 727], [33, 728], [33, 729]] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
--
   arch/arm64/boot/dts/rockchip/rk3588-ok3588-c.dtb: vop@fdd90000 (rockchip,rk3588-vop): 'reset-names', 'resets' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/display/rockchip/rockchip-vop2.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-ok3588-c.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names:0: 'pclk_ddr_mon' was expected
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-ok3588-c.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names: ['pclk_ddr_mon_ch0', 'pclk_ddr_mon_ch1', 'pclk_ddr_mon_ch2', 'pclk_ddr_mon_ch3'] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-ok3588-c.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clocks: [[33, 726], [33, 727], [33, 728], [33, 729]] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
--
   arch/arm64/boot/dts/rockchip/rk3588-orangepi-5-max.dtb: vop@fdd90000 (rockchip,rk3588-vop): 'reset-names', 'resets' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/display/rockchip/rockchip-vop2.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-orangepi-5-max.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names:0: 'pclk_ddr_mon' was expected
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-orangepi-5-max.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names: ['pclk_ddr_mon_ch0', 'pclk_ddr_mon_ch1', 'pclk_ddr_mon_ch2', 'pclk_ddr_mon_ch3'] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-orangepi-5-max.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clocks: [[33, 726], [33, 727], [33, 728], [33, 729]] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
--
   arch/arm64/boot/dts/rockchip/rk3588-orangepi-5-plus.dtb: vop@fdd90000 (rockchip,rk3588-vop): 'reset-names', 'resets' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/display/rockchip/rockchip-vop2.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-orangepi-5-plus.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names:0: 'pclk_ddr_mon' was expected
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-orangepi-5-plus.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names: ['pclk_ddr_mon_ch0', 'pclk_ddr_mon_ch1', 'pclk_ddr_mon_ch2', 'pclk_ddr_mon_ch3'] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-orangepi-5-plus.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clocks: [[33, 726], [33, 727], [33, 728], [33, 729]] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
--
   arch/arm64/boot/dts/rockchip/rk3588-orangepi-5-ultra.dtb: vop@fdd90000 (rockchip,rk3588-vop): 'reset-names', 'resets' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/display/rockchip/rockchip-vop2.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-orangepi-5-ultra.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names:0: 'pclk_ddr_mon' was expected
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-orangepi-5-ultra.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names: ['pclk_ddr_mon_ch0', 'pclk_ddr_mon_ch1', 'pclk_ddr_mon_ch2', 'pclk_ddr_mon_ch3'] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-orangepi-5-ultra.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clocks: [[33, 726], [33, 727], [33, 728], [33, 729]] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
--
   arch/arm64/boot/dts/rockchip/rk3588-quartzpro64.dtb: vop@fdd90000 (rockchip,rk3588-vop): 'reset-names', 'resets' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/display/rockchip/rockchip-vop2.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-quartzpro64.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names:0: 'pclk_ddr_mon' was expected
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-quartzpro64.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names: ['pclk_ddr_mon_ch0', 'pclk_ddr_mon_ch1', 'pclk_ddr_mon_ch2', 'pclk_ddr_mon_ch3'] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-quartzpro64.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clocks: [[33, 726], [33, 727], [33, 728], [33, 729]] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
--
   arch/arm64/boot/dts/rockchip/rk3588-roc-rt.dtb: vop@fdd90000 (rockchip,rk3588-vop): 'reset-names', 'resets' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/display/rockchip/rockchip-vop2.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-roc-rt.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names:0: 'pclk_ddr_mon' was expected
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-roc-rt.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names: ['pclk_ddr_mon_ch0', 'pclk_ddr_mon_ch1', 'pclk_ddr_mon_ch2', 'pclk_ddr_mon_ch3'] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-roc-rt.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clocks: [[33, 726], [33, 727], [33, 728], [33, 729]] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
--
   arch/arm64/boot/dts/rockchip/rk3588-rock-5-itx.dtb: vop@fdd90000 (rockchip,rk3588-vop): 'reset-names', 'resets' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/display/rockchip/rockchip-vop2.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-rock-5-itx.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names:0: 'pclk_ddr_mon' was expected
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-rock-5-itx.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names: ['pclk_ddr_mon_ch0', 'pclk_ddr_mon_ch1', 'pclk_ddr_mon_ch2', 'pclk_ddr_mon_ch3'] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-rock-5-itx.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clocks: [[33, 726], [33, 727], [33, 728], [33, 729]] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
--
   arch/arm64/boot/dts/rockchip/rk3588-rock-5b.dtb: vop@fdd90000 (rockchip,rk3588-vop): 'reset-names', 'resets' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/display/rockchip/rockchip-vop2.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-rock-5b.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names:0: 'pclk_ddr_mon' was expected
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-rock-5b.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names: ['pclk_ddr_mon_ch0', 'pclk_ddr_mon_ch1', 'pclk_ddr_mon_ch2', 'pclk_ddr_mon_ch3'] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-rock-5b.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clocks: [[33, 726], [33, 727], [33, 728], [33, 729]] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
--
   arch/arm64/boot/dts/rockchip/rk3588-rock-5b-plus.dtb: vop@fdd90000 (rockchip,rk3588-vop): 'reset-names', 'resets' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/display/rockchip/rockchip-vop2.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-rock-5b-plus.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names:0: 'pclk_ddr_mon' was expected
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-rock-5b-plus.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names: ['pclk_ddr_mon_ch0', 'pclk_ddr_mon_ch1', 'pclk_ddr_mon_ch2', 'pclk_ddr_mon_ch3'] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-rock-5b-plus.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clocks: [[33, 726], [33, 727], [33, 728], [33, 729]] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
--
   arch/arm64/boot/dts/rockchip/rk3588-rock-5t.dtb: vop@fdd90000 (rockchip,rk3588-vop): 'reset-names', 'resets' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/display/rockchip/rockchip-vop2.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-rock-5t.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names:0: 'pclk_ddr_mon' was expected
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-rock-5t.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names: ['pclk_ddr_mon_ch0', 'pclk_ddr_mon_ch1', 'pclk_ddr_mon_ch2', 'pclk_ddr_mon_ch3'] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-rock-5t.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clocks: [[33, 726], [33, 727], [33, 728], [33, 729]] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
--
   arch/arm64/boot/dts/rockchip/rk3588-tiger-displayport-carrier.dtb: vop@fdd90000 (rockchip,rk3588-vop): 'reset-names', 'resets' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/display/rockchip/rockchip-vop2.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-tiger-displayport-carrier.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names:0: 'pclk_ddr_mon' was expected
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-tiger-displayport-carrier.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names: ['pclk_ddr_mon_ch0', 'pclk_ddr_mon_ch1', 'pclk_ddr_mon_ch2', 'pclk_ddr_mon_ch3'] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-tiger-displayport-carrier.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clocks: [[33, 726], [33, 727], [33, 728], [33, 729]] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
--
   arch/arm64/boot/dts/rockchip/rk3588-tiger-haikou.dtb: vop@fdd90000 (rockchip,rk3588-vop): 'reset-names', 'resets' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/display/rockchip/rockchip-vop2.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-tiger-haikou.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names:0: 'pclk_ddr_mon' was expected
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-tiger-haikou.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names: ['pclk_ddr_mon_ch0', 'pclk_ddr_mon_ch1', 'pclk_ddr_mon_ch2', 'pclk_ddr_mon_ch3'] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-tiger-haikou.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clocks: [[33, 726], [33, 727], [33, 728], [33, 729]] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
--
   arch/arm64/boot/dts/rockchip/rk3588-toybrick-x0.dtb: vop@fdd90000 (rockchip,rk3588-vop): 'reset-names', 'resets' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/display/rockchip/rockchip-vop2.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-toybrick-x0.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names:0: 'pclk_ddr_mon' was expected
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-toybrick-x0.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names: ['pclk_ddr_mon_ch0', 'pclk_ddr_mon_ch1', 'pclk_ddr_mon_ch2', 'pclk_ddr_mon_ch3'] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-toybrick-x0.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clocks: [[33, 726], [33, 727], [33, 728], [33, 729]] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
--
   arch/arm64/boot/dts/rockchip/rk3588-turing-rk1.dtb: vop@fdd90000 (rockchip,rk3588-vop): 'reset-names', 'resets' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/display/rockchip/rockchip-vop2.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-turing-rk1.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names:0: 'pclk_ddr_mon' was expected
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-turing-rk1.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names: ['pclk_ddr_mon_ch0', 'pclk_ddr_mon_ch1', 'pclk_ddr_mon_ch2', 'pclk_ddr_mon_ch3'] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-turing-rk1.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clocks: [[33, 726], [33, 727], [33, 728], [33, 729]] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
--
   arch/arm64/boot/dts/rockchip/rk3588-vicharak-axon.dtb: vop@fdd90000 (rockchip,rk3588-vop): 'reset-names', 'resets' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/display/rockchip/rockchip-vop2.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-vicharak-axon.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names:0: 'pclk_ddr_mon' was expected
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-vicharak-axon.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names: ['pclk_ddr_mon_ch0', 'pclk_ddr_mon_ch1', 'pclk_ddr_mon_ch2', 'pclk_ddr_mon_ch3'] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-vicharak-axon.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clocks: [[33, 726], [33, 727], [33, 728], [33, 729]] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
--
   arch/arm64/boot/dts/rockchip/rk3588-vicharak-vaaman2.dtb: vop@fdd90000 (rockchip,rk3588-vop): 'reset-names', 'resets' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/display/rockchip/rockchip-vop2.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-vicharak-vaaman2.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names:0: 'pclk_ddr_mon' was expected
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-vicharak-vaaman2.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names: ['pclk_ddr_mon_ch0', 'pclk_ddr_mon_ch1', 'pclk_ddr_mon_ch2', 'pclk_ddr_mon_ch3'] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-vicharak-vaaman2.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clocks: [[33, 726], [33, 727], [33, 728], [33, 729]] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
--
   arch/arm64/boot/dts/rockchip/rk3588-youyeetoo-yy3588.dtb: vop@fdd90000 (rockchip,rk3588-vop): 'reset-names', 'resets' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/display/rockchip/rockchip-vop2.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-youyeetoo-yy3588.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names:0: 'pclk_ddr_mon' was expected
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-youyeetoo-yy3588.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names: ['pclk_ddr_mon_ch0', 'pclk_ddr_mon_ch1', 'pclk_ddr_mon_ch2', 'pclk_ddr_mon_ch3'] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-youyeetoo-yy3588.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clocks: [[33, 726], [33, 727], [33, 728], [33, 729]] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
--
   arch/arm64/boot/dts/rockchip/rk3588s-armsom-sige7s.dtb: vop@fdd90000 (rockchip,rk3588-vop): 'reset-names', 'resets' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/display/rockchip/rockchip-vop2.yaml
>> arch/arm64/boot/dts/rockchip/rk3588s-armsom-sige7s.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names:0: 'pclk_ddr_mon' was expected
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588s-armsom-sige7s.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names: ['pclk_ddr_mon_ch0', 'pclk_ddr_mon_ch1', 'pclk_ddr_mon_ch2', 'pclk_ddr_mon_ch3'] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588s-armsom-sige7s.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clocks: [[33, 726], [33, 727], [33, 728], [33, 729]] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
--
   arch/arm64/boot/dts/rockchip/rk3588s-coolpi-4b.dtb: vop@fdd90000 (rockchip,rk3588-vop): 'reset-names', 'resets' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/display/rockchip/rockchip-vop2.yaml
>> arch/arm64/boot/dts/rockchip/rk3588s-coolpi-4b.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names:0: 'pclk_ddr_mon' was expected
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588s-coolpi-4b.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names: ['pclk_ddr_mon_ch0', 'pclk_ddr_mon_ch1', 'pclk_ddr_mon_ch2', 'pclk_ddr_mon_ch3'] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588s-coolpi-4b.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clocks: [[33, 726], [33, 727], [33, 728], [33, 729]] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
--
   arch/arm64/boot/dts/rockchip/rk3588s-evb1-v10.dtb: vop@fdd90000 (rockchip,rk3588-vop): 'reset-names', 'resets' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/display/rockchip/rockchip-vop2.yaml
>> arch/arm64/boot/dts/rockchip/rk3588s-evb1-v10.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names:0: 'pclk_ddr_mon' was expected
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588s-evb1-v10.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names: ['pclk_ddr_mon_ch0', 'pclk_ddr_mon_ch1', 'pclk_ddr_mon_ch2', 'pclk_ddr_mon_ch3'] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588s-evb1-v10.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clocks: [[30, 726], [30, 727], [30, 728], [30, 729]] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
--
   arch/arm64/boot/dts/rockchip/rk3588s-gameforce-ace.dtb: vop@fdd90000 (rockchip,rk3588-vop): 'reset-names', 'resets' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/display/rockchip/rockchip-vop2.yaml
>> arch/arm64/boot/dts/rockchip/rk3588s-gameforce-ace.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names:0: 'pclk_ddr_mon' was expected
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588s-gameforce-ace.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names: ['pclk_ddr_mon_ch0', 'pclk_ddr_mon_ch1', 'pclk_ddr_mon_ch2', 'pclk_ddr_mon_ch3'] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588s-gameforce-ace.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clocks: [[33, 726], [33, 727], [33, 728], [33, 729]] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
--
   arch/arm64/boot/dts/rockchip/rk3588s-indiedroid-nova.dtb: vop@fdd90000 (rockchip,rk3588-vop): 'reset-names', 'resets' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/display/rockchip/rockchip-vop2.yaml
>> arch/arm64/boot/dts/rockchip/rk3588s-indiedroid-nova.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names:0: 'pclk_ddr_mon' was expected
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588s-indiedroid-nova.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names: ['pclk_ddr_mon_ch0', 'pclk_ddr_mon_ch1', 'pclk_ddr_mon_ch2', 'pclk_ddr_mon_ch3'] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588s-indiedroid-nova.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clocks: [[33, 726], [33, 727], [33, 728], [33, 729]] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
--
   arch/arm64/boot/dts/rockchip/rk3588s-khadas-edge2.dtb: vop@fdd90000 (rockchip,rk3588-vop): 'reset-names', 'resets' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/display/rockchip/rockchip-vop2.yaml
>> arch/arm64/boot/dts/rockchip/rk3588s-khadas-edge2.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names:0: 'pclk_ddr_mon' was expected
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588s-khadas-edge2.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names: ['pclk_ddr_mon_ch0', 'pclk_ddr_mon_ch1', 'pclk_ddr_mon_ch2', 'pclk_ddr_mon_ch3'] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588s-khadas-edge2.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clocks: [[33, 726], [33, 727], [33, 728], [33, 729]] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
--
   arch/arm64/boot/dts/rockchip/rk3588s-lubancat-4.dtb: vop@fdd90000 (rockchip,rk3588-vop): 'reset-names', 'resets' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/display/rockchip/rockchip-vop2.yaml
>> arch/arm64/boot/dts/rockchip/rk3588s-lubancat-4.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names:0: 'pclk_ddr_mon' was expected
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588s-lubancat-4.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names: ['pclk_ddr_mon_ch0', 'pclk_ddr_mon_ch1', 'pclk_ddr_mon_ch2', 'pclk_ddr_mon_ch3'] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588s-lubancat-4.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clocks: [[33, 726], [33, 727], [33, 728], [33, 729]] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
--
   arch/arm64/boot/dts/rockchip/rk3588s-nanopi-m6v1.dtb: vop@fdd90000 (rockchip,rk3588-vop): 'reset-names', 'resets' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/display/rockchip/rockchip-vop2.yaml
>> arch/arm64/boot/dts/rockchip/rk3588s-nanopi-m6v1.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names:0: 'pclk_ddr_mon' was expected
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588s-nanopi-m6v1.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names: ['pclk_ddr_mon_ch0', 'pclk_ddr_mon_ch1', 'pclk_ddr_mon_ch2', 'pclk_ddr_mon_ch3'] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588s-nanopi-m6v1.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clocks: [[33, 726], [33, 727], [33, 728], [33, 729]] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
--
   arch/arm64/boot/dts/rockchip/rk3588s-nanopi-m6v2.dtb: vop@fdd90000 (rockchip,rk3588-vop): 'reset-names', 'resets' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/display/rockchip/rockchip-vop2.yaml
>> arch/arm64/boot/dts/rockchip/rk3588s-nanopi-m6v2.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names:0: 'pclk_ddr_mon' was expected
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588s-nanopi-m6v2.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names: ['pclk_ddr_mon_ch0', 'pclk_ddr_mon_ch1', 'pclk_ddr_mon_ch2', 'pclk_ddr_mon_ch3'] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588s-nanopi-m6v2.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clocks: [[33, 726], [33, 727], [33, 728], [33, 729]] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
--
   arch/arm64/boot/dts/rockchip/rk3588s-nanopi-r6s.dtb: vop@fdd90000 (rockchip,rk3588-vop): 'reset-names', 'resets' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/display/rockchip/rockchip-vop2.yaml
>> arch/arm64/boot/dts/rockchip/rk3588s-nanopi-r6s.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names:0: 'pclk_ddr_mon' was expected
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588s-nanopi-r6s.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names: ['pclk_ddr_mon_ch0', 'pclk_ddr_mon_ch1', 'pclk_ddr_mon_ch2', 'pclk_ddr_mon_ch3'] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588s-nanopi-r6s.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clocks: [[33, 726], [33, 727], [33, 728], [33, 729]] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
--
   arch/arm64/boot/dts/rockchip/rk3588s-nanopi-r6c.dtb: vop@fdd90000 (rockchip,rk3588-vop): 'reset-names', 'resets' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/display/rockchip/rockchip-vop2.yaml
>> arch/arm64/boot/dts/rockchip/rk3588s-nanopi-r6c.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names:0: 'pclk_ddr_mon' was expected
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588s-nanopi-r6c.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names: ['pclk_ddr_mon_ch0', 'pclk_ddr_mon_ch1', 'pclk_ddr_mon_ch2', 'pclk_ddr_mon_ch3'] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588s-nanopi-r6c.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clocks: [[33, 726], [33, 727], [33, 728], [33, 729]] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
--
   arch/arm64/boot/dts/rockchip/rk3588s-odroid-m2.dtb: vop@fdd90000 (rockchip,rk3588-vop): 'reset-names', 'resets' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/display/rockchip/rockchip-vop2.yaml
>> arch/arm64/boot/dts/rockchip/rk3588s-odroid-m2.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names:0: 'pclk_ddr_mon' was expected
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588s-odroid-m2.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names: ['pclk_ddr_mon_ch0', 'pclk_ddr_mon_ch1', 'pclk_ddr_mon_ch2', 'pclk_ddr_mon_ch3'] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588s-odroid-m2.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clocks: [[33, 726], [33, 727], [33, 728], [33, 729]] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
--
   arch/arm64/boot/dts/rockchip/rk3588s-orangepi-5.dtb: vop@fdd90000 (rockchip,rk3588-vop): 'reset-names', 'resets' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/display/rockchip/rockchip-vop2.yaml
>> arch/arm64/boot/dts/rockchip/rk3588s-orangepi-5.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names:0: 'pclk_ddr_mon' was expected
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588s-orangepi-5.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names: ['pclk_ddr_mon_ch0', 'pclk_ddr_mon_ch1', 'pclk_ddr_mon_ch2', 'pclk_ddr_mon_ch3'] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588s-orangepi-5.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clocks: [[33, 726], [33, 727], [33, 728], [33, 729]] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
--
   arch/arm64/boot/dts/rockchip/rk3588s-orangepi-5b.dtb: vop@fdd90000 (rockchip,rk3588-vop): 'reset-names', 'resets' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/display/rockchip/rockchip-vop2.yaml
>> arch/arm64/boot/dts/rockchip/rk3588s-orangepi-5b.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names:0: 'pclk_ddr_mon' was expected
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588s-orangepi-5b.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names: ['pclk_ddr_mon_ch0', 'pclk_ddr_mon_ch1', 'pclk_ddr_mon_ch2', 'pclk_ddr_mon_ch3'] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588s-orangepi-5b.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clocks: [[33, 726], [33, 727], [33, 728], [33, 729]] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
--
   arch/arm64/boot/dts/rockchip/rk3588s-orangepi-5-pro.dtb: vop@fdd90000 (rockchip,rk3588-vop): 'reset-names', 'resets' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/display/rockchip/rockchip-vop2.yaml
>> arch/arm64/boot/dts/rockchip/rk3588s-orangepi-5-pro.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names:0: 'pclk_ddr_mon' was expected
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588s-orangepi-5-pro.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names: ['pclk_ddr_mon_ch0', 'pclk_ddr_mon_ch1', 'pclk_ddr_mon_ch2', 'pclk_ddr_mon_ch3'] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588s-orangepi-5-pro.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clocks: [[33, 726], [33, 727], [33, 728], [33, 729]] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
--
   arch/arm64/boot/dts/rockchip/rk3588s-orangepi-cm5-base.dtb: vop@fdd90000 (rockchip,rk3588-vop): 'reset-names', 'resets' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/display/rockchip/rockchip-vop2.yaml
>> arch/arm64/boot/dts/rockchip/rk3588s-orangepi-cm5-base.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names:0: 'pclk_ddr_mon' was expected
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588s-orangepi-cm5-base.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names: ['pclk_ddr_mon_ch0', 'pclk_ddr_mon_ch1', 'pclk_ddr_mon_ch2', 'pclk_ddr_mon_ch3'] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588s-orangepi-cm5-base.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clocks: [[33, 726], [33, 727], [33, 728], [33, 729]] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
--
   arch/arm64/boot/dts/rockchip/rk3588s-radxa-cm5-io.dtb: vop@fdd90000 (rockchip,rk3588-vop): 'reset-names', 'resets' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/display/rockchip/rockchip-vop2.yaml
>> arch/arm64/boot/dts/rockchip/rk3588s-radxa-cm5-io.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names:0: 'pclk_ddr_mon' was expected
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588s-radxa-cm5-io.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names: ['pclk_ddr_mon_ch0', 'pclk_ddr_mon_ch1', 'pclk_ddr_mon_ch2', 'pclk_ddr_mon_ch3'] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588s-radxa-cm5-io.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clocks: [[33, 726], [33, 727], [33, 728], [33, 729]] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
--
   arch/arm64/boot/dts/rockchip/rk3588s-roc-pc.dtb: vop@fdd90000 (rockchip,rk3588-vop): 'reset-names', 'resets' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/display/rockchip/rockchip-vop2.yaml
>> arch/arm64/boot/dts/rockchip/rk3588s-roc-pc.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names:0: 'pclk_ddr_mon' was expected
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588s-roc-pc.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names: ['pclk_ddr_mon_ch0', 'pclk_ddr_mon_ch1', 'pclk_ddr_mon_ch2', 'pclk_ddr_mon_ch3'] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588s-roc-pc.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clocks: [[33, 726], [33, 727], [33, 728], [33, 729]] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
--
   arch/arm64/boot/dts/rockchip/rk3588s-rock-5a.dtb: vop@fdd90000 (rockchip,rk3588-vop): 'reset-names', 'resets' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/display/rockchip/rockchip-vop2.yaml
>> arch/arm64/boot/dts/rockchip/rk3588s-rock-5a.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names:0: 'pclk_ddr_mon' was expected
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588s-rock-5a.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names: ['pclk_ddr_mon_ch0', 'pclk_ddr_mon_ch1', 'pclk_ddr_mon_ch2', 'pclk_ddr_mon_ch3'] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588s-rock-5a.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clocks: [[33, 726], [33, 727], [33, 728], [33, 729]] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
--
   arch/arm64/boot/dts/rockchip/rk3588s-rock-5c.dtb: vop@fdd90000 (rockchip,rk3588-vop): 'reset-names', 'resets' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/display/rockchip/rockchip-vop2.yaml
>> arch/arm64/boot/dts/rockchip/rk3588s-rock-5c.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names:0: 'pclk_ddr_mon' was expected
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588s-rock-5c.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names: ['pclk_ddr_mon_ch0', 'pclk_ddr_mon_ch1', 'pclk_ddr_mon_ch2', 'pclk_ddr_mon_ch3'] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588s-rock-5c.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clocks: [[33, 726], [33, 727], [33, 728], [33, 729]] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
--
   arch/arm64/boot/dts/rockchip/rk3588-edgeble-neu6a-wifi.dtb: vop@fdd90000 (rockchip,rk3588-vop): 'reset-names', 'resets' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/display/rockchip/rockchip-vop2.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-edgeble-neu6a-wifi.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names:0: 'pclk_ddr_mon' was expected
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-edgeble-neu6a-wifi.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names: ['pclk_ddr_mon_ch0', 'pclk_ddr_mon_ch1', 'pclk_ddr_mon_ch2', 'pclk_ddr_mon_ch3'] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-edgeble-neu6a-wifi.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clocks: [[33, 726], [33, 727], [33, 728], [33, 729]] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
--
   arch/arm64/boot/dts/rockchip/rk3588-edgeble-neu6b-wifi.dtb: vop@fdd90000 (rockchip,rk3588-vop): 'reset-names', 'resets' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/display/rockchip/rockchip-vop2.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-edgeble-neu6b-wifi.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names:0: 'pclk_ddr_mon' was expected
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-edgeble-neu6b-wifi.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names: ['pclk_ddr_mon_ch0', 'pclk_ddr_mon_ch1', 'pclk_ddr_mon_ch2', 'pclk_ddr_mon_ch3'] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-edgeble-neu6b-wifi.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clocks: [[33, 726], [33, 727], [33, 728], [33, 729]] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
--
   arch/arm64/boot/dts/rockchip/rk3588-jaguar-can1-can2-uart4.dtb: vop@fdd90000 (rockchip,rk3588-vop): 'reset-names', 'resets' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/display/rockchip/rockchip-vop2.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-jaguar-can1-can2-uart4.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names:0: 'pclk_ddr_mon' was expected
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-jaguar-can1-can2-uart4.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names: ['pclk_ddr_mon_ch0', 'pclk_ddr_mon_ch1', 'pclk_ddr_mon_ch2', 'pclk_ddr_mon_ch3'] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-jaguar-can1-can2-uart4.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clocks: [[33, 726], [33, 727], [33, 728], [33, 729]] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
--
   arch/arm64/boot/dts/rockchip/rk3588-jaguar-ethernet-switch.dtb: vop@fdd90000 (rockchip,rk3588-vop): 'reset-names', 'resets' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/display/rockchip/rockchip-vop2.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-jaguar-ethernet-switch.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names:0: 'pclk_ddr_mon' was expected
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-jaguar-ethernet-switch.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names: ['pclk_ddr_mon_ch0', 'pclk_ddr_mon_ch1', 'pclk_ddr_mon_ch2', 'pclk_ddr_mon_ch3'] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-jaguar-ethernet-switch.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clocks: [[33, 726], [33, 727], [33, 728], [33, 729]] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
--
   arch/arm64/boot/dts/rockchip/rk3588-jaguar-pre-ict-tester.dtb: vop@fdd90000 (rockchip,rk3588-vop): 'reset-names', 'resets' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/display/rockchip/rockchip-vop2.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-jaguar-pre-ict-tester.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names:0: 'pclk_ddr_mon' was expected
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-jaguar-pre-ict-tester.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names: ['pclk_ddr_mon_ch0', 'pclk_ddr_mon_ch1', 'pclk_ddr_mon_ch2', 'pclk_ddr_mon_ch3'] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-jaguar-pre-ict-tester.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clocks: [[33, 726], [33, 727], [33, 728], [33, 729]] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
--
   arch/arm64/boot/dts/rockchip/rk3588-rock-5b-pcie-ep.dtb: vop@fdd90000 (rockchip,rk3588-vop): 'reset-names', 'resets' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/display/rockchip/rockchip-vop2.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-rock-5b-pcie-ep.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names:0: 'pclk_ddr_mon' was expected
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-rock-5b-pcie-ep.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names: ['pclk_ddr_mon_ch0', 'pclk_ddr_mon_ch1', 'pclk_ddr_mon_ch2', 'pclk_ddr_mon_ch3'] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-rock-5b-pcie-ep.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clocks: [[33, 726], [33, 727], [33, 728], [33, 729]] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
   arch/arm64/boot/dts/rockchip/rk3588-rock-5b-pcie-ep.dtb: pcie-ep@fe150000 (rockchip,rk3588-pcie-ep): Unevaluated properties are not allowed ('vpcie3v3-supply' was unexpected)
   	from schema $id: http://devicetree.org/schemas/pci/rockchip-dw-pcie-ep.yaml
--
   arch/arm64/boot/dts/rockchip/rk3588-rock-5b-pcie-srns.dtb: vop@fdd90000 (rockchip,rk3588-vop): 'reset-names', 'resets' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/display/rockchip/rockchip-vop2.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-rock-5b-pcie-srns.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names:0: 'pclk_ddr_mon' was expected
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-rock-5b-pcie-srns.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names: ['pclk_ddr_mon_ch0', 'pclk_ddr_mon_ch1', 'pclk_ddr_mon_ch2', 'pclk_ddr_mon_ch3'] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-rock-5b-pcie-srns.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clocks: [[33, 726], [33, 727], [33, 728], [33, 729]] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
--
   arch/arm64/boot/dts/rockchip/rk3588-rock-5b-plus-radxa-4k-cam.dtb: vop@fdd90000 (rockchip,rk3588-vop): 'reset-names', 'resets' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/display/rockchip/rockchip-vop2.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-rock-5b-plus-radxa-4k-cam.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names:0: 'pclk_ddr_mon' was expected
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-rock-5b-plus-radxa-4k-cam.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names: ['pclk_ddr_mon_ch0', 'pclk_ddr_mon_ch1', 'pclk_ddr_mon_ch2', 'pclk_ddr_mon_ch3'] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-rock-5b-plus-radxa-4k-cam.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clocks: [[33, 726], [33, 727], [33, 728], [33, 729]] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
--
   arch/arm64/boot/dts/rockchip/rk3588-tiger-haikou-haikou-video-demo.dtb: vop@fdd90000 (rockchip,rk3588-vop): 'reset-names', 'resets' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/display/rockchip/rockchip-vop2.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-tiger-haikou-haikou-video-demo.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names:0: 'pclk_ddr_mon' was expected
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-tiger-haikou-haikou-video-demo.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names: ['pclk_ddr_mon_ch0', 'pclk_ddr_mon_ch1', 'pclk_ddr_mon_ch2', 'pclk_ddr_mon_ch3'] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-tiger-haikou-haikou-video-demo.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clocks: [[33, 726], [33, 727], [33, 728], [33, 729]] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

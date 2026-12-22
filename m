Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797975582;
	b=FU36WW2XnXSKzyqUK02SXHvDbaQKZA4L1FpZGYZTwqfBMnAbs+uNgclL9trg6ltjcoDu
	 Bygvu2Ee5HDGl630RWPmVKMVyweWxKwYoOfbyxKQKwUzchuhhhPKjxo3gAGNBdxEVs7MB
	 9z0T1QzGb0L8sl7xTwpc9oyn2QDSgcEb1nIjCvWtOti5eRFQKn4btFpd2z2UIWaAcO+MH
	 Hd5lDx0uw1WmfcLx2j5m4i14bGHqG20W/BNflcrD/NoqgbzkscvxzKPx+HWVVW20jntE8
	 qzKcgenqMVoVrfczAJnWBygV+rv8n4gI2xrNdGhuj1j+6Ahvw2Lp0q57w9xMgaMtgdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797975582;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=E5LyynNKfMzXbIzkp66QLe8JEFPLugVK8rarOacEy18=;
	b=Qfd/egi+WoJNBoPMcl7Y4Aw3OAZyLj2jYoC/arwhnSOiieIPeXUFss+UNhmFhAoXgprp
	 N42p+lrco7oez3v3UeyzsJrRJGVL6GjZjwc5OjEgYBuqz2q1SHtPeb/4Vch8AxYdihB9Q
	 zMIC9dn9afY1lc2F2wWfJNfcMCTImvSqdjDqHRVYT2gx7zVS3ihVvfzpymBIMm5TjS7Ja
	 PasmzexKN6AR9tq4vnpXnzKEDLRCR0kxLBwdl1tBPuQivJHkhHAIPG2O30S3poyfJXMm4
	 hVuTvL6A6OIgS+jcmwTTIjM1jiubvoydgzOLkyNXsui2NA9sQXMuzQ2bbC1BLWamWXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DmI7sLmf;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B812C606A31A
	for <oe-kbuild@lists.linux.dev>; Tue, 22 Dec 2026 21:39:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B812C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DmI7sLmf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797975582; x=1829511582;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=E5LyynNKfMzXbIzkp66QLe8JEFPLugVK8rarOacEy18=;
  b=DmI7sLmf7gWjHlOqOujVBpO/T7l8AB45ya4cYzo9/6NBG94IacRQ6p+K
   IgBJ30RqB2rPAaVrkWFojGxywUfqUxL8qkI2VEkWAA9Q9tElyLTuFBn54
   MgJx3lCbuYo6g5+GDpPDOUEPGMPJkj+U2QMLi0jS1jdNjTbvRuPdD52Oh
   vv1bTdYL0dKOIX5jthdtb0T5kONensv51AXdYVuZk+QI/9MK/u6kKH1Dm
   C3sTIHNeizETVBGylsoRCn6OExwTYmYA5wnwOmiO4DuXCazqwHx/nhPiu
   uoTV4X9Ms252dM4BZZs7wp6GyDUOPsaYJoQWk2leIvNCWoCMesdNsQcZV
   A==;
X-CSE-ConnectionGUID: CtgcKSlXTGS//n0EuaMSRA==
X-CSE-MsgGUID: QJjqExvySwSbIXh6bDmjww==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7026523"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="7026523"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 13:39:41 -0800
X-CSE-ConnectionGUID: NBTPa4RGTfe3KKNMV+gvQg==
X-CSE-MsgGUID: 9jSUiTlNTwurCMvzS8cOAg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="20797208"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 22 Dec 2026 13:39:40 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xg7a5-0000000012p-3wTS;
	Tue, 22 Dec 2026 21:39:37 +0000
Date: Tue, 22 Dec 2026 22:38:55 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH 4/4] arm64: dts: rockchip: Add YourLand CodeBook
Message-ID: <20261222222814.xoTI6HsA-lkp@intel.com>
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
In-Reply-To: <20261216135757.2179563-5-weihong.guan@gmail.com>
References: <20261216135757.2179563-5-weihong.guan@gmail.com>
TO: Weihong Guan <weihong.guan@gmail.com>
TO: Heiko Stuebner <heiko@sntech.de>
TO: Rob Herring <robh@kernel.org>
TO: Krzysztof Kozlowski <krzk@kernel.org>
TO: Conor Dooley <conor+dt@kernel.org>
CC: Marcel Holtmann <marcel@holtmann.org>
CC: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
CC: Linus Walleij <linusw@kernel.org>
CC: Hugo Osvaldo Barrera <hugo@whynothugo.nl>
CC: Zhang Yinkui <yinkui.zhang@nanocode.cn>
CC: devicetree@vger.kernel.org
CC: linux-arm-kernel@lists.infradead.org
CC: linux-rockchip@lists.infradead.org
CC: linux-bluetooth@vger.kernel.org
CC: linux-kernel@vger.kernel.org
CC: Weihong Guan <weihong.guan@gmail.com>

Hi Weihong,

kernel test robot noticed the following build warnings:

[auto build test WARNING on b26739a0015c6bf48c488be6965c86b4ae0e95b9]

url:    https://github.com/intel-lab-lkp/linux/commits/Weihong-Guan/dt-bindings-vendor-prefixes-Add-YourLand/20261216-135754
base:   b26739a0015c6bf48c488be6965c86b4ae0e95b9
patch link:    https://lore.kernel.org/r/20261216135757.2179563-5-weihong.guan%40gmail.com
patch subject: [PATCH 4/4] arm64: dts: rockchip: Add YourLand CodeBook
:::::: branch date: 6 days ago
:::::: commit date: 6 days ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261222/20261222222814.xoTI6HsA-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261222/20261222222814.xoTI6HsA-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261222222814.xoTI6HsA-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
>> arch/arm64/boot/dts/rockchip/rk3588-yourland-codebook.dtb: vop@fdd90000 (rockchip,rk3588-vop): 'reset-names', 'resets' do not match any of the regexes: '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/display/rockchip/rockchip-vop2.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-yourland-codebook.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names:0: 'pclk_ddr_mon' was expected
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-yourland-codebook.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clock-names: ['pclk_ddr_mon_ch0', 'pclk_ddr_mon_ch1', 'pclk_ddr_mon_ch2', 'pclk_ddr_mon_ch3'] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml
>> arch/arm64/boot/dts/rockchip/rk3588-yourland-codebook.dtb: dfi@fe060000 (rockchip,rk3588-dfi): clocks: [[33, 726], [33, 727], [33, 728], [33, 729]] is too long
   	from schema $id: http://devicetree.org/schemas/devfreq/event/rockchip,dfi.yaml

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

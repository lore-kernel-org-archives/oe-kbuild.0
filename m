Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797699876;
	b=rGpsWwAiqita8t9tQjdecxmOXEcOkbav65mo+Vz9zMjuxXoFJeshGsrfQgN+Fg2Dx9KM
	 5DJDvVUkS3BvV1/g9m0LggzpK/Yp4DOiPdd3tJHGCrsVw6eux0T6fbdZXWAPCecIU8wW1
	 Iho3O4I8uGzCSLNn1YM1hrVVA4rYMbxbGasluOUzEYttxZmw7lGnl0pauQhnRn8T2NqNT
	 DfGqkJmG6FbNZKXRZK77PXvzjuDnBn6SbjiyXlcLeg9YMLlqVRKAlUIFKMCCdXAhimGzy
	 m3bZUFd1WijN6tWbc5DKy2d98sbZvAq2tqKiBWqbijC1txR53WYI9mDMD8PTIea+gWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797699876;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=yjqW74UuVpbAu2RP711B/GZV+9UVpUAQy2XcRtXMJPM=;
	b=0jJ+6cGt5lMhrqvHdUZu+zRQV35+r0peRZHx38mHVPai6GO3+8bCaYErRYq6zEN87T5B
	 hfkLlbzjYX62jxD7vzEIukV9meuZGDsNoyoWlmuB+tH6WOg3S9HwRMLW6kQ/bSrXwBjUq
	 hb0n4XKYIWT7a2IJeSxwXCYnIudKf/QcEJ5GKL5TeXsLZeS5PXE+9hVos6I0zw4rI1ROX
	 TleGKEOE4dYYus8oVQErqIomsGE4pjZlDQhyph76Zw0l7z/u/he/MT2fYVWVYiGrJ5xY7
	 87orp6vIdZif+RFKeR4916JAQq3UjNIOSl8a72b7f2oEPPtYtapuosEkndU72PZ6y4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="KE/5cKAC";
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7866C606A32F
	for <oe-kbuild@lists.linux.dev>; Sat, 19 Dec 2026 17:04:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7866C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KE/5cKAC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797699875; x=1829235875;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=yjqW74UuVpbAu2RP711B/GZV+9UVpUAQy2XcRtXMJPM=;
  b=KE/5cKACF8/88oPcjSuj88OQmSUyUKdOzuZb0+wjXeRDDb+49IW8aVIx
   lEbJZOQbKRD6rnxJiRM6T9m/apDBLaypwfK0wnYhcNz34hzVRAbpx81ld
   J07CBPi9ThCpW152wKoucC/0azD9sKlkmt5/+5gDOvnPE2+iiNca1RAzJ
   lSS9uNGhi0R7KBukPvfjjpYuSh+32JaTdbNWogH+8dArB8YXpm1IZ6qIH
   DTnTPmAH55VHxu3hfza+nA36PA00FnHcKvC3lV08AmAo6Ae3hXxX9FdKl
   nVzdraaP5ezbeILnnf2qdj6zMq353V5rXFOB4lCbw6+bFSy3C2I18DbdB
   Q==;
X-CSE-ConnectionGUID: KxlRluk3Q/2beYBKY0rzDQ==
X-CSE-MsgGUID: v3dEXq11QL2yk7fVMi10Ug==
X-IronPort-AV: E=McAfee;i="6800,10657,12001"; a="6847503"
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="6847503"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 19 Dec 2026 09:04:34 -0800
X-CSE-ConnectionGUID: nN0bAHS2T5SfmV2nqDa1+A==
X-CSE-MsgGUID: j271AKhQQeK4YmC0lhDMtQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="18483169"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa001.jf.intel.com with ESMTP; 19 Dec 2026 09:04:33 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xexrC-0000000050T-2mGN;
	Sat, 19 Dec 2026 17:04:30 +0000
Date: Sat, 19 Dec 2026 18:04:08 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH 4/4] arm64: dts: rockchip: Add YourLand CodeBook
Message-ID: <20261219180302.Ub2M2BOG-lkp@intel.com>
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
:::::: branch date: 3 days ago
:::::: commit date: 3 days ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261219/20261219180302.Ub2M2BOG-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261219/20261219180302.Ub2M2BOG-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261219180302.Ub2M2BOG-lkp@intel.com/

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

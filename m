Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797764765;
	b=s1CYxZVn3hoJJO7qmc4oMPdtTguy5LYwEc+YO6tvsbnXkiSMAwhDgGCIU9bzsyQw6p6r
	 uelNJfMeXkVULKLbiWQew+GKvh9zCkuza4MPFR/MkgYuAb1mbT7f8bluJ9Xy/QpkAcNvs
	 USqI8Dh4tmcI73mVNfwoo+MX5y5xDYdGBmLifYXZm6FUldC00mkD1d6twUhrEWgzuC3fd
	 00FuNM6C6+eL/DMBf1uRPvQhYIEExfGHNHzANNItlcSXtsPpWvRN+PFK32Hm2vyrnCdrc
	 AEFfiropo+5A6wfMemoAyJ4y/dUQIzcIKtLUoeVpLo4fSmSJzI1iZAZ4WNDjWXh9qWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797764765;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=lQO6aqVBsUMiKOJNy9DVrU0dHt9W8NpKEJnchQGZRXw=;
	b=CnzJ8E0FzfZFL6vl3oB/LpERrHIlp/vXCd3EvtIDOb9gN1mM4mr1C4ptT7tFx7p73J8e
	 D4wHzkbN4dSn1+g9azOYr/Bt+02DGAJpKlnLPj5mFRKF3wEYwQyJho7VPc7hnxlknO41I
	 Qm/7ybT/8ZzakbRLnFHBOdDW9Gu4pkM8PZb3Iq5qrnQZNNGitopkeSCjaRpsR4aQve09B
	 FTTIIoQNrVAkxJPT9yDfBWtJA+Lha/W7ADcI52gQukRSckNDq6GpF5aKvwPFruP4ntVOP
	 ngxJjcXgWpwU+yfGINrLei2f90tG2hfn49QXDnDhF+uCvIxfjsjY/IMMthMO4yPkMJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=e+xneMr8;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7874606A31A
	for <oe-kbuild@lists.linux.dev>; Sun, 20 Dec 2026 11:06:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7874606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=e+xneMr8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797764765; x=1829300765;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=lQO6aqVBsUMiKOJNy9DVrU0dHt9W8NpKEJnchQGZRXw=;
  b=e+xneMr829qwbcVuTsEmXmW70DY1ClkT1xa4HJunoi4r7mxhUgLZEGLR
   W6FBN2dCf4bYEhSEz80zLyj8KKkqL8i0TDipgk1aBIfhJlTDjwFcBRNpb
   M/+wtkI+fXlXfvC//oD9iPS4wc+Vz/cz1uvU//A11/sdtwuZ7sisWlP7T
   ZOXlC7+vIMnzYibDgojh15D7bbOiiztgWO9r+V4THFoBf4r3UvOqXJMlp
   HGD9Y9c6G93rApBVZ463WrszlRpCrMrvQA4s1zbz1WuRSfAQn3bt51soq
   wKEi/YwcXA56+xEUsjThxj8YpwsKX5exN1zfV/f3P2siu2P+aR6A9RizV
   A==;
X-CSE-ConnectionGUID: z9vjutEHR92+hmW5RLNsBw==
X-CSE-MsgGUID: wwjR7odeShWt6OXA9ulnzQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12001"; a="6786586"
X-IronPort-AV: E=Sophos;i="6.29,116,1794902400"; 
   d="scan'208";a="6786586"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 03:06:04 -0800
X-CSE-ConnectionGUID: pI7/g5+UT9ePNw5+FkQR8g==
X-CSE-MsgGUID: DQ3C0PZcTRqunpv7PM4F6Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,116,1794902400"; 
   d="scan'208";a="18340579"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa003.jf.intel.com with ESMTP; 20 Dec 2026 03:06:03 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfEjo-0000000004x-4Abg;
	Sun, 20 Dec 2026 11:06:00 +0000
Date: Sun, 20 Dec 2026 12:05:01 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH 4/4] arm64: dts: rockchip: Add YourLand CodeBook
Message-ID: <20261220120116.A4z5pYfI-lkp@intel.com>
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
:::::: branch date: 4 days ago
:::::: commit date: 4 days ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261220/20261220120116.A4z5pYfI-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261220/20261220120116.A4z5pYfI-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261220120116.A4z5pYfI-lkp@intel.com/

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

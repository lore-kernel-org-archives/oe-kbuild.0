Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831275;
	b=FCZyghEiGKhCkzs9X6B5tQ/ocNNoqyU8lxEWxg9cvoMwmFE5KZTpcbS+f0S8wPymB0I8
	 fM2B6J0Jd6/yqI7nFD8Hsog16Pq2YKMgJe57TES/LyM+WwzXaWceVynQMSYmHIjdBcvmG
	 KBfvjanNhVkqtBHq8P8Uhko2Tl3K5mlrPUak25yTNwfOGOqipMIpdvVmVW62N71bFhE9a
	 ts4zJj5ZAnjH0CAIL2PR7Af7sQnvlfY0HFc4pPjZhEP0OvvI5KozZI9yAL49VULIJLLvV
	 1JLOzloXjsxONDAba+uclAaM8ffKQbfwIDs4kOd5/UBmXhSmuEnza+5KFziyy+iOtSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831275;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=ztJ+lnanqVuQmOBsyJJeSE63hIBLgfn09Cu4rKWq+ak=;
	b=bTxciERwRz1sP4NjD9K9jen4CN1AkOLoOwpX0T1APKfA5cGBT4/lSZsWJ5NsduVVjeAH
	 FH2YBzq7kfghGwT3nfQypXnq2XGpVxvsWr0cVnnF7eZAGV51H4yB9VGYFa9S9n0NwvC/5
	 FqhnevZ6bsSYj+mWXwUmUDYomi4c1IQyGHJv9ryhNtR0iCc/qOwQDBTgMRmPAIkOKHl2O
	 QidwHe27/KP3kYQpL+aG5aG4LWCrEp0rsiISvEOqt8gMGNmyZYxNz4zqY1LaHkRx4Zr3L
	 zAM1v/LclKSFx5OPY5z2BHqTuXvd0Tql9CyGA7OBuoXd9NA5/QmgN6nWGHGArZiH0BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YcFXyJFH;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12A1D606A32F
	for <oe-kbuild@lists.linux.dev>; Wed,  9 Dec 2026 15:47:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12A1D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YcFXyJFH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796831275; x=1828367275;
  h=date:from:to:cc:subject:message-id;
  bh=ztJ+lnanqVuQmOBsyJJeSE63hIBLgfn09Cu4rKWq+ak=;
  b=YcFXyJFHs5duFpolYdraO5XtShlB7DlbxoyTebsypQPCWdDvJX0sItYB
   j+cxljBUoj6jfK9mcv9SVjK9trCdlai7htaIxHmuD3aRJZsEO5BM+yVnO
   ca31v6/7P3oYIerlt1VMLF0XMfcl7vfsh8M+GKjeK5YY7ut86mrMIDN8g
   23CxX60nHdalZEjoyaHLSZvboMtZX9fp41bjN62TsLSOy7F65wtJkwczQ
   ZMBtB7i7ykgeZrbLXFWqDDu7A8e58iDJuhowQ/spTk8fdBMJEMBE7HCDu
   Xbpu1kEoW33VNn0ctkNasuIy5TAG9qBCz5ZOLFiZtLrRiIwAgRyMaGIID
   g==;
X-CSE-ConnectionGUID: y09tO2OHRvCg6GFT+sj/oA==
X-CSE-MsgGUID: WzO7Bc0xQY6eeNH77/LfXQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5730136"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5730136"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 07:47:54 -0800
X-CSE-ConnectionGUID: XF8X6BV/SPKnn7IP3L+scg==
X-CSE-MsgGUID: iacu5Fl4S/+s2UaXm87M/A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15449516"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa009.fm.intel.com with ESMTP; 09 Dec 2026 07:47:53 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbJtW-000000001HL-3m6z;
	Wed, 09 Dec 2026 15:47:50 +0000
Date: Wed, 09 Dec 2026 16:47:20 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [rockchip:v7.5-armsoc/dts64 112/138]
 arch/arm64/boot/dts/rockchip/rk3308-bpi-p2-pro.dtb: /tsadc@ff1f0000: failed
 to match any schema with compatible: ['rockchip,rk3308-tsadc']
Message-ID: <20261209163806.cbGOLcKp-lkp@intel.com>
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
TO: Christopher Hoover <ch@murgatroid.com>
CC: Heiko Stuebner <heiko@sntech.de>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/mmind/linux-rockchip.git v7.5-armsoc/dts64
head:   3130811628a9e030116ea98c9802da48f3a0ba19
commit: 4d773982cf9916686988660cefbceb8dd36f6b02 [112/138] arm64: dts: rockchip: Add TSADC and thermal zones to rk3308
:::::: branch date: 18 hours ago
:::::: commit date: 2 days ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261209/20261209163806.cbGOLcKp-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261209/20261209163806.cbGOLcKp-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261209163806.cbGOLcKp-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
>> arch/arm64/boot/dts/rockchip/rk3308-bpi-p2-pro.dtb: /tsadc@ff1f0000: failed to match any schema with compatible: ['rockchip,rk3308-tsadc']
--
>> arch/arm64/boot/dts/rockchip/rk3308-evb.dtb: /tsadc@ff1f0000: failed to match any schema with compatible: ['rockchip,rk3308-tsadc']
--
>> arch/arm64/boot/dts/rockchip/rk3308-roc-cc.dtb: /tsadc@ff1f0000: failed to match any schema with compatible: ['rockchip,rk3308-tsadc']
--
>> arch/arm64/boot/dts/rockchip/rk3308-rock-pi-s.dtb: /tsadc@ff1f0000: failed to match any schema with compatible: ['rockchip,rk3308-tsadc']
--
>> arch/arm64/boot/dts/rockchip/rk3308-rock-s0.dtb: /tsadc@ff1f0000: failed to match any schema with compatible: ['rockchip,rk3308-tsadc']
--
>> arch/arm64/boot/dts/rockchip/rk3308-sakurapi-rk3308b.dtb: /tsadc@ff1f0000: failed to match any schema with compatible: ['rockchip,rk3308-tsadc']
--
>> arch/arm64/boot/dts/rockchip/rk3308-unihiker-m10-v1.2.dtb: /tsadc@ff1f0000: failed to match any schema with compatible: ['rockchip,rk3308-tsadc']

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

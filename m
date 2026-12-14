Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214014;
	b=ZXOZr1Yi5/pOgNsQN1K7K7GbZXWCYXjl9wt4MwXKc13w60DcsmaUL0epuSqs+YnWUk2C
	 a8n9yW7/gZsec2L4hJJaQ/QOXG/kLc1dUAl4EevHVAWanVEMGVL1iS3M7WTM3P2zFwrBd
	 prlQlLKpB/tTqRvBC6XKkgMX6vNDloTBPopWxEFkkUO3epCTFhKxU6ca/RM08J8gEfSrH
	 007R0WrdFs9SYCC5DqOfL+yLC3DLkMWuHG/R80/i3xrOxwV3sA2lFeIxGjPoh8yyaQ+pM
	 zw7Pj36U6a8cWH3nigSXus3hj2AR95v997d6+OR/fkIJV1/B27DwNT7b7sYKolUXSzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214014;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=/bRIO6CyXQy4s2zoHtQMTfH+rbQ4L0nM2SH9Qvm4LsI=;
	b=hy0xfNBKrNZIZJHHd4LnGGi3zl6vUfF9O+ykCEA2MpSbos7aajADaPN88RIpDARb2jm7
	 q2o5rWlKdvtIjS++a8RNqt42zTNk71ERLLgUDOxwEJS/I9TwLRpBm8B9f6cgHkZzPreoV
	 Jdo7E108qzb6zmM/dxwis4iZzTmppDmNA8TVr5xO0kFR7wnRt8/EZm4wo6Y2sZmhkA3JZ
	 DcEkL/VuGWSybALfx/NJymTogXNSzzutwCxWFZsSPOhfxBRhrPAmH9EtksktgzvtpMm8e
	 E1EapkP0vKQEWGFc1WMDHllwDrCCh7ZrnqktZjyCwoUqDnzTCDQquzS3sYDwGHyZSfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SrCNWZzh;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58047606A31D
	for <oe-kbuild@lists.linux.dev>; Mon, 14 Dec 2026 02:06:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58047606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SrCNWZzh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797214013; x=1828750013;
  h=date:from:to:cc:subject:message-id;
  bh=V3BwY+3ZC3GtzOQU6npB92OsqKSiFsEwpiBVwRYCLH4=;
  b=SrCNWZzhAkinzbBOL46YMWG7IC3/AqLy/Whk8jUqAxmmZPahXLNgeOy2
   EaL7dGtOVzGJCjS3a0762R66L8GW2UYVD51koL8GJOPdqvNIKIMw/Kpks
   LNkwXto8O7BSMkQkrROqqqrtRBbMa1l+xwYNR7R6xZ9DhWLKNv61NarEa
   h0cloIJFYceM5ksPqrT/BUJLWazSop44sp68P7HHi0HKLSB8kamjCgpEO
   1zhgAH8VyGLxmHvBMrk0Y7wMZRG/2CUjAqxpZC9apwIskpc9NQIekkYXp
   jqn38UmEa2itP/6/NXT3aTK1kvtGc+o/3PFDpScnVCZXLF3NKvY8pISQh
   A==;
X-CSE-ConnectionGUID: tC5B6/m4QYiKwkOzWSUQrQ==
X-CSE-MsgGUID: 1X/T1XxLR524eAjOFkcqqg==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="556665"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="556665"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 18:06:52 -0800
X-CSE-ConnectionGUID: 4BR1jxKjQOqAEqN2DXiqwQ==
X-CSE-MsgGUID: KMDwYV4TS1u71yxxbkuMaw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16505104"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa002.jf.intel.com with ESMTP; 13 Dec 2026 18:06:51 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcvSj-000000002kH-1Hbs;
	Mon, 14 Dec 2026 02:06:49 +0000
Date: Mon, 14 Dec 2026 03:06:12 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [qcom:arm64-for-7.5 232/432]
 arch/arm64/boot/dts/qcom/lemans-sa8255p-ride.dtb: /soc@0/phy@8901000: failed
 to match any schema with compatible: ['qcom,sa8255p-dwmac-sgmii-phy']
Message-ID: <20261214025705.rQMwgXkt-lkp@intel.com>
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
TO: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
CC: Bjorn Andersson <andersson@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/qcom/linux arm64-for-7.5
head:   1f50819aee742e41d88a5fe7e4e3f87108e0eb40
commit: 88b58557a2661f7139b2f55351ef670ae68faa1c [232/432] arm64: dts: qcom: lemans-sa8255p: add ethernet nodes
:::::: branch date: 10 hours ago
:::::: commit date: 11 days ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261214/20261214025705.rQMwgXkt-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261214/20261214025705.rQMwgXkt-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261214025705.rQMwgXkt-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
   arch/arm64/boot/dts/qcom/lemans.dtsi:3532.28-3563.6: Warning (avoid_unnecessary_addr_size): /soc@0/display-subsystem@ae00000/dsi@ae94000: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
   arch/arm64/boot/dts/qcom/lemans.dtsi:3565.28-3596.6: Warning (avoid_unnecessary_addr_size): /soc@0/display-subsystem@ae00000/dsi@ae96000: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
>> arch/arm64/boot/dts/qcom/lemans-sa8255p-ride.dtb: /soc@0/phy@8901000: failed to match any schema with compatible: ['qcom,sa8255p-dwmac-sgmii-phy']
   arch/arm64/boot/dts/qcom/lemans-sa8255p-ride.dtb: /soc@0/phy@8902000: failed to match any schema with compatible: ['qcom,sa8255p-dwmac-sgmii-phy']

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

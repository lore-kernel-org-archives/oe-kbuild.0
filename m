Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798690853;
	b=AFqENQceWecFQKA6iafUoEx6bl1DetoCFnMBC67G783jVVnSS23SMzSTSItJazKBOZoB
	 5Qf8oegA2kPjC06c1IwlWuv7Lxy3mRsseYkqI2AhYGBpcLWJVcvSmg3+C77+U3kbaYCcU
	 bXPMnt3rozSkZtvnLJdsj1fl9JlgEe6jT3WFXAlghiQ4j73DTGocTMcoCsnFBw+zrLriU
	 Q93khXNVqrWEJbLL5Pxt8pQ8WQW6+t6MjvJz2LjfHw9pnscR8sv9cNVGE+FgmgaueUIvX
	 XF9uenZzvUDTBNTuppliV+Q2I+v++UAAl/K6WLx7cCcI0k6fFF2GYYphc54kHD36coQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798690853;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=SXC0IdXYSQ/xszztR6Kt5TZNMRfDN5cpRUM1QWw6kbY=;
	b=W+8b+zLV/mkXhfT92nv3hjkqUMR3Wqe6ifCKwiq+k+a2NPsDomE+/M98ZuOVhAHgY6Y5
	 zApubZKzBOEhw7fSRrQVYbnNY8KZkcdMBHN+glW+qNqPISeIx+FZe4zUjlbYjvoOorQTL
	 T0RmN1Qia7stzZrJWJVoI38ow3GgqrVHS2b5Vfr1TcmRJX/OyP3yISS1QgzX24DsJf7jR
	 1jHZ6MaxIqRZkLmbSueZIwWPpd3dHUJVHR2lXNfvE2/GjNj8XAeUYFgZqDHdAuypssrL7
	 C2Vxg52nAq4j7KtWmAKp1SxFziO0Sl52LyjR37r9tlqNDcFPzBdTNI8y91pjEv8Hsgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ADL+kwIo;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB25F606A31F
	for <oe-kbuild@lists.linux.dev>; Thu, 31 Dec 2026 04:20:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB25F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ADL+kwIo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798690853; x=1830226853;
  h=date:from:to:cc:subject:message-id;
  bh=MqXQF5yffi8h20HSMaHi6D8UpM4vWoqlQQDvEdGvoZI=;
  b=ADL+kwIoRiDxYvLjtCXFi9bQs6xR7RZiwDeAx6+I016noJJ34sPeoZQ0
   rJelOg4oOphqYIhgwq1jeJP/WUoSN0V1qYd8dMCf5dHyg4xsRieTP37QL
   ADCJHDnl8Tmgz1UDcpQ4z9DHbRm09zqqX9h2eYjKuEDY0QvBbZmSvDSI3
   bqTFgfnyGu5SZfUNlr6/Uykl8tysiSGVyEo6zM4iKl+A80MWguKUJGR5B
   7+MmoGNYTrCYUCb2vNd7wVASYy5/Mn6dyqTCxkH8D4LeW1TwaJRduF5pB
   TITafs3LveT7OPlaInlCFtv0i+vCemMh38BoMeqWLJOVAfcnr7H8lTDCC
   g==;
X-CSE-ConnectionGUID: VzdEC5FmTjmP4Zqj4F1tHQ==
X-CSE-MsgGUID: TZtZi+zwSw6lo902XsBLYw==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="1255478"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="1255478"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 20:20:52 -0800
X-CSE-ConnectionGUID: Lf572gGdSoq0HJ4OGrH8Jw==
X-CSE-MsgGUID: cFK8KTNYRgq2Qp+hZbN3wA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="20738048"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa008.fm.intel.com with ESMTP; 30 Dec 2026 20:20:51 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xj7ei-000000000GF-48xW;
	Thu, 31 Dec 2026 04:20:48 +0000
Date: Thu, 31 Dec 2026 05:20:38 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [krzk-github:b4/drm-msm-hdmi-eliza 12/23] ERROR: modpost:
 __ex_table+0x13e0 references non-executable section '__bug_table'
Message-ID: <20261231051011.LR6ggaCN-lkp@intel.com>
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
:::::: Manual check reason: "riscv arch toolchain issue"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: Krzysztof Kozlowski <krzk@kernel.org>

tree:   https://github.com/krzk/linux b4/drm-msm-hdmi-eliza
head:   ff4dd0326d1b2c3777b64ecc042586c621d73034
commit: fa7405f33312d5f4dda84d468a545300f2cae796 [12/23] drm/msm/hdmi: Add HDMI for Eliza SoC
:::::: branch date: 9 hours ago
:::::: commit date: 10 days ago
config: riscv-randconfig-2004-20261231 (https://download.01.org/0day-ci/archive/20261231/20261231051011.LR6ggaCN-lkp@intel.com/config)
compiler: riscv32-linux-gcc (GCC) 9.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261231/20261231051011.LR6ggaCN-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261231051011.LR6ggaCN-lkp@intel.com/

All errors (new ones prefixed by >>, old ones prefixed by <<):

   ERROR: modpost: __ex_table+0x1020 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x1024 (section: __ex_table) -> .LASF726 (section: .debug_str)
   ERROR: modpost: __ex_table+0x1024 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x102c (section: __ex_table) -> .LASF728 (section: .debug_str)
   ERROR: modpost: __ex_table+0x102c references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x1030 (section: __ex_table) -> .LASF730 (section: .debug_str)
   ERROR: modpost: __ex_table+0x1030 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x1038 (section: __ex_table) -> .LASF732 (section: .debug_str)
   ERROR: modpost: __ex_table+0x1038 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x103c (section: __ex_table) -> .LASF734 (section: .debug_str)
   ERROR: modpost: __ex_table+0x103c references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x1044 (section: __ex_table) -> .LASF736 (section: .debug_str)
   ERROR: modpost: __ex_table+0x1044 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x1048 (section: __ex_table) -> .LASF734 (section: .debug_str)
   ERROR: modpost: __ex_table+0x1048 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x1050 (section: __ex_table) -> .LASF739 (section: .debug_str)
   ERROR: modpost: __ex_table+0x1050 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x1054 (section: __ex_table) -> .LASF734 (section: .debug_str)
   ERROR: modpost: __ex_table+0x1054 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x10d4 (section: __ex_table) -> .LASF1549 (section: .debug_str)
   ERROR: modpost: __ex_table+0x10d4 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x10d8 (section: __ex_table) -> .LASF1551 (section: .debug_str)
   ERROR: modpost: __ex_table+0x10d8 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x10e0 (section: __ex_table) -> .LASF2518 (section: .debug_str)
   ERROR: modpost: __ex_table+0x10e0 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x10e4 (section: __ex_table) -> .LASF2239 (section: .debug_str)
   ERROR: modpost: __ex_table+0x10e4 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x10f8 (section: __ex_table) -> .LASF1614 (section: .debug_str)
   ERROR: modpost: __ex_table+0x10f8 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x10fc (section: __ex_table) -> .LASF1616 (section: .debug_str)
   ERROR: modpost: __ex_table+0x10fc references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x1104 (section: __ex_table) -> .LASF2383 (section: .debug_str)
   ERROR: modpost: __ex_table+0x1104 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x1108 (section: __ex_table) -> .LASF2385 (section: .debug_str)
   ERROR: modpost: __ex_table+0x1108 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x1110 (section: __ex_table) -> .LASF2387 (section: .debug_str)
   ERROR: modpost: __ex_table+0x1110 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x1114 (section: __ex_table) -> .LASF2389 (section: .debug_str)
   ERROR: modpost: __ex_table+0x1114 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x111c (section: __ex_table) -> .LASF1580 (section: .debug_str)
   ERROR: modpost: __ex_table+0x111c references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x1120 (section: __ex_table) -> .LASF1510 (section: .debug_str)
   ERROR: modpost: __ex_table+0x1120 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x1128 (section: __ex_table) -> .LASF1987 (section: .debug_str)
   ERROR: modpost: __ex_table+0x1128 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x112c (section: __ex_table) -> .LASF1989 (section: .debug_str)
   ERROR: modpost: __ex_table+0x112c references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x1134 (section: __ex_table) -> .LASF1991 (section: .debug_str)
   ERROR: modpost: __ex_table+0x1134 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x1138 (section: __ex_table) -> .LASF1667 (section: .debug_str)
   ERROR: modpost: __ex_table+0x1138 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x1140 (section: __ex_table) -> .LASF1994 (section: .debug_str)
   ERROR: modpost: __ex_table+0x1140 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x1144 (section: __ex_table) -> .LASF1667 (section: .debug_str)
   ERROR: modpost: __ex_table+0x1144 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x114c (section: __ex_table) -> .LASF1997 (section: .debug_str)
   ERROR: modpost: __ex_table+0x114c references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x1150 (section: __ex_table) -> .LASF1999 (section: .debug_str)
   ERROR: modpost: __ex_table+0x1150 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x1158 (section: __ex_table) -> .LASF2001 (section: .debug_str)
   ERROR: modpost: __ex_table+0x1158 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x115c (section: __ex_table) -> .LASF1678 (section: .debug_str)
   ERROR: modpost: __ex_table+0x115c references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x1164 (section: __ex_table) -> .LASF2004 (section: .debug_str)
   ERROR: modpost: __ex_table+0x1164 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x1168 (section: __ex_table) -> .LASF2006 (section: .debug_str)
   ERROR: modpost: __ex_table+0x1168 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x1170 (section: __ex_table) -> .LASF1828 (section: .debug_str)
   ERROR: modpost: __ex_table+0x1170 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x1174 (section: __ex_table) -> .LASF1830 (section: .debug_str)
   ERROR: modpost: __ex_table+0x1174 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x117c (section: __ex_table) -> .LASF1832 (section: .debug_str)
   ERROR: modpost: __ex_table+0x117c references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x1180 (section: __ex_table) -> .LASF1616 (section: .debug_str)
   ERROR: modpost: __ex_table+0x1180 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x1188 (section: __ex_table) -> .LASF1835 (section: .debug_str)
   ERROR: modpost: __ex_table+0x1188 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x118c (section: __ex_table) -> .LASF1616 (section: .debug_str)
   ERROR: modpost: __ex_table+0x118c references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x1194 (section: __ex_table) -> .LASF1838 (section: .debug_str)
   ERROR: modpost: __ex_table+0x1194 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x1198 (section: __ex_table) -> .LASF1616 (section: .debug_str)
   ERROR: modpost: __ex_table+0x1198 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x11a0 (section: __ex_table) -> .LASF1841 (section: .debug_str)
   ERROR: modpost: __ex_table+0x11a0 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x11a4 (section: __ex_table) -> .LASF1843 (section: .debug_str)
   ERROR: modpost: __ex_table+0x11a4 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x11ac (section: __ex_table) -> .LASF1845 (section: .debug_str)
   ERROR: modpost: __ex_table+0x11ac references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x11b0 (section: __ex_table) -> .LASF1625 (section: .debug_str)
   ERROR: modpost: __ex_table+0x11b0 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x11b8 (section: __ex_table) -> .LASF1848 (section: .debug_str)
   ERROR: modpost: __ex_table+0x11b8 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x11bc (section: __ex_table) -> .LASF1850 (section: .debug_str)
   ERROR: modpost: __ex_table+0x11bc references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x1368 (section: __ex_table) -> .LASF743 (section: .debug_str)
   ERROR: modpost: __ex_table+0x1368 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x136c (section: __ex_table) -> .LASF745 (section: .debug_str)
   ERROR: modpost: __ex_table+0x136c references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x13e0 (section: __ex_table) -> .L0  (section: __bug_table)
>> ERROR: modpost: __ex_table+0x13e0 references non-executable section '__bug_table'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x13ec (section: __ex_table) -> .LASF3601 (section: .debug_str)
   ERROR: modpost: __ex_table+0x13ec references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x1404 (section: __ex_table) -> .LASF1 (section: .debug_str)
   ERROR: modpost: __ex_table+0x1404 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x1410 (section: __ex_table) -> .LASF3 (section: .debug_str)
   ERROR: modpost: __ex_table+0x1410 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x141c (section: __ex_table) -> .LASF7 (section: .debug_str)
   ERROR: modpost: __ex_table+0x141c references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x1428 (section: __ex_table) -> .LASF10 (section: .debug_str)
   ERROR: modpost: __ex_table+0x1428 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x1434 (section: __ex_table) -> .LASF13 (section: .debug_str)
   ERROR: modpost: __ex_table+0x1434 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x1440 (section: __ex_table) -> .LASF16 (section: .debug_str)
   ERROR: modpost: __ex_table+0x1440 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x144c (section: __ex_table) -> .LASF19 (section: .debug_str)
   ERROR: modpost: __ex_table+0x144c references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x1458 (section: __ex_table) -> .LASF22 (section: .debug_str)
   ERROR: modpost: __ex_table+0x1458 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x1464 (section: __ex_table) -> .LASF25 (section: .debug_str)
   ERROR: modpost: __ex_table+0x1464 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x1470 (section: __ex_table) -> .LASF28 (section: .debug_str)
   ERROR: modpost: __ex_table+0x1470 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x147c (section: __ex_table) -> .LASF31 (section: .debug_str)
   ERROR: modpost: __ex_table+0x147c references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x1488 (section: __ex_table) -> .LASF34 (section: .debug_str)
   ERROR: modpost: __ex_table+0x1488 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x1494 (section: __ex_table) -> .LASF37 (section: .debug_str)
   ERROR: modpost: __ex_table+0x1494 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x14a0 (section: __ex_table) -> .LASF40 (section: .debug_str)
   ERROR: modpost: __ex_table+0x14a0 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x14ac (section: __ex_table) -> .LASF43 (section: .debug_str)
   ERROR: modpost: __ex_table+0x14ac references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x14b0 (section: __ex_table) -> .LASF45 (section: .debug_str)
   ERROR: modpost: __ex_table+0x14b0 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x14b8 (section: __ex_table) -> .LASF47 (section: .debug_str)
   ERROR: modpost: __ex_table+0x14b8 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x14bc (section: __ex_table) -> .LASF45 (section: .debug_str)
   ERROR: modpost: __ex_table+0x14bc references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x14c4 (section: __ex_table) -> .LASF50 (section: .debug_str)
   ERROR: modpost: __ex_table+0x14c4 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x14c8 (section: __ex_table) -> .LASF45 (section: .debug_str)
   ERROR: modpost: __ex_table+0x14c8 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x14d0 (section: __ex_table) -> .LASF176 (section: .debug_str)
   ERROR: modpost: __ex_table+0x14d0 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x14d4 (section: __ex_table) -> .LASF175 (section: .debug_str)
   ERROR: modpost: __ex_table+0x14d4 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x14dc (section: __ex_table) -> .LASF179 (section: .debug_str)
   ERROR: modpost: __ex_table+0x14dc references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: 0x14e0 (section: __ex_table) -> .LASF181 (section: .debug_str)
   ERROR: modpost: __ex_table+0x14e0 references non-executable section '.debug_str'
   WARNING: modpost: vmlinux: section mismatch in reference: mdp4_platform_driver+0x14 (section: .data.rel) -> memblock_phys_alloc_range (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: nvme_driver+0x18 (section: .data.rel) -> crypto_authenc_module_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: aem_driver+0x14 (section: .data.rel) -> .LVL197 (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: pcmmio_driver+0x4 (section: .data.rel) -> .L0  (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: pcmmio_driver+0xc (section: .data.rel) -> .L0  (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: adl_pci7250_pci_driver+0x0 (section: .data.rel) -> .LBB1065 (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: adl_pci7250_pci_driver+0x4 (section: .data.rel) -> .LBB1012 (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: adl_pci7250_pci_driver+0x8 (section: .data.rel) -> .LBB949 (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: adl_pci7250_driver+0x4 (section: .data.rel) -> .LBB1065 (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: adl_pci7250_driver+0x14 (section: .data.rel) -> .LBB950 (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: adl_pci7x3x_pci_driver+0x0 (section: .data.rel) -> .L0  (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: dt3000_driver+0x14 (section: .data.rel) -> cred_init (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: cb_pcidas64_pci_driver+0x0 (section: .data.rel) -> .L0  (section: .init.text)
   WARNING: modpost: vmlinux: section mismatch in reference: iio_const_attr_oversampling_ratio_available+0x0 (section: .data.rel) -> .L0  (section: .init.text)

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

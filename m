Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797031226;
	b=m8aS7BWIjKN5Zb+zrV546Iy/HXWdur9rWgF2bdChzUq6/dbLQgzqdDVcVPnBLBVqqdWb
	 5BRsqcyMhwOOsZGlitofpzJeCLfy04qmUkjxYUrCzmmS0uG/t7ci2+v9y2drpOBDGGOjM
	 1YtgHD22xJ0pIJ8pkEpHg8K3Ms+KkHqq58M0sqK852d7VuBmfeYcfYmPLE6RfFQOSBGNv
	 7IIXtAUrUxp7KSxlVkoSfaBkw62s/lWByLoVun3EfUCU0D758kEnWXBFT+zuxlwXdQrUX
	 0dofJOozDopaTrIZuoVTDTN8iLZSO100a1WwOQZVu1Z1GmlEfgD3TZO/izfPAPesMrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797031226;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=ut9qo691oC8sbU7lOrOc7XKmgawAnGp6+mBGNjzAlbI=;
	b=rGP5Tu0Jgzs0Lib8LQf/zHrYLdQiYLto6xMR2CAIle9IUAEwb+ryz2651HaTkG2myC2e
	 q7DwoywPFgGN6j4yecwBoJ2sbnsi0ZYIxjdmj1QepdD0MQiSCX8t1Vc4XPYJBzdmK2EsW
	 hc1ONZk4JYLgPd4PrcwhTsBJOJCOcX9dVupruihfS8E724Yzyu/RxgVLRf9unnwpV4CVU
	 cKN97oS5RXveLTa8glqmTuMUX7aAlVDAt2Eujz9anwZPo7fDEI0ixms3dam7p7fQy8MzE
	 +FTB7illQbPRvA51FBheIPvPy4Yy0IielGrjN+00ittPAM3tqhc3hI/G9Bu0jWPiG3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Q6gSePLV;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 898CA606A325
	for <oe-kbuild@lists.linux.dev>; Fri, 11 Dec 2026 23:20:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 898CA606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Q6gSePLV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797031225; x=1828567225;
  h=date:from:to:cc:subject:message-id;
  bh=ut9qo691oC8sbU7lOrOc7XKmgawAnGp6+mBGNjzAlbI=;
  b=Q6gSePLVTLSV4GLYFXLN+p7d/IhJ23hJmmj1i6/jb4w1vhkUQ2qUWDp9
   5unr07jq2yvci7fLpWw34XaqzsRPzCeM8ymGmtLB612BfhE7arAgJ+9t5
   nBaGHlQ5CmKCqNfpzwAQMSxU0rRFjyRAiCZ7w8JIY1Rgc8swHNOpRu2xh
   4keVBHo7Cs2stEVfO71xG+x8z44v1LMVdZMCfW7iVHd2Lmeoc1i9BEIfb
   5XeQWc5kcmQAZhCMAZuy5zewvjIfRDBqf3VbdQ2vxuMI3OVN/D+70P/jk
   4317jrDByMaEBTKK/gHbURRczqAFnqdGH6wkDh6u9iEC+qATtWQyDbcXZ
   w==;
X-CSE-ConnectionGUID: jfuAWJiwRHOh8KSibhHwlg==
X-CSE-MsgGUID: dbgdyItlQPm03efcUan1xg==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5988159"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="5988159"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 15:20:25 -0800
X-CSE-ConnectionGUID: J4qlefgYR1OX4rU0FnjVWA==
X-CSE-MsgGUID: OiEOQAzmRrSgYCMTmFHp0g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="17632577"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 11 Dec 2026 15:20:24 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xc9uY-00000000227-04yP;
	Fri, 11 Dec 2026 23:20:22 +0000
Date: Sat, 12 Dec 2026 00:19:29 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [qcom:arm64-for-7.5 171/406]
 arch/arm64/boot/dts/qcom/glymur-sip-crd.dtb:
 /soc@0/clock-controller@15220000: failed to match any schema with compatible:
 ['qcom,glymur-av1ecc']
Message-ID: <20261212001526.WoWPUF49-lkp@intel.com>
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
TO: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
CC: Bjorn Andersson <andersson@kernel.org>
CC: Abel Vesa <abel.vesa@oss.qualcomm.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/qcom/linux arm64-for-7.5
head:   90a44fb36062b767370792952417b1bf5ba729dd
commit: 83402dd1d06a97eb2a377d65afee334c24a5a3d3 [171/406] arm64: dts: qcom: glymur: Add Glymur SiP CRD
:::::: branch date: 5 hours ago
:::::: commit date: 5 weeks ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261212/20261212001526.WoWPUF49-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261212/20261212001526.WoWPUF49-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261212001526.WoWPUF49-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
>> arch/arm64/boot/dts/qcom/glymur-sip-crd.dtb: /soc@0/clock-controller@15220000: failed to match any schema with compatible: ['qcom,glymur-av1ecc']

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

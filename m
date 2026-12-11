Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797025103;
	b=0GgaoDmcmHox95jIr+ho4gc/t/jm+H22pYVVznG90H/orFC0aA+pENMZh/1xHaBzyIsa
	 2k7+O8lKQ9gHasWGT9n0POX3rPeyqpuN+KYgy9edWrdhnJelk3n5lrgrFbXxBUpTojpJi
	 BRN3D2JvyrtGhED+62TKb9ug+ED0HPYFr3lsuJpdDWr8Af/9eAfBkWX2WK1XkLEY/t4Q+
	 D0gh1ufW0lSPTHyyH0nebCkUtcF+56s4VZB/K65vqunXdyZwNWrznZ2u2SHHDzSzQA5H7
	 /mWFd2fT8cQm9McwJXwbLPw6+IzoO8fdbuor++XXNqJNKytyI8WQ2qR3LoyMdgQmeoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797025103;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=ZngXVBJXgFPSErGKUvVWHa9kFAIDBnGI4//k26k/vx8=;
	b=nYRt9lRtVm0nnDW0Y9xXPbburcFHxAcixwfzsOtfJwTP8vw6VR+JjG3YA+2RJOyG2VLS
	 CbcpTqypN+3DKZVlwCKA9nL4g1mvNBg92j27c3qUcSySOqOU2TMhRe6U9lwKMNxMy9sZA
	 N4FSrqeFWnMfVYnHPypzJ0DdORJIH/Qy5sEOWFIai+6W/KCLQPGkSo5BkZZN2swxCklJI
	 uc2sz8Qbg05nCAZrOUD72tFG7LgB9wxCL41haRw2aFfWl/N0AClbacUva6KDve5sndxaJ
	 xd7rtmnfjs1eJOTHjLa24Sf0/17WHjHg9Gp3NulI3yfApfHj+jW6hHT2PMXIe7h8LcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lJZoiZSW;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DC7D606A31D
	for <oe-kbuild@lists.linux.dev>; Fri, 11 Dec 2026 21:38:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DC7D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lJZoiZSW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797025103; x=1828561103;
  h=date:from:to:cc:subject:message-id;
  bh=ZngXVBJXgFPSErGKUvVWHa9kFAIDBnGI4//k26k/vx8=;
  b=lJZoiZSWmYgi/qkaS14yaTjqwll9uqz5t42jZcbu1MSM7qsi1pJIn8Tl
   I5nKDEFgmbRk7fnFga0na1eMslMQ64SLTa1ZN+r62BuYPjcHicnMl5yld
   1+qi1+IpiTqTsytzrNiNovBkepuy7+X0GiIITWrWTdG0PYks4LbJNebR+
   b3fxt1mmrk1u6Y4LDolQX/1UqmCJ8gBtvUUOHMxEOiTOgmjrCqJm5yIPp
   SSnOtiAm1d7us9qS8c07a33mawtygOgv+0XuMHw4Fy+Zw04AYlmNTbgN1
   uKyVuoPSymFn4qFUaDkfTfwYwoF98/4vGzmek5RB2YXyCbQdRkgM2f1Jk
   g==;
X-CSE-ConnectionGUID: 7HsFcHDxTnCYXcINA2Dg2A==
X-CSE-MsgGUID: uO6PgaEbQYG5WgHXdlEsEw==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6034204"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="6034204"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 13:38:23 -0800
X-CSE-ConnectionGUID: U5No1jVlSpmaJVZnbbCNgA==
X-CSE-MsgGUID: sWiCa2yXTLGCaoCknrjJFw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="15934060"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa006.jf.intel.com with ESMTP; 11 Dec 2026 13:38:22 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xc8Jn-0000000020B-2reN;
	Fri, 11 Dec 2026 21:38:19 +0000
Date: Fri, 11 Dec 2026 22:37:40 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [qcom:arm64-for-7.5 194/406]
 arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dtb:
 /soc@0/geniqup@ac0000/i2c@a84000/embedded-controller@76: failed to match any
 schema with compatible: ['asus,zenbook-a16-ux3607oa-ec']
Message-ID: <20261211223240.YRwEYGiE-lkp@intel.com>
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
commit: 9947a8980a94319aa4546407b656eb588c9dfcd5 [194/406] arm64: dts: qcom: glymur-zenbook-a16: Add Embedded Controller
:::::: branch date: 3 hours ago
:::::: commit date: 4 weeks ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261211/20261211223240.YRwEYGiE-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261211/20261211223240.YRwEYGiE-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261211223240.YRwEYGiE-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
>> arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dtb: /soc@0/geniqup@ac0000/i2c@a84000/embedded-controller@76: failed to match any schema with compatible: ['asus,zenbook-a16-ux3607oa-ec']
   arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dtb: /soc@0/clock-controller@15220000: failed to match any schema with compatible: ['qcom,glymur-av1ecc']

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

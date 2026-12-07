Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796687287;
	b=zvxoW0eJqv2qBfPCBkI6gDAYwbNa+NedOVeqTCELrhfbF1ZnPtoUK42/sG+sc+7tBTl7
	 uxSXl3x10lEuHI8rAEsq+PKWS+kKKqkhDF+8E3NU9URfKFUokec3VA9w5uDCamCNOoDOT
	 xgvzErSG9ptoSJlwyRCt2Ia/WDlxduhMN6pQT4sgu6BnX4brm9bIJxd82kZFuD58kr/br
	 g2RQrk/qNj1xGPu6qUO9fv3GjPCMPRsTCXhRe/z7TIZCjawb5z6p9bc85KOLf6ig5Rsq5
	 hsO0rZ6Z6juPI4Jo+4UoPTR7pakauiaUzEIl8mfJFqpWmWZu3jtQUCsmvNkvAjREfHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796687287;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=UMk2r2RuFKegTVbVHUck0PD6/4bWfBepoiLjzP09jG8=;
	b=chfOJVYCyuhnLp0PcFaKFh3tHZg9QOB5V974YqNKmIUDrgeSkX4qxs3qkzXuNCJmnUkE
	 8i/dq+IGdQpgE7TaY/wIH0uFClarXgFxAwyNqF9GlDSAnrkP5WEKG2ISNwa+kGlaG8pMT
	 CrIvOWzkeo8fx08ktBYYyr3O+R6vCfN3E5t2xZsOPMKZThoDipEheH5yL+QbyI7H62Qpa
	 O+yJouAa97LlnMEwlh7DIv0LbaPkBkxlZOfSMIcUL/rt4EaarnljTiIu5m82/Fli0p0ZO
	 SvoRb52O7O5m5lUlblnuJL4/EU18OtQq9ASR+bpnzy642lknzqyMc0hfaY6B88QPg7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CeN9x7oT;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D950606A31D
	for <oe-kbuild@lists.linux.dev>; Mon,  7 Dec 2026 23:48:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D950606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CeN9x7oT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796687283; x=1828223283;
  h=date:from:to:cc:subject:message-id;
  bh=cMhlXviJce2iog3OLH5JlQeJNKVjUaL3Sl1HZ2/OXSY=;
  b=CeN9x7oTOI6K2O+kpEESGOPHhRMlUP9MGNjHRFAhqR64val/pb6ruJ8/
   6ComGrQHAbNHKTe5+ql9lmOo8/2T1gW5WIS749s/+r7ekNmyos+YQshjh
   ZuwHL4tzxwTdn4L+gSjczKJkuznV9G0FzZTM+qARbeup7xXY3aQUPYsY2
   0FWQUhg9wpMj8U/ZU1Pok/uzvitAjihl3xoAy/R4i4oj0ujXlBO5Mptqu
   YY2N3+jFKlI/3KZ7mENG9RPGMON1lfTuEtnzAcUK9n17EGMLY5cp2m7Gh
   owRNdYGvnVRh1fEMBqH7pQx3bE2ybAwAOllGUcLQHgJngwvsOI6vGFJVh
   g==;
X-CSE-ConnectionGUID: DWsjuSWCSjSaWRXYAWPcig==
X-CSE-MsgGUID: Yol0uEJ6QayXQh7HYLuPoQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="56062"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="56062"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 15:48:02 -0800
X-CSE-ConnectionGUID: PWaDGI1GT2SnjnLjftEC0A==
X-CSE-MsgGUID: D4R3oL90QUKUZvuAvYT2yQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14848526"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa002.jf.intel.com with ESMTP; 07 Dec 2026 15:48:01 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaiR4-000000005hQ-1tvT;
	Mon, 07 Dec 2026 23:47:58 +0000
Date: Tue, 08 Dec 2026 00:47:03 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [qcom:arm64-for-7.5 194/374]
 arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dtb:
 /soc@0/geniqup@ac0000/i2c@a84000/embedded-controller@76: failed to match any
 schema with compatible: ['asus,zenbook-a16-ux3607oa-ec']
Message-ID: <20261208003658.rScauh9O-lkp@intel.com>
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
head:   a7d4ee57906286476f45b136e247df4d2e60f071
commit: 9947a8980a94319aa4546407b656eb588c9dfcd5 [194/374] arm64: dts: qcom: glymur-zenbook-a16: Add Embedded Controller
:::::: branch date: 74 minutes ago
:::::: commit date: 3 weeks ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261208/20261208003658.rScauh9O-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261208/20261208003658.rScauh9O-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261208003658.rScauh9O-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
>> arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dtb: /soc@0/geniqup@ac0000/i2c@a84000/embedded-controller@76: failed to match any schema with compatible: ['asus,zenbook-a16-ux3607oa-ec']
   arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dtb: /soc@0/clock-controller@15220000: failed to match any schema with compatible: ['qcom,glymur-av1ecc']

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

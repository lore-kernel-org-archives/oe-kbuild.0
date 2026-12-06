Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556599;
	b=EcXZJjqkry2MeO1j70eXbeKIGg6+0QcKLUM8I6HteVTvtFl+FgJwICMq12cI3btExixI
	 /n1Kho9l+7ePOaZ0qmBB+ONSfg6HF8h7/Hb3+p1EY3DpwrVoISvzv4fJKASuFKgEm8wvu
	 y+3O6Gk2YKRLen5UXgVZ8Y+ISdU87bvRHzIX6m3Ikfhr7RzOp5PG9F9+NcoO71XZRIcwZ
	 vzVxgpCL1J0DJ6sbrAm3FEIJPHZoWIZ5W45nqzto4SoRwcDKiQkw3MD78rdRFvKLJWxkd
	 jZ0hqDZO5NUA+5U8UyvwNH2Qhj1W284xdxe7/9ydvyof2rnpGa0KRJVwjy0h9O7in2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556599;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=n9PMV9CtSAtSq3mI23HyCvGMT/yBnaWs9AiSBaY3hHc=;
	b=WsPX3PNhDWX9CmWkWyW2Z1aD47zVlhb3qoxuG+nZrDTsGg818zSI62LOW6sQ1rOz/y6Y
	 6nqX/i4EOVY26coMEA0VFP1s3uBmbtk4AVjXmmisL7muH5sqDiT+zy6oapkmteO7QMmEY
	 C9dS6jYjMyXYy8PVIr4D9g4sYb/ASMKlyZa0L7k7EW+5reftjMrLqspea+8pBjmKmD6z+
	 IPCB2Cqp4+/2Tbp1jtUdTMYelSmkGymELYSipbhfMgkhUupFVMct40NY61M0PgzHlx6H2
	 6/zf450uZ1JtrmXJvnPk0J9+Ps5yJsnSZ6/3RAn95Af191iXRMq/gacV4KaV7cSK3pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LQY+mJyW;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9420606A330
	for <oe-kbuild@lists.linux.dev>; Sun,  6 Dec 2026 11:29:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9420606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LQY+mJyW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556599; x=1828092599;
  h=date:from:to:cc:subject:message-id;
  bh=n9PMV9CtSAtSq3mI23HyCvGMT/yBnaWs9AiSBaY3hHc=;
  b=LQY+mJyW8IueXrLJqJymFRe1bFyixQ/bVXcVCSKkdJPJnZTFyqsm9P6H
   idnOGx+lyn2iKX1gQaGRv1eKiBUXKoa6Ua0KMszhdtDH7+uNbnL6mHo0c
   dklL25i+wYPN5sj6SGdAxVw2Z/1n+2Z7JLKwlwuwoUkJBCHRVOaWCD3Ht
   +4l03jU7z9MDzr48egjj8eeOi68f2A8M1YbnT6mp3CsXaBfimQH3TcaTN
   088gaJwuGHQKSxSA/tVEclTTW0kmaC2UV2/7JwgI+kkOJHsfls//1jJsM
   PjbQSS0vxp1f4aJppldp1QGIt90K7KwMmFj4Fc948iS05D2eAee4rMZqn
   Q==;
X-CSE-ConnectionGUID: 0HodeUWIR72yJInYvJ11JQ==
X-CSE-MsgGUID: l12of7F1SEOevn3TIP4PIw==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5393354"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5393354"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:29:58 -0800
X-CSE-ConnectionGUID: LAuyBqf/Q02OPAa6Fbz9ew==
X-CSE-MsgGUID: Hx/H6RAZT5uXe4J7DZmbcA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14266606"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 06 Dec 2026 03:29:57 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaARH-000000004zX-03YE;
	Sun, 06 Dec 2026 11:29:55 +0000
Date: Sun, 06 Dec 2026 12:29:33 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [qcom:arm64-for-7.5 245/363]
 arch/arm64/boot/dts/qcom/kaanapali-mtp-camera-s5kjn5.dtb: /soc@0/isp@900b000:
 failed to match any schema with compatible: ['qcom,kaanapali-camss']
Message-ID: <20261206005237.RD51oCi4-lkp@intel.com>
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
TO: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
CC: Bjorn Andersson <andersson@kernel.org>
CC: "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>
CC: Abel Vesa <abel.vesa@oss.qualcomm.com>
CC: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
CC: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/qcom/linux arm64-for-7.5
head:   286c11fc35dcd121fed499cbab4ca5f0dbc9f35d
commit: 807dfb950e3e4f447b7e75db8afaea8c20580e34 [245/363] arm64: dts: qcom: kaanapali-mtp-camera-s5kjn5: Add DT overlay
:::::: branch date: 25 hours ago
:::::: commit date: 3 days ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261206/20261206005237.RD51oCi4-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261206/20261206005237.RD51oCi4-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261206005237.RD51oCi4-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
>> arch/arm64/boot/dts/qcom/kaanapali-mtp-camera-s5kjn5.dtb: /soc@0/isp@900b000: failed to match any schema with compatible: ['qcom,kaanapali-camss']
>> arch/arm64/boot/dts/qcom/kaanapali-mtp-camera-s5kjn5.dtb: /soc@0/phy@9523000: failed to match any schema with compatible: ['qcom,kaanapali-csi2-phy']
   arch/arm64/boot/dts/qcom/kaanapali-mtp-camera-s5kjn5.dtb: /soc@0/phy@9525000: failed to match any schema with compatible: ['qcom,kaanapali-csi2-phy']
   arch/arm64/boot/dts/qcom/kaanapali-mtp-camera-s5kjn5.dtb: /soc@0/phy@9527000: failed to match any schema with compatible: ['qcom,kaanapali-csi2-phy']
   arch/arm64/boot/dts/qcom/kaanapali-mtp-camera-s5kjn5.dtb: /soc@0/phy@9529000: failed to match any schema with compatible: ['qcom,kaanapali-csi2-phy']
>> arch/arm64/boot/dts/qcom/kaanapali-mtp-camera-s5kjn5.dtb: /soc@0/phy@952b000: failed to match any schema with compatible: ['qcom,kaanapali-csi2-phy']
>> arch/arm64/boot/dts/qcom/kaanapali-mtp-camera-s5kjn5.dtb: /soc@0/phy@952d000: failed to match any schema with compatible: ['qcom,kaanapali-csi2-phy']

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

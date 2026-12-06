Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556598;
	b=VzXlKZmf1j0JUJDMhCBpkjhPwbbnzf4Q8POYQ+24gyCrYSiG19dMi6ewscWHlAomQypL
	 +Wl805V+TdPFfr+9OVe4BIREhpAY6Av1GQn+pY77vSZ0tg6zrkY0YplqbFP19KoMwR2Qm
	 WnJNglP5k5ozZqG8tVAXu65226Vl+kWwL+YZlg1yjuCSZW1YXmgmqPm2gQ/gJeSDp9ENq
	 8nwieDi2GZb8NSm9AmWuW+gAm5QT5b+k8emmjhATcUQECAbFs4hNLpMC95zQa74eARaaw
	 /J7IcF3QjFhi/rW7CoZS2tnOLix+A3vq3AT/mVWEX1vXXaCIv8MM/Gn76ycjnFROEyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556598;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=+ayEeZhy3EMmJC/ZBzRncUdhZZhwEcgvpE9kq4c+oQY=;
	b=rnNfvrX2cM8eSlDoDFyRMrpuM+mCAJJ+PQP1c5dDktePwdo5j5GPQ2fogWGmDC2rY4QP
	 /Gnmr01nG+a/6fXe/9MdnWZqogyV37RZGLf71xoTybo990TZoAMzbroQv4UXU/8mFx/Z7
	 J12nCORR/9PuJk/EKOttOMMexnKWQ9QS2or8AoAjbc7xkXJ8C2FtJJdTV+w24G4aYk1Rm
	 WCD/WhP+f57vYQ6JOgGjD4a3IS5oHKRklI3BeOcG2RcqUrqreznLCbveQILtVDI4K0V1l
	 k5+Zhfi7LO+8dP96CJuBcALP1SXRTeiGWX/IAAt+YVx1yNFg/wOdJYNGl2kriVaayJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PwjD+x6U;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46DAF606A333
	for <oe-kbuild@lists.linux.dev>; Sun,  6 Dec 2026 11:29:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46DAF606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PwjD+x6U
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556598; x=1828092598;
  h=date:from:to:cc:subject:message-id;
  bh=+ayEeZhy3EMmJC/ZBzRncUdhZZhwEcgvpE9kq4c+oQY=;
  b=PwjD+x6UDrGSkchc9RTH8crlvRMn3gLh7KIAGjZ3Wa9hqd3G6Qrs3jEb
   cIiN1mmKIw+uEJWSmW+27psSjrUA0tCizjOufDuq//oS225RWaQLtYNf/
   mmYxjb3EnXQa65OGwsTE2PqdHN6W7J3kOJDxj1T55cbqfr20ZpzUP1r04
   OXmxv7vfQeYmHPJSF7s1Knd5liQy1MP6AqpFPy8FLwixRQyltTAJqRcyf
   2WvOYGcbKaCrxPBBb8Tovbd+nR6NLhSyddTVv8/nd+nUlcEOx1gxfJkMB
   v0oae+uKiYU1on1xsZjbEXazbLPz4ZFIjAK4o9l9k+HikfB0yX7aAR7+e
   A==;
X-CSE-ConnectionGUID: m6l+a8HVQR6sdVsDGC9VuQ==
X-CSE-MsgGUID: InbR5xxGQUeIddW9NoHFPw==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5393353"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5393353"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:29:58 -0800
X-CSE-ConnectionGUID: CECusG2LSj22KzeP41pfRA==
X-CSE-MsgGUID: 0eJNukEBT0aeIIy8z3FgJw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14266603"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 06 Dec 2026 03:29:57 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaARG-000000004zF-3KuC;
	Sun, 06 Dec 2026 11:29:54 +0000
Date: Sun, 06 Dec 2026 12:29:19 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [qcom:arm64-for-7.5 160/363]
 arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a14-ux3407na.dtb:
 /soc@0/clock-controller@15220000: failed to match any schema with compatible:
 ['qcom,glymur-av1ecc']
Message-ID: <20261205202613.u91RjlMd-lkp@intel.com>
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
TO: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
CC: Bjorn Andersson <andersson@kernel.org>
CC: Abel Vesa <abel.vesa@oss.qualcomm.com>
CC: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/qcom/linux arm64-for-7.5
head:   286c11fc35dcd121fed499cbab4ca5f0dbc9f35d
commit: 317a30a3e423c411c3a5d80584e056704d6eb649 [160/363] arm64: dts: qcom: glymur: Add support for AV1E clock controller
:::::: branch date: 20 hours ago
:::::: commit date: 4 weeks ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261205/20261205202613.u91RjlMd-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261205/20261205202613.u91RjlMd-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261205202613.u91RjlMd-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
>> arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a14-ux3407na.dtb: /soc@0/clock-controller@15220000: failed to match any schema with compatible: ['qcom,glymur-av1ecc']
--
>> arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dtb: /soc@0/clock-controller@15220000: failed to match any schema with compatible: ['qcom,glymur-av1ecc']
--
>> arch/arm64/boot/dts/qcom/glymur-crd.dtb: /soc@0/clock-controller@15220000: failed to match any schema with compatible: ['qcom,glymur-av1ecc']
--
>> arch/arm64/boot/dts/qcom/glymur-hp-elitebook-x-g2q.dtb: /soc@0/clock-controller@15220000: failed to match any schema with compatible: ['qcom,glymur-av1ecc']
--
>> arch/arm64/boot/dts/qcom/glymur-lenovo-yoga-slim7x.dtb: /soc@0/clock-controller@15220000: failed to match any schema with compatible: ['qcom,glymur-av1ecc']
--
>> arch/arm64/boot/dts/qcom/glymur-qcb.dtb: /soc@0/clock-controller@15220000: failed to match any schema with compatible: ['qcom,glymur-av1ecc']
--
>> arch/arm64/boot/dts/qcom/kalambo-crd.dtb: /soc@0/clock-controller@15220000: failed to match any schema with compatible: ['qcom,glymur-av1ecc']
--
>> arch/arm64/boot/dts/qcom/mahua-crd.dtb: /soc@0/clock-controller@15220000: failed to match any schema with compatible: ['qcom,glymur-av1ecc']
--
>> arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dtb: /soc@0/clock-controller@15220000: failed to match any schema with compatible: ['qcom,glymur-av1ecc']

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

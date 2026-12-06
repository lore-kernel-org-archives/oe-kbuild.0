Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556599;
	b=VcU519RRjdcqFbSkDKDTvZfu8FruOQdckVxcf4N76xCilWu4vDDBUwdQ5BKXSicW52gv
	 Bzr4NoQmnoqyYCXP3tkaDyYK7QQD3WbAq3VncrRvVbgcudCLPjLLH8PWaIP6UlSnRklGP
	 zgYU5arFx82omhHU43PQ0l1VWWzlJBUm0rIsTPEa3fup3VRr2m3hrnb1aF8/GDQtqnR0F
	 FoCej0AVBDBA0jyPRclH/+dLqj3ycgt+tf1zEG364FwsB2mpacuEe+grkDq1oIxbA1IxI
	 Ukb2A2p5cJEqUs2xIXEuthcC7bFO620cp5nUitCink08BcVi1IZjI82k4gHcz117b1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556599;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=c345FcvJ/XwCJNJX13+XvTgzzyXPvLJ+n12Bl5Utxa4=;
	b=a3VRld8gKD4Th7UIYqp8ED2v5btw2V/3tAyy4HY+KZ78eQT+1uE2NwEmSAhEWFSiBnAz
	 rI88Upn9pGEHEiMavSUC+yi7Kzve8Ru4A+l7W0ewAn63BOfPmu3JEQQu7jehEJYsRk2zF
	 74MPtq0mIWNFs7ttMQ1T9ZkfXAQ1VDakgF08Vx0j1BwtK9/cdIiQIH9Vpnpe7cvMrTH0l
	 9xv6BEidXqBscl3dNM5FyPBa/U5QMR3g16uYfvfgmwv6nOUofQgBjznpQpFss3e3geBI0
	 iBF7u7NikfDSxiautYPukI7RecM+MC4jXkzO3dj8Zz6O30UX+cWviBzijVTpTY2GKeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c5dX8cZB;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8858606A32F
	for <oe-kbuild@lists.linux.dev>; Sun,  6 Dec 2026 11:29:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8858606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c5dX8cZB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556599; x=1828092599;
  h=date:from:to:cc:subject:message-id;
  bh=c345FcvJ/XwCJNJX13+XvTgzzyXPvLJ+n12Bl5Utxa4=;
  b=c5dX8cZB0DLfQ5/aH4EGdMcUWw9XvAEIldHFhfkC4KlNxNQh8JrUhuco
   Bvo8k3vEpIb1j4/2qjecZleVYpHuwrHcsN9O2QHiQe+6KHTtQsFxIdLdZ
   ljXQ/vo5TnaarNcZIV3IajkOqjXD9Gesdm3ncoUMgJWDHqS9I3EZ94MU/
   koj4C9JHFUVsmUrMiedXCX8Z6AAq515Gsow1OiG1EFyQs70Da9LHBg5Fd
   MQn7InCK0Z87HSMdAlb6UPV75Yg1btFq51Q9G5fkzuvrmOaEf1OQRQJPb
   MRfQ9ga9Ig+1dvQTw6P2ORI/KMmvtP7kLqfTMnFP2q1tAQWaNX5O8Ar21
   A==;
X-CSE-ConnectionGUID: M0IHAL4uRKOHKxAp8b+DEg==
X-CSE-MsgGUID: 7dRyQP6hQu+B25FX+hpd+w==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5393355"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5393355"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:29:58 -0800
X-CSE-ConnectionGUID: 2/GtawrZSWSqe7+pGRNdDQ==
X-CSE-MsgGUID: nhacEby6QN6r3xZwtG9lHw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14266608"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 06 Dec 2026 03:29:57 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaARH-000000004zg-0gll;
	Sun, 06 Dec 2026 11:29:55 +0000
Date: Sun, 06 Dec 2026 12:29:37 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [qcom:arm64-for-7.5 291/363]
 arch/arm64/boot/dts/qcom/sm8750-mtp.dtb: clock-controller@aaf0000
 (qcom,sm8750-videocc): clocks: [[36], [116], [37]] is too long
Message-ID: <20261206014806.EIVR67f2-lkp@intel.com>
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
TO: Shawn Guo <shengchao.guo@oss.qualcomm.com>
CC: Bjorn Andersson <andersson@kernel.org>
CC: Abel Vesa <abel.vesa@oss.qualcomm.com>
CC: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
CC: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

Hi Shawn,

FYI, the error/warning was bisected to this commit, please ignore it if it's irrelevant.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/qcom/linux arm64-for-7.5
head:   286c11fc35dcd121fed499cbab4ca5f0dbc9f35d
commit: 724dd85766456ab44039acbb5afd7dd170001ea9 [291/363] arm64: dts: qcom: sm8750: Fix videocc clock inputs
:::::: branch date: 26 hours ago
:::::: commit date: 31 hours ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261206/20261206014806.EIVR67f2-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261206/20261206014806.EIVR67f2-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261206014806.EIVR67f2-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
   arch/arm64/boot/dts/qcom/sm8750.dtsi:3586.27-3649.6: Warning (avoid_unnecessary_addr_size): /soc@0/display-subsystem@ae00000/dsi@ae96000: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
>> arch/arm64/boot/dts/qcom/sm8750-mtp.dtb: clock-controller@aaf0000 (qcom,sm8750-videocc): clocks: [[36], [116], [37]] is too long
   	from schema $id: http://devicetree.org/schemas/clock/qcom,sm8450-videocc.yaml
   arch/arm64/boot/dts/qcom/sm8750-mtp.dtb: watchdog@16410000 (qcom,apss-wdt-sm8750): compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,apss-wdt-sm8750', 'qcom,kpss-wdt'] is too long
   	['qcom,apss-wdt-sm8750', 'qcom,kpss-wdt'] is too short
   	'qcom,apss-wdt-sm8750' is not one of ['qcom,apss-wdt-glymur', 'qcom,apss-wdt-hawi', 'qcom,kpss-wdt-ipq4019', 'qcom,apss-wdt-ipq5018', 'qcom,apss-wdt-ipq5210', 'qcom,apss-wdt-ipq5332', 'qcom,apss-wdt-ipq5424', 'qcom,apss-wdt-ipq9574', 'qcom,apss-wdt-ipq9650', 'qcom,apss-wdt-kaanapali', 'qcom,apss-wdt-maili', 'qcom,apss-wdt-msm8226', 'qcom,apss-wdt-msm8974', 'qcom,apss-wdt-msm8994', 'qcom,apss-wdt-nord', 'qcom,apss-wdt-qcm2290', 'qcom,apss-wdt-qcs404', 'qcom,apss-wdt-qcs615', 'qcom,apss-wdt-qcs8300', 'qcom,apss-wdt-sa8255p', 'qcom,apss-wdt-sa8775p', 'qcom,apss-wdt-sc7180', 'qcom,apss-wdt-sc7280', 'qcom,apss-wdt-sc8180x', 'qcom,apss-wdt-sc8280xp', 'qcom,apss-wdt-sdm845', 'qcom,apss-wdt-sdx55', 'qcom,apss-wdt-sdx65', 'qcom,apss-wdt-shikra', 'qcom,apss-wdt-sm6115', 'qcom,apss-wdt-sm6350', 'qcom,apss-wdt-sm8150', 'qcom,apss-wdt-sm8250', 'qcom,apss-wdt-x1e80100']
   	'qcom,kpss-wdt' was expected
   	'qcom,scss-timer' was expected
   	'qcom,apss-wdt-sm8750' is not one of ['qcom,kpss-wdt-apq8064', 'qcom,kpss-wdt-ipq8064', 'qcom,kpss-wdt-mdm9615', 'qcom,kpss-wdt-msm8960']
   	'qcom,msm-timer' was expected
   	'qcom,kpss-timer' was expected
--
   arch/arm64/boot/dts/qcom/sm8750.dtsi:3477.27-3564.6: Warning (avoid_unnecessary_addr_size): /soc@0/display-subsystem@ae00000/dsi@ae94000: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
   arch/arm64/boot/dts/qcom/sm8750.dtsi:3586.27-3649.6: Warning (avoid_unnecessary_addr_size): /soc@0/display-subsystem@ae00000/dsi@ae96000: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
>> arch/arm64/boot/dts/qcom/sm8750-qrd.dtb: clock-controller@aaf0000 (qcom,sm8750-videocc): clocks: [[36], [105], [37]] is too long
   	from schema $id: http://devicetree.org/schemas/clock/qcom,sm8450-videocc.yaml
   arch/arm64/boot/dts/qcom/sm8750-qrd.dtb: watchdog@16410000 (qcom,apss-wdt-sm8750): compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,apss-wdt-sm8750', 'qcom,kpss-wdt'] is too long
   	['qcom,apss-wdt-sm8750', 'qcom,kpss-wdt'] is too short
   	'qcom,apss-wdt-sm8750' is not one of ['qcom,apss-wdt-glymur', 'qcom,apss-wdt-hawi', 'qcom,kpss-wdt-ipq4019', 'qcom,apss-wdt-ipq5018', 'qcom,apss-wdt-ipq5210', 'qcom,apss-wdt-ipq5332', 'qcom,apss-wdt-ipq5424', 'qcom,apss-wdt-ipq9574', 'qcom,apss-wdt-ipq9650', 'qcom,apss-wdt-kaanapali', 'qcom,apss-wdt-maili', 'qcom,apss-wdt-msm8226', 'qcom,apss-wdt-msm8974', 'qcom,apss-wdt-msm8994', 'qcom,apss-wdt-nord', 'qcom,apss-wdt-qcm2290', 'qcom,apss-wdt-qcs404', 'qcom,apss-wdt-qcs615', 'qcom,apss-wdt-qcs8300', 'qcom,apss-wdt-sa8255p', 'qcom,apss-wdt-sa8775p', 'qcom,apss-wdt-sc7180', 'qcom,apss-wdt-sc7280', 'qcom,apss-wdt-sc8180x', 'qcom,apss-wdt-sc8280xp', 'qcom,apss-wdt-sdm845', 'qcom,apss-wdt-sdx55', 'qcom,apss-wdt-sdx65', 'qcom,apss-wdt-shikra', 'qcom,apss-wdt-sm6115', 'qcom,apss-wdt-sm6350', 'qcom,apss-wdt-sm8150', 'qcom,apss-wdt-sm8250', 'qcom,apss-wdt-x1e80100']
   	'qcom,kpss-wdt' was expected
   	'qcom,scss-timer' was expected
   	'qcom,apss-wdt-sm8750' is not one of ['qcom,kpss-wdt-apq8064', 'qcom,kpss-wdt-ipq8064', 'qcom,kpss-wdt-mdm9615', 'qcom,kpss-wdt-msm8960']
   	'qcom,msm-timer' was expected
   	'qcom,kpss-timer' was expected

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

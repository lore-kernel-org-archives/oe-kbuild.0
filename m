Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797004999;
	b=pRLo3fTv5qsuoynY2U+i4CHSWnc8vgszBWSQQFZxLdTddxMKl5OW11Wv7FaPCdE/NBHR
	 5hteGZ5bljrE1cL09OqpGxuAP/5f0/UACdYTJYEBXqJpCtMglsSqqACs2gPVaVwVjg6c/
	 ls4NbNf9XFx9naJVW9VwSOiImLJtZeuK573SI6Q4Ago9/JkwMfIvaLeiITkq7Vf3BFLCM
	 qXX3EX1Z9HxsQIwKZdZRe04TEDF8nxaxkE6zWPXL0ymFf8zRf3zYePfTpmlZELPc4lFty
	 ltvXc7xEFi8Qr2QeOZ0Q3saB4eaFQBl9CnOezy/0Y7UtRmsnaJBaviJxQafPAOy8bhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004999;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=6QUkMBnx78ByWKAlxc5UXqO7tlPlRorCxddebOQ7IHY=;
	b=BqhauabqtkIJlJ6f9Yln0NjRSyFmGV4JZIdJyLMj7rVd+2eSFBOay7eSw3h46rYpG0J6
	 8yMEoZCkdpCmVYgRcU+KLpfKjdbES/p1QHd7uD1t+LQqYArjSv2cAh94xcYBY9C2YmhL8
	 cA9nXH4mbg3z1NcQpEDuCmO6OGKc9vwj8O53MhOPaWu3bTKIn78nXSY7WF8JeINxtYbze
	 6YawfVvlCKlwD1HdSghljQCve1tg5PO+a8RBNf+Yt6FjjH/RpAmT7C6cf1+5MWRZn9MT9
	 82l6LqSjTVV8ykG2YVNQ0v6S/1WojYy9cwdz9P52LBXSJVAEh0Js4WhRCu6Rf5IA/og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=C+oLygBU;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61267606A31A
	for <oe-kbuild@lists.linux.dev>; Fri, 11 Dec 2026 16:03:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61267606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=C+oLygBU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797004999; x=1828540999;
  h=date:from:to:cc:subject:message-id;
  bh=6QUkMBnx78ByWKAlxc5UXqO7tlPlRorCxddebOQ7IHY=;
  b=C+oLygBUADjm71vRPxybH428YvHnqI5bGYUoY4uULCZVepR2JRoB12jD
   XNuDL+6Y04qJfcezvFd8aGwJpzgEsUYfnVYRUN0zpjr9/vyZY5Y8zBOHf
   CFuIlKtG5HbRa2KLTepSee8/v3iW+x6JFuOrWyBCgcchad34UgrMK20OJ
   qul09LsIQIYKkg251jdnExq/dALoVtwM58vHcgQzv1KGpyg4rrMd982uA
   EfVjLstgu7ILx6wja3oQxqUE9VClTX2yFIoXLSnbciplp94Du+3/Y/gzj
   Fa1WUPRaa1E3SFPrbuGjGHsBRa776lFVsic7a54StY8spiEZW7H+sbRY7
   w==;
X-CSE-ConnectionGUID: cHXZEpYST+atcOvMBIw5Jw==
X-CSE-MsgGUID: gv+p7e98Qy+53XXux6TmSA==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6035229"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="6035229"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 08:03:19 -0800
X-CSE-ConnectionGUID: C4s0aHSARciKIrH44h9quQ==
X-CSE-MsgGUID: 92aldhSnQImfSVFJAb6aqQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="7400524"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 11 Dec 2026 08:03:18 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xc35X-000000001w9-3FFi;
	Fri, 11 Dec 2026 16:03:15 +0000
Date: Fri, 11 Dec 2026 17:02:31 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [qcom:arm64-for-7.5 291/392]
 arch/arm64/boot/dts/qcom/sm8750-mtp.dtb: clock-controller@aaf0000
 (qcom,sm8750-videocc): clocks: [[36], [116], [37]] is too long
Message-ID: <20261211170058.67Riuwf7-lkp@intel.com>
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
head:   f7d8239eb155e913506043f3bc2113e0939a4855
commit: 724dd85766456ab44039acbb5afd7dd170001ea9 [291/392] arm64: dts: qcom: sm8750: Fix videocc clock inputs
:::::: branch date: 2 hours ago
:::::: commit date: 7 days ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261211/20261211170058.67Riuwf7-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261211/20261211170058.67Riuwf7-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261211170058.67Riuwf7-lkp@intel.com/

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

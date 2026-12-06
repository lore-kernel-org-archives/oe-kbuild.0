Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556539;
	b=pgjPaqh1eckUx9Zh54kDFnDzfptENd31Wm+jSGxO4eIVgGV8myTK6Xf0MNFt1TbL18KN
	 CpBzVAeCqm+EtR2jyqT1TBMCo/sqU5O/DACRCBnK4FqsEe74eyqKQYH12m8fvJzyh7olv
	 0fMRww67kFeAh0hYOIABJX8cz0++cGa/kpzZqnFwpjtzbi2tOCLOmQ/6LyDRiN6te2RMb
	 y6XDKvZ7j/Jl50xbDqdZQ2BAA2jQzk0I8mQLkFWWdKP0noaaSuFLCwt/t+YyYiG6cavEv
	 zj9Sjze8B5o1Gvm9Tl3NLSzWckdpBGPQB5qZoiEWMiBqmpf5Fpk3bTDpiCaqhCrN5Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556539;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=7KF6wXyLS/m6FIAGcDFhpJFRZI4Jkpcc3Kk4UjQImNU=;
	b=2As9ZzDZBlCt1iedwM2uZYozOrVh6Ybz+vPjf0mh4V/GZFVGHdTTK0EgzYy7bZsOi5Qw
	 TdA+b33ysdLLwaU7MJC+lZ7ERd5f3VyhOdZVHOcboOlJX3uAs6yxrIf873goaeQKPHoj6
	 XQJjaVX+idQUxbmPU56OAdNTJMbUC+b777cKjstm4EFosSHM8mGt03cCI0/CS18vc8vaI
	 JijVivKXPk1s3vWN/Uif3/A7Tl76jG7TqQNI3y8EqlEGKQUxqWu+/DZR5+bFFVpFmcrci
	 NaHv4AQJtSeAKHJ2plbq3BygUN8mLEQ3eHAVHfeMJzv5JN0cuI2bO53g84TvmsIc7lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WV+tQAF0;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1002C606A698
	for <oe-kbuild@lists.linux.dev>; Sun,  6 Dec 2026 11:28:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1002C606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WV+tQAF0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556539; x=1828092539;
  h=date:from:to:cc:subject:message-id;
  bh=7KF6wXyLS/m6FIAGcDFhpJFRZI4Jkpcc3Kk4UjQImNU=;
  b=WV+tQAF0MTaKMF41vYIFRGItuJGAjyg6E80e9MUuDzG5JodBF7VkeN9B
   gTkHfY7Ykk3ArND0InzB5+zR53ZLEYVzeGH7ghLajGLLIzVOlo/hMm3yT
   84g8HNkdThpAbNdpoEOUka4yAu1oLOG5CE1PFSWUydHcQBv0FULNzre9Q
   OuK3D1P5uOwW8gkovLYFtfrAOfmxSylkQOnznFdXUoDIJlayy+bdtGWKe
   +jSDgxpkJoc5QdyWdeGF5pfeimyujGQcwsJNejUZpcPEOPmv48SaFrMyq
   W669CEkp7bGHDP2UZONWgykK8jGFfNFgLRjArhWFXWFcE6eXrQeWBJfBR
   A==;
X-CSE-ConnectionGUID: MS8J2RxWQLejQyo+/YbVkQ==
X-CSE-MsgGUID: cUQ7vV+lTXqaZiOkCJNp/w==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5393303"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5393303"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:28:56 -0800
X-CSE-ConnectionGUID: gJhNvvKLSNCUGycmGwKn1g==
X-CSE-MsgGUID: TMk/L2czR9WRhfDd+uYJjg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5930810"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 06 Dec 2026 03:28:55 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaAQH-000000004wX-0Ebp;
	Sun, 06 Dec 2026 11:28:53 +0000
Date: Sun, 06 Dec 2026 12:28:13 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [qcom:arm64-for-7.5 242/351]
 arch/arm64/boot/dts/qcom/kaanapali-mtp.dtb: /soc@0/isp@900b000: failed to
 match any schema with compatible: ['qcom,kaanapali-camss']
Message-ID: <20261205013750.adnx9fWP-lkp@intel.com>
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
CC: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
CC: Abel Vesa <abel.vesa@oss.qualcomm.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/qcom/linux arm64-for-7.5
head:   286c11fc35dcd121fed499cbab4ca5f0dbc9f35d
commit: 3810c7556340dcf8d7b6a0bd61b98f846c86fafd [242/351] arm64: dts: qcom: kaanapali: Add CAMSS and CSIPHY block definitions
:::::: branch date: 82 minutes ago
:::::: commit date: 2 days ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261205/20261205013750.adnx9fWP-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261205/20261205013750.adnx9fWP-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261205013750.adnx9fWP-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
>> arch/arm64/boot/dts/qcom/kaanapali-mtp.dtb: /soc@0/isp@900b000: failed to match any schema with compatible: ['qcom,kaanapali-camss']
>> arch/arm64/boot/dts/qcom/kaanapali-mtp.dtb: /soc@0/phy@9523000: failed to match any schema with compatible: ['qcom,kaanapali-csi2-phy']
   arch/arm64/boot/dts/qcom/kaanapali-mtp.dtb: /soc@0/phy@9525000: failed to match any schema with compatible: ['qcom,kaanapali-csi2-phy']
   arch/arm64/boot/dts/qcom/kaanapali-mtp.dtb: /soc@0/phy@9527000: failed to match any schema with compatible: ['qcom,kaanapali-csi2-phy']
   arch/arm64/boot/dts/qcom/kaanapali-mtp.dtb: /soc@0/phy@9529000: failed to match any schema with compatible: ['qcom,kaanapali-csi2-phy']
>> arch/arm64/boot/dts/qcom/kaanapali-mtp.dtb: /soc@0/phy@952b000: failed to match any schema with compatible: ['qcom,kaanapali-csi2-phy']
>> arch/arm64/boot/dts/qcom/kaanapali-mtp.dtb: /soc@0/phy@952d000: failed to match any schema with compatible: ['qcom,kaanapali-csi2-phy']
--
   arch/arm64/boot/dts/qcom/kaanapali.dtsi:4140.27-4227.6: Warning (avoid_unnecessary_addr_size): /soc@0/display-subsystem@9800000/dsi@9ac0000: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
>> arch/arm64/boot/dts/qcom/kaanapali-qrd.dtb: /soc@0/isp@900b000: failed to match any schema with compatible: ['qcom,kaanapali-camss']
>> arch/arm64/boot/dts/qcom/kaanapali-qrd.dtb: /soc@0/phy@9523000: failed to match any schema with compatible: ['qcom,kaanapali-csi2-phy']
   arch/arm64/boot/dts/qcom/kaanapali-qrd.dtb: /soc@0/phy@9525000: failed to match any schema with compatible: ['qcom,kaanapali-csi2-phy']
   arch/arm64/boot/dts/qcom/kaanapali-qrd.dtb: /soc@0/phy@9527000: failed to match any schema with compatible: ['qcom,kaanapali-csi2-phy']
   arch/arm64/boot/dts/qcom/kaanapali-qrd.dtb: /soc@0/phy@9529000: failed to match any schema with compatible: ['qcom,kaanapali-csi2-phy']
>> arch/arm64/boot/dts/qcom/kaanapali-qrd.dtb: /soc@0/phy@952b000: failed to match any schema with compatible: ['qcom,kaanapali-csi2-phy']
>> arch/arm64/boot/dts/qcom/kaanapali-qrd.dtb: /soc@0/phy@952d000: failed to match any schema with compatible: ['qcom,kaanapali-csi2-phy']
--
   arch/arm64/boot/dts/qcom/kaanapali.dtsi:4140.27-4227.6: Warning (avoid_unnecessary_addr_size): /soc@0/display-subsystem@9800000/dsi@9ac0000: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
>> arch/arm64/boot/dts/qcom/kaanapali-xiaomi-nezha-cn.dtb: /soc@0/isp@900b000: failed to match any schema with compatible: ['qcom,kaanapali-camss']
>> arch/arm64/boot/dts/qcom/kaanapali-xiaomi-nezha-cn.dtb: /soc@0/phy@9523000: failed to match any schema with compatible: ['qcom,kaanapali-csi2-phy']
   arch/arm64/boot/dts/qcom/kaanapali-xiaomi-nezha-cn.dtb: /soc@0/phy@9525000: failed to match any schema with compatible: ['qcom,kaanapali-csi2-phy']
   arch/arm64/boot/dts/qcom/kaanapali-xiaomi-nezha-cn.dtb: /soc@0/phy@9527000: failed to match any schema with compatible: ['qcom,kaanapali-csi2-phy']
   arch/arm64/boot/dts/qcom/kaanapali-xiaomi-nezha-cn.dtb: /soc@0/phy@9529000: failed to match any schema with compatible: ['qcom,kaanapali-csi2-phy']
>> arch/arm64/boot/dts/qcom/kaanapali-xiaomi-nezha-cn.dtb: /soc@0/phy@952b000: failed to match any schema with compatible: ['qcom,kaanapali-csi2-phy']
>> arch/arm64/boot/dts/qcom/kaanapali-xiaomi-nezha-cn.dtb: /soc@0/phy@952d000: failed to match any schema with compatible: ['qcom,kaanapali-csi2-phy']
--
   arch/arm64/boot/dts/qcom/kaanapali.dtsi:4140.27-4227.6: Warning (avoid_unnecessary_addr_size): /soc@0/display-subsystem@9800000/dsi@9ac0000: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
>> arch/arm64/boot/dts/qcom/kaanapali-xiaomi-nezha-eea.dtb: /soc@0/isp@900b000: failed to match any schema with compatible: ['qcom,kaanapali-camss']
>> arch/arm64/boot/dts/qcom/kaanapali-xiaomi-nezha-eea.dtb: /soc@0/phy@9523000: failed to match any schema with compatible: ['qcom,kaanapali-csi2-phy']
   arch/arm64/boot/dts/qcom/kaanapali-xiaomi-nezha-eea.dtb: /soc@0/phy@9525000: failed to match any schema with compatible: ['qcom,kaanapali-csi2-phy']
   arch/arm64/boot/dts/qcom/kaanapali-xiaomi-nezha-eea.dtb: /soc@0/phy@9527000: failed to match any schema with compatible: ['qcom,kaanapali-csi2-phy']
   arch/arm64/boot/dts/qcom/kaanapali-xiaomi-nezha-eea.dtb: /soc@0/phy@9529000: failed to match any schema with compatible: ['qcom,kaanapali-csi2-phy']
>> arch/arm64/boot/dts/qcom/kaanapali-xiaomi-nezha-eea.dtb: /soc@0/phy@952b000: failed to match any schema with compatible: ['qcom,kaanapali-csi2-phy']
>> arch/arm64/boot/dts/qcom/kaanapali-xiaomi-nezha-eea.dtb: /soc@0/phy@952d000: failed to match any schema with compatible: ['qcom,kaanapali-csi2-phy']

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

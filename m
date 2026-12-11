Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797033087;
	b=v63nOwTdpqgTowXFNmPYLd7xl1PW1iotSPT4itbr2myKtO3IgPF46m9I5tWzu1FVcIm0
	 60DdfThw96Wc23HND634I4EVx/GhFh+AwTjzk6dAk/bHRSaIfGo9QAcPCEI7Loqr8tl5R
	 2XMhNhRFjJbETAefFVkj5ef4LDC5kFb1g4lWeliOU7app3+kY6aE/j2SH8fUpelWMsfk8
	 EfnMP0pzheFo7jBwigGa7dujkJNhN0GGQ06+4ex42Pelqj4i9PpWnbra7XXw1iXBrh3TH
	 jl3pzloUcdEtb16xjNHMt9CO0WVYZUiPriFIJsvIUjrXaakP5OAll+TnFJsh4v5P9CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797033087;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=HNaaCVUovn92KkXEFXTTorzUharDVWHJMHD7Xf4NWj8=;
	b=QOLDimqVc96MiwdNqLBRTaQ7LxNQdq+//Ph8B2Dp6Su6moySC25tF0L2mE27+EqHGgKU
	 yP8CTaQG7FXNtREzTaazC4kb0y9PdpHlf1MEtLAyMYOzJGM5Lp3eKrgNqf6snIfor8yNl
	 lDecAw0XIpr5an//RbPk2ui7ktsg7wcpzoYKmnUC96PyK5ZZFhtc+aXx9VuE5lmpfnIjK
	 hy4TcqH/T4o41Dj6SWG9ICTIc6Ybcfdg0/L/WrGGLDJc5kX0pvOj5mAPu6a7KhFfakU2U
	 8DZOnKh8tjFK4XuKJvIBrfl6ZNuNoODuNTWiR7MqJ8l3QLgGnTOCj9/K15BslMwQzoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gL+FTNfb;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00E08606A31A
	for <oe-kbuild@lists.linux.dev>; Fri, 11 Dec 2026 23:51:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00E08606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gL+FTNfb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797033086; x=1828569086;
  h=date:from:to:cc:subject:message-id;
  bh=HNaaCVUovn92KkXEFXTTorzUharDVWHJMHD7Xf4NWj8=;
  b=gL+FTNfbtXZdbUHYnl7gsomzfDYMytYJuw0D2921UwNke8fVUvqhkMYL
   QwPYZfn/NH2aQpsgRDi+05wWv0H0tCxuhEYiIOKGTwWr+34sZ9rhgv0wd
   DYU8L6ZTxCXADkMHj2LxCgT6g4p3sd75BOXwlzqO/O36o5eUB5ITJG9X7
   rwzr2B7H1ncmwm7fwFyEuGyzaY0qn1H27YcQ4EPQ8zHUKnWNbB0xSr2la
   g+WXTfjR/nakqJUbr2mIR/cfRk2p9Yb4bNl3ErcSCoSnHn65TzmTGZeLC
   4b0TNeORwgcU3lbKZ1c4Rw4VOgBmDu+JC+Go9jU9115aopfumrCBGSoI2
   Q==;
X-CSE-ConnectionGUID: oYrKkTGbQ3GFIwRXxL3hTQ==
X-CSE-MsgGUID: gx6dCshlRrifxEQlUkOLMQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6067923"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="6067923"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 15:51:26 -0800
X-CSE-ConnectionGUID: zro6zSFvQHaGWue6I1wRBA==
X-CSE-MsgGUID: kYhwJoCGSHCWn/Fwp8LhDQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="16573998"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa010.fm.intel.com with ESMTP; 11 Dec 2026 15:51:25 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcAOY-0000000022b-22w2;
	Fri, 11 Dec 2026 23:51:22 +0000
Date: Sat, 12 Dec 2026 00:50:23 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [qcom:arm64-for-7.5 242/406]
 arch/arm64/boot/dts/qcom/kaanapali-mtp.dtb: /soc@0/isp@900b000: failed to
 match any schema with compatible: ['qcom,kaanapali-camss']
Message-ID: <20261212004047.cvYWAyov-lkp@intel.com>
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
head:   90a44fb36062b767370792952417b1bf5ba729dd
commit: 3810c7556340dcf8d7b6a0bd61b98f846c86fafd [242/406] arm64: dts: qcom: kaanapali: Add CAMSS and CSIPHY block definitions
:::::: branch date: 6 hours ago
:::::: commit date: 9 days ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261212/20261212004047.cvYWAyov-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261212/20261212004047.cvYWAyov-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261212004047.cvYWAyov-lkp@intel.com/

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

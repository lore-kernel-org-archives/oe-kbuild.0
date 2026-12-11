Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797028764;
	b=yw4CiPZzEFtcRXiOSEF8c84uWFmUu0iR35qOc3BfCbJcPlrbc0DXLeoHpGkJwPPjGNCc
	 8VsAUQzGvaL6IbmOyNjV6F/SHXfddncMzj97c6gAMtwJuV1+iJwsy0EiJgU2VNH/ih28l
	 H7BAi5WIn5DFObU51yrHGDXqJIMsdcmtqDu91pH7J+ocrBuI/sKKAEMyL2HxiSnW6PaoP
	 lO+WmQ+IOR8b/gChmjWY/dLjWynlurVQ7oWf4srmRfzNXdNDFmx5KtzQMqGZXHSEm+Cck
	 B23GqygnVQeXtUQjl/5DAZa7+at/ZJZ+KRtHsm/LFtOKjJUOeJSv/71aGM46IeWfQXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797028764;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=A4caqd1ENoh2BLIFpnnaikBuwQXdjiwpVQ863gPdck0=;
	b=u6m4ruq032blmdKt/2HdzEwRHh5f54dC7AKf3gVYPJc8RjduB3umq4sSxlKw9KkE0KtE
	 fskDzGh5txpylhmHLuWZBlAg5TrWVgdRwddh7rZr0WG0g0wD1HPg0O1oUwzjA81PTnMcH
	 GBA8/EJQJZvjEgtsOsBJEx/J5CG5wuiXjuNAtb7joHQ+nofbhUQXAspZIRgpDvKjX0N8s
	 pHs24JeztagDeJSVSZz7JPyNeyGwwX2EfY4d9d/0MU78Btxx1J0fQuDqjbXZ3+hA9/+UO
	 sBXzy63rK11eBTD5KQqOwVY6HYWdHbSKsrQF+atoK9vYZNp5V9TmA3qQ9JGSzVZLgsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DUJrfoNP;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1AB1606A338
	for <oe-kbuild@lists.linux.dev>; Fri, 11 Dec 2026 22:39:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1AB1606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DUJrfoNP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797028764; x=1828564764;
  h=date:from:to:cc:subject:message-id;
  bh=A4caqd1ENoh2BLIFpnnaikBuwQXdjiwpVQ863gPdck0=;
  b=DUJrfoNP7QddljDsQ6UoDx7yoe7wbfELRRQcvfM7ApTHNrIBfIod+rRH
   cVvYTriIDiYeleERYtRuSZWysQXr3IyvedawZSByEjMnuPOyimOawRIfI
   ALL/T78In6X6tNzhSjV94obMcoX7pkUCrZdYTLqJwkuQK7i0c+6Aigr+0
   Vmq2uA2YdgJLFN40ZgUnSBQEc0GdsKmYVJDU2H0qNa1lIiVShmFJ3PNn5
   VkBsD1axEh4AyzAPZIeD1ISlwbuGxUR4eTXF6TqQ7Obvqjp777lc0pJYB
   GXFBZ0dYAjTzsWherm7o0qUVeKnywD5jZ+kxM3HPXJcigE5nrC+DknbWk
   w==;
X-CSE-ConnectionGUID: gGSiwiX0SpijLs4TKDre8Q==
X-CSE-MsgGUID: ERzARGSGSRynG/gPaaKdsw==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5976963"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="5976963"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 14:39:23 -0800
X-CSE-ConnectionGUID: NxNoHZ0wQOWLDVaEEwXbFg==
X-CSE-MsgGUID: mFEa+DkDTRO3CUN+42L9Aw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="15899629"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa003.jf.intel.com with ESMTP; 11 Dec 2026 14:39:22 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xc9Gq-0000000020V-0cTZ;
	Fri, 11 Dec 2026 22:39:20 +0000
Date: Fri, 11 Dec 2026 23:38:38 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [qcom:arm64-for-7.5 387/406]
 arch/arm64/boot/dts/qcom/kaanapali-mtp.dtb: display-controller@9801000
 (qcom,kaanapali-dpu): power-domains: [[209, 0], [209, 1]] is too long
Message-ID: <20261211233729.Q0iFQRsO-lkp@intel.com>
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
TO: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
CC: Bjorn Andersson <andersson@kernel.org>
CC: Abel Vesa <abel.vesa@oss.qualcomm.com>
CC: Dmitry Baryshkov <lumag@kernel.org>
CC: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/qcom/linux arm64-for-7.5
head:   90a44fb36062b767370792952417b1bf5ba729dd
commit: 92581d4fe83a584c0013bee5937cc4d3baf919c9 [387/406] arm64: dts: qcom: kaanapali: Add INT2 GDSC to Kaanapali DPU
:::::: branch date: 4 hours ago
:::::: commit date: 2 days ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261211/20261211233729.Q0iFQRsO-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261211/20261211233729.Q0iFQRsO-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261211233729.Q0iFQRsO-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
   arch/arm64/boot/dts/qcom/kaanapali-mtp.dtb: /soc@0/isp@900b000: failed to match any schema with compatible: ['qcom,kaanapali-camss']
   arch/arm64/boot/dts/qcom/kaanapali-mtp.dtb: /soc@0/phy@9523000: failed to match any schema with compatible: ['qcom,kaanapali-csi2-phy']
   arch/arm64/boot/dts/qcom/kaanapali-mtp.dtb: /soc@0/phy@9525000: failed to match any schema with compatible: ['qcom,kaanapali-csi2-phy']
   arch/arm64/boot/dts/qcom/kaanapali-mtp.dtb: /soc@0/phy@9527000: failed to match any schema with compatible: ['qcom,kaanapali-csi2-phy']
   arch/arm64/boot/dts/qcom/kaanapali-mtp.dtb: /soc@0/phy@9529000: failed to match any schema with compatible: ['qcom,kaanapali-csi2-phy']
   arch/arm64/boot/dts/qcom/kaanapali-mtp.dtb: /soc@0/phy@952b000: failed to match any schema with compatible: ['qcom,kaanapali-csi2-phy']
   arch/arm64/boot/dts/qcom/kaanapali-mtp.dtb: /soc@0/phy@952d000: failed to match any schema with compatible: ['qcom,kaanapali-csi2-phy']
>> arch/arm64/boot/dts/qcom/kaanapali-mtp.dtb: display-controller@9801000 (qcom,kaanapali-dpu): power-domains: [[209, 0], [209, 1]] is too long
   	from schema $id: http://devicetree.org/schemas/display/msm/qcom,sm8650-dpu.yaml
>> arch/arm64/boot/dts/qcom/kaanapali-mtp.dtb: display-controller@9801000 (qcom,kaanapali-dpu): Unevaluated properties are not allowed ('power-domain-names' was unexpected)
   	from schema $id: http://devicetree.org/schemas/display/msm/qcom,sm8650-dpu.yaml
--
   arch/arm64/boot/dts/qcom/kaanapali.dtsi:4258.27-4345.6: Warning (avoid_unnecessary_addr_size): /soc@0/display-subsystem@9800000/dsi@9ac0000: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
   arch/arm64/boot/dts/qcom/kaanapali-qrd.dtb: /soc@0/isp@900b000: failed to match any schema with compatible: ['qcom,kaanapali-camss']
   arch/arm64/boot/dts/qcom/kaanapali-qrd.dtb: /soc@0/phy@9523000: failed to match any schema with compatible: ['qcom,kaanapali-csi2-phy']
   arch/arm64/boot/dts/qcom/kaanapali-qrd.dtb: /soc@0/phy@9525000: failed to match any schema with compatible: ['qcom,kaanapali-csi2-phy']
   arch/arm64/boot/dts/qcom/kaanapali-qrd.dtb: /soc@0/phy@9527000: failed to match any schema with compatible: ['qcom,kaanapali-csi2-phy']
   arch/arm64/boot/dts/qcom/kaanapali-qrd.dtb: /soc@0/phy@9529000: failed to match any schema with compatible: ['qcom,kaanapali-csi2-phy']
   arch/arm64/boot/dts/qcom/kaanapali-qrd.dtb: /soc@0/phy@952b000: failed to match any schema with compatible: ['qcom,kaanapali-csi2-phy']
   arch/arm64/boot/dts/qcom/kaanapali-qrd.dtb: /soc@0/phy@952d000: failed to match any schema with compatible: ['qcom,kaanapali-csi2-phy']
>> arch/arm64/boot/dts/qcom/kaanapali-qrd.dtb: display-controller@9801000 (qcom,kaanapali-dpu): power-domains: [[191, 0], [191, 1]] is too long
   	from schema $id: http://devicetree.org/schemas/display/msm/qcom,sm8650-dpu.yaml
--
   arch/arm64/boot/dts/qcom/kaanapali.dtsi:4258.27-4345.6: Warning (avoid_unnecessary_addr_size): /soc@0/display-subsystem@9800000/dsi@9ac0000: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
   arch/arm64/boot/dts/qcom/kaanapali-xiaomi-nezha-cn.dtb: /soc@0/isp@900b000: failed to match any schema with compatible: ['qcom,kaanapali-camss']
   arch/arm64/boot/dts/qcom/kaanapali-xiaomi-nezha-cn.dtb: /soc@0/phy@9523000: failed to match any schema with compatible: ['qcom,kaanapali-csi2-phy']
   arch/arm64/boot/dts/qcom/kaanapali-xiaomi-nezha-cn.dtb: /soc@0/phy@9525000: failed to match any schema with compatible: ['qcom,kaanapali-csi2-phy']
   arch/arm64/boot/dts/qcom/kaanapali-xiaomi-nezha-cn.dtb: /soc@0/phy@9527000: failed to match any schema with compatible: ['qcom,kaanapali-csi2-phy']
   arch/arm64/boot/dts/qcom/kaanapali-xiaomi-nezha-cn.dtb: /soc@0/phy@9529000: failed to match any schema with compatible: ['qcom,kaanapali-csi2-phy']
   arch/arm64/boot/dts/qcom/kaanapali-xiaomi-nezha-cn.dtb: /soc@0/phy@952b000: failed to match any schema with compatible: ['qcom,kaanapali-csi2-phy']
   arch/arm64/boot/dts/qcom/kaanapali-xiaomi-nezha-cn.dtb: /soc@0/phy@952d000: failed to match any schema with compatible: ['qcom,kaanapali-csi2-phy']
>> arch/arm64/boot/dts/qcom/kaanapali-xiaomi-nezha-cn.dtb: display-controller@9801000 (qcom,kaanapali-dpu): power-domains: [[188, 0], [188, 1]] is too long
   	from schema $id: http://devicetree.org/schemas/display/msm/qcom,sm8650-dpu.yaml
--
   arch/arm64/boot/dts/qcom/kaanapali.dtsi:4258.27-4345.6: Warning (avoid_unnecessary_addr_size): /soc@0/display-subsystem@9800000/dsi@9ac0000: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
   arch/arm64/boot/dts/qcom/kaanapali-xiaomi-nezha-eea.dtb: /soc@0/isp@900b000: failed to match any schema with compatible: ['qcom,kaanapali-camss']
   arch/arm64/boot/dts/qcom/kaanapali-xiaomi-nezha-eea.dtb: /soc@0/phy@9523000: failed to match any schema with compatible: ['qcom,kaanapali-csi2-phy']
   arch/arm64/boot/dts/qcom/kaanapali-xiaomi-nezha-eea.dtb: /soc@0/phy@9525000: failed to match any schema with compatible: ['qcom,kaanapali-csi2-phy']
   arch/arm64/boot/dts/qcom/kaanapali-xiaomi-nezha-eea.dtb: /soc@0/phy@9527000: failed to match any schema with compatible: ['qcom,kaanapali-csi2-phy']
   arch/arm64/boot/dts/qcom/kaanapali-xiaomi-nezha-eea.dtb: /soc@0/phy@9529000: failed to match any schema with compatible: ['qcom,kaanapali-csi2-phy']
   arch/arm64/boot/dts/qcom/kaanapali-xiaomi-nezha-eea.dtb: /soc@0/phy@952b000: failed to match any schema with compatible: ['qcom,kaanapali-csi2-phy']
   arch/arm64/boot/dts/qcom/kaanapali-xiaomi-nezha-eea.dtb: /soc@0/phy@952d000: failed to match any schema with compatible: ['qcom,kaanapali-csi2-phy']
>> arch/arm64/boot/dts/qcom/kaanapali-xiaomi-nezha-eea.dtb: display-controller@9801000 (qcom,kaanapali-dpu): power-domains: [[188, 0], [188, 1]] is too long
   	from schema $id: http://devicetree.org/schemas/display/msm/qcom,sm8650-dpu.yaml
--
   arch/arm64/boot/dts/qcom/kaanapali-mtp-camera-s5kjn5.dtb: /soc@0/isp@900b000: failed to match any schema with compatible: ['qcom,kaanapali-camss']
   arch/arm64/boot/dts/qcom/kaanapali-mtp-camera-s5kjn5.dtb: /soc@0/phy@9523000: failed to match any schema with compatible: ['qcom,kaanapali-csi2-phy']
   arch/arm64/boot/dts/qcom/kaanapali-mtp-camera-s5kjn5.dtb: /soc@0/phy@9525000: failed to match any schema with compatible: ['qcom,kaanapali-csi2-phy']
   arch/arm64/boot/dts/qcom/kaanapali-mtp-camera-s5kjn5.dtb: /soc@0/phy@9527000: failed to match any schema with compatible: ['qcom,kaanapali-csi2-phy']
   arch/arm64/boot/dts/qcom/kaanapali-mtp-camera-s5kjn5.dtb: /soc@0/phy@9529000: failed to match any schema with compatible: ['qcom,kaanapali-csi2-phy']
   arch/arm64/boot/dts/qcom/kaanapali-mtp-camera-s5kjn5.dtb: /soc@0/phy@952b000: failed to match any schema with compatible: ['qcom,kaanapali-csi2-phy']
   arch/arm64/boot/dts/qcom/kaanapali-mtp-camera-s5kjn5.dtb: /soc@0/phy@952d000: failed to match any schema with compatible: ['qcom,kaanapali-csi2-phy']
>> arch/arm64/boot/dts/qcom/kaanapali-mtp-camera-s5kjn5.dtb: display-controller@9801000 (qcom,kaanapali-dpu): power-domains: [[209, 0], [209, 1]] is too long
   	from schema $id: http://devicetree.org/schemas/display/msm/qcom,sm8650-dpu.yaml
>> arch/arm64/boot/dts/qcom/kaanapali-mtp-camera-s5kjn5.dtb: display-controller@9801000 (qcom,kaanapali-dpu): Unevaluated properties are not allowed ('power-domain-names' was unexpected)
   	from schema $id: http://devicetree.org/schemas/display/msm/qcom,sm8650-dpu.yaml

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

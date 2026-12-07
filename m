Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796656970;
	b=AuzeGOd4WQmttiKBvQ2RoHQDY02TySrwKxSXjycjweXyopnWfanJ39WEQ6U7TzmmfztL
	 BXGEZE4ze0VWx+F5VaITPl1hp2Ju4pV3/mWytevt5k+1JtdzZ3Nx96dfd/PNrA1LHyEsW
	 /lBgkhHixcD4eaIDAtmvNfTHSfNjF3naq4ERQhEab1YSbJb25rknCfjMbi5zNJxltGjnb
	 9TY3RQ9lvQ33GlZpbwyx83PYKStSnnsjDfvh033ZT3qI7yfNx1wf24QMz6+bzJDgxh8Wj
	 WYtU8d52pkX9Z/cZpf9q2DTcjQNZNC+weO4waI93hu7teKCC3lqImXgFQyoCCZs4aag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656970;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=rkDYEp8w5JZUdczJHh3YMgJzeCkXQoJmyl6EXdQ4rB0=;
	b=brvF/wnWx0EsZjNCJuXlXg5z6Fhd9/wGVNOIw6hQmvjtk4BJvo5BFqX2ahNr0H0E2+e/
	 ppOhBXtTlS2KqXrhEoFEJhfqu5P/loUDK+MYVL6F/DzezHsoF1XvhTTC1fyLMjfr1MAgL
	 2aVaFLEbfxT0As073bV3hv6T984fsT/aFmnpbafKoQjAbMLfX85SSsNuPCK4xxqDBp7Zu
	 lX0tYAsd7WteHPC/rrQCBXSQ6nyF7Gr6QAFKg61H4YXJXXjOne5/NonTNkChMQlyHJMWl
	 PSOJzhOjuMo8a8/1Sd3mQMOMFclPWL+U449gYbjBBYB+EZQuh9OqK5YSi6C1Rt59EYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CVYO0t24;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27915606A691
	for <oe-kbuild@lists.linux.dev>; Mon,  7 Dec 2026 15:22:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27915606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CVYO0t24
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796656967; x=1828192967;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=rkDYEp8w5JZUdczJHh3YMgJzeCkXQoJmyl6EXdQ4rB0=;
  b=CVYO0t24e2rFpgNfJ2Z7r/7ER8b2btvWIPHBWyiTJmnCdoCK9Md1l/R8
   Dxg50kzuDKEBh5s8XtV4c/BOSienVblP+ihN5VcGre6ONVXUFpPhl6cBh
   /7VL0GsoCX+cmOXxAMvXhicfssZOEXVSbVeMEHgYagE5RbfzRy8tqWQpl
   MQixx+oE/IvGK6wqu8jfCDZHMSkZ3miamooa+KFk8G2ZwrTTPqEP5TBJa
   RVFZhuN+8iMdLEy8vxDg/0UkQa+pqE6xUEdEWBW6m6a39p9/9lxoxIwrt
   Po1b9ws8s18IFertGLfntQBVpp3WmTvLtRnIWZ4ZRzm9+LsycgZyaibiG
   g==;
X-CSE-ConnectionGUID: 142LdHo+SLuWZOblL+Xf/Q==
X-CSE-MsgGUID: rWeU69KzSGKvCLypQJFvcg==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5425913"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5425913"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 07:22:46 -0800
X-CSE-ConnectionGUID: 0yj02iM5TcadzoXmPoH1BQ==
X-CSE-MsgGUID: 0VP7XmHQTf6HoyYUxxG4vQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14519003"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 07 Dec 2026 07:22:44 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaaY6-000000005YQ-29GQ;
	Mon, 07 Dec 2026 15:22:42 +0000
Date: Mon, 07 Dec 2026 16:22:32 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [qcom:arm64-for-7.5 258/364]
 arch/arm64/boot/dts/qcom/sdm670-google-bonito-tianma.dtb: smp2p-lpass
 (qcom,smp2p): 'sleepstate' does not match any of the regexes:
 =?us-ascii?Q?'^master-kernel|slave-kernel|ipa-ap-to-modem|ipa-modem-to-a?=
 =?us-ascii?Q?p|wlan-ap-to-wpss|wlan-wpss-to-ap$',?= '^pinctrl-[0-9]+$'
Message-ID: <20261207162107.jCgl2Dp1-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii

:::::: 
:::::: Manual check reason: "dtcheck: binding changes may go via different trees"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: Richard Acayan <mailingradian@gmail.com>
CC: Bjorn Andersson <andersson@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/qcom/linux arm64-for-7.5
head:   3aacab7e565ecdd591d174b67a33e07d5da23ed5
commit: 2334f8419168336614b03c2279639614e5e94fb1 [258/364] arm64: dts: qcom: sdm670: add adsp
:::::: branch date: 35 hours ago
:::::: commit date: 5 days ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261207/20261207162107.jCgl2Dp1-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261207/20261207162107.jCgl2Dp1-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261207162107.jCgl2Dp1-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
   arch/arm64/boot/dts/qcom/sdm670-google-common.dtsi:50.37-57.5: Warning (unit_address_vs_reg): /chosen/framebuffer@9c000000: node has a unit name, but no reg or ranges property
   arch/arm64/boot/dts/qcom/pm660.dtsi:219.9-228.4: Warning (avoid_unnecessary_addr_size): /soc@0/spmi@c440000/pmic@1: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
   arch/arm64/boot/dts/qcom/sdm670.dtsi:2321.27-2376.6: Warning (avoid_unnecessary_addr_size): /soc@0/display-subsystem@ae00000/dsi@ae96000: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
>> arch/arm64/boot/dts/qcom/sdm670-google-bonito-tianma.dtb: smp2p-lpass (qcom,smp2p): 'sleepstate' does not match any of the regexes: '^master-kernel|slave-kernel|ipa-ap-to-modem|ipa-modem-to-ap|wlan-ap-to-wpss|wlan-wpss-to-ap$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/soc/qcom/qcom,smp2p.yaml
>> arch/arm64/boot/dts/qcom/sdm670-google-bonito-tianma.dtb: power-management@c300000 (qcom,sdm670-aoss-qmp): compatible:0: 'qcom,sdm670-aoss-qmp' is not one of ['qcom,eliza-aoss-qmp', 'qcom,glymur-aoss-qmp', 'qcom,hawi-aoss-qmp', 'qcom,kaanapali-aoss-qmp', 'qcom,maili-aoss-qmp', 'qcom,milos-aoss-qmp', 'qcom,nord-aoss-qmp', 'qcom,qcs615-aoss-qmp', 'qcom,qcs8300-aoss-qmp', 'qcom,qdu1000-aoss-qmp', 'qcom,sa8255p-aoss-qmp', 'qcom,sa8775p-aoss-qmp', 'qcom,sar2130p-aoss-qmp', 'qcom,sc7180-aoss-qmp', 'qcom,sc7280-aoss-qmp', 'qcom,sc8180x-aoss-qmp', 'qcom,sc8280xp-aoss-qmp', 'qcom,sdx75-aoss-qmp', 'qcom,sdm845-aoss-qmp', 'qcom,sm6350-aoss-qmp', 'qcom,sm7150-aoss-qmp', 'qcom,sm8150-aoss-qmp', 'qcom,sm8250-aoss-qmp', 'qcom,sm8350-aoss-qmp', 'qcom,sm8450-aoss-qmp', 'qcom,sm8550-aoss-qmp', 'qcom,sm8650-aoss-qmp', 'qcom,sm8750-aoss-qmp', 'qcom,x1e80100-aoss-qmp']
   	from schema $id: http://devicetree.org/schemas/soc/qcom/qcom,aoss-qmp.yaml
>> arch/arm64/boot/dts/qcom/sdm670-google-bonito-tianma.dtb: /soc@0/power-management@c300000: failed to match any schema with compatible: ['qcom,sdm670-aoss-qmp', 'qcom,aoss-qmp']
   arch/arm64/boot/dts/qcom/sdm670-google-bonito-tianma.dtb: /soc@0/remoteproc@62400000: failed to match any schema with compatible: ['qcom,sdm670-adsp-pas']
--
   arch/arm64/boot/dts/qcom/sdm670-google-common.dtsi:50.37-57.5: Warning (unit_address_vs_reg): /chosen/framebuffer@9c000000: node has a unit name, but no reg or ranges property
   arch/arm64/boot/dts/qcom/pm660.dtsi:219.9-228.4: Warning (avoid_unnecessary_addr_size): /soc@0/spmi@c440000/pmic@1: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
   arch/arm64/boot/dts/qcom/sdm670.dtsi:2321.27-2376.6: Warning (avoid_unnecessary_addr_size): /soc@0/display-subsystem@ae00000/dsi@ae96000: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
>> arch/arm64/boot/dts/qcom/sdm670-google-sargo.dtb: smp2p-lpass (qcom,smp2p): 'sleepstate' does not match any of the regexes: '^master-kernel|slave-kernel|ipa-ap-to-modem|ipa-modem-to-ap|wlan-ap-to-wpss|wlan-wpss-to-ap$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/soc/qcom/qcom,smp2p.yaml
>> arch/arm64/boot/dts/qcom/sdm670-google-sargo.dtb: power-management@c300000 (qcom,sdm670-aoss-qmp): compatible:0: 'qcom,sdm670-aoss-qmp' is not one of ['qcom,eliza-aoss-qmp', 'qcom,glymur-aoss-qmp', 'qcom,hawi-aoss-qmp', 'qcom,kaanapali-aoss-qmp', 'qcom,maili-aoss-qmp', 'qcom,milos-aoss-qmp', 'qcom,nord-aoss-qmp', 'qcom,qcs615-aoss-qmp', 'qcom,qcs8300-aoss-qmp', 'qcom,qdu1000-aoss-qmp', 'qcom,sa8255p-aoss-qmp', 'qcom,sa8775p-aoss-qmp', 'qcom,sar2130p-aoss-qmp', 'qcom,sc7180-aoss-qmp', 'qcom,sc7280-aoss-qmp', 'qcom,sc8180x-aoss-qmp', 'qcom,sc8280xp-aoss-qmp', 'qcom,sdx75-aoss-qmp', 'qcom,sdm845-aoss-qmp', 'qcom,sm6350-aoss-qmp', 'qcom,sm7150-aoss-qmp', 'qcom,sm8150-aoss-qmp', 'qcom,sm8250-aoss-qmp', 'qcom,sm8350-aoss-qmp', 'qcom,sm8450-aoss-qmp', 'qcom,sm8550-aoss-qmp', 'qcom,sm8650-aoss-qmp', 'qcom,sm8750-aoss-qmp', 'qcom,x1e80100-aoss-qmp']
   	from schema $id: http://devicetree.org/schemas/soc/qcom/qcom,aoss-qmp.yaml
>> arch/arm64/boot/dts/qcom/sdm670-google-sargo.dtb: /soc@0/power-management@c300000: failed to match any schema with compatible: ['qcom,sdm670-aoss-qmp', 'qcom,aoss-qmp']
   arch/arm64/boot/dts/qcom/sdm670-google-sargo.dtb: /soc@0/remoteproc@62400000: failed to match any schema with compatible: ['qcom,sdm670-adsp-pas']

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796852103;
	b=1zcVGR6SH0fOzI9jZH+o9kUC1FRr7QMYIj2mVBMzGGP2GzQA4IKkQIBXJxF5tpw3rIzk
	 f3U3SiYH0ClvE9WvhS9rE6meZ17rnpyWwp5vSJfpQQ4EanJRH9G4CCpMrO61eCFUEMgSR
	 QYb6e0tKAhEJ9+PmbRhDGOwkpwNEeYO3Bv2GKUi63kPjnggK31YVM/8tFfSlPg8xGIAQz
	 rdF31YqLCPCZ2TzzU8D6c5WMtrlFsWUVigzWlSFQiURf2Sc79FN2kwDiO4sG21w0DpY1d
	 OyuiOj69+eMrduMzQBLIsuE+EADpkqLuhGRW6L+4m3mi/5bFyzha8zHlOoIlGaoz3LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796852103;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=ogUv1AB95Nr3YmwsX6ZRGAqOlECKjWeu5uWMNk/kfP0=;
	b=RBbeODlEMM2GMZf0NJQBKR6a1MNdF+v8YLrmG6xhKQ/DeHwRZ58HkuVXYkGoRzm6zpHv
	 6N+XX1wnCJPIMtHp1ZvXyPSHqM+usuq6NPJcJQhBGAHbZr9i0hGiUuDzePtwWO8hm3Rfo
	 TlTBimJx/BjWdH3OtQFafdLY9eBR64Ul1uoGm776nRoIHBp5gbRJjjfW1rM8M3gWE3xVL
	 mxLH9VMBvNQVEwM8MoTXaBjZHaVLPSPlqFIW37yBPrx6NH+5OEf/pQtq4Sxfsvbdsbhwv
	 3tsBi7JJGNm2aYQRvDDOF24K+FDZqiQEev4xMw7N5US6F63cRACfKfRTn5jqKBSjGlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=n9G71bzM;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80D18606A31D
	for <oe-kbuild@lists.linux.dev>; Wed,  9 Dec 2026 21:35:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80D18606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=n9G71bzM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796852103; x=1828388103;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=ogUv1AB95Nr3YmwsX6ZRGAqOlECKjWeu5uWMNk/kfP0=;
  b=n9G71bzMigGn+p3pmXxpvM7LYPcCg+2EyzVqOMgJYxetpm22ofxolegV
   Z/TPU/x2YSjxvFjf6Ahe58PrMhcz2gfbCL9G0jI7RNOPViLZkIfAqu+sV
   BDxLm/pGf5VQEhYyUzuVmZfIkfRD4ZMNZyYo1powfllbe+4W3pgpy91L0
   N053dQqrmMREftfywJWonJcnLtXHWGGA49o++ZbtdBY13784gPiFykIBX
   lxNydoe68pV/vLwrK9RB3wSdW6OPTw2SDsDGk70oyVBdHteFiz9Og4teg
   nAY+1wgbyLFSAV0eRcN2FR6aocNZHP94ylApwP7jp5eiuym0Iy8aYYQyw
   w==;
X-CSE-ConnectionGUID: t+WbXFJGQoGFyQPez5iD7Q==
X-CSE-MsgGUID: 1GoFfUHoSQuMNn4+eETSaA==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5851273"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5851273"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 13:35:02 -0800
X-CSE-ConnectionGUID: euRHBT9GRMGnHKAvwmUTmg==
X-CSE-MsgGUID: 3jxA9oHJRs2jQq1q8VQ+0w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="17029487"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 09 Dec 2026 13:35:01 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbPJS-000000001Kt-3N4D;
	Wed, 09 Dec 2026 21:34:58 +0000
Date: Wed, 09 Dec 2026 22:34:45 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [qcom:arm64-for-7.5 258/391]
 arch/arm64/boot/dts/qcom/sdm670-google-bonito-tianma.dtb: smp2p-lpass
 (qcom,smp2p): 'sleepstate' does not match any of the regexes:
 =?us-ascii?Q?'^master-kernel|slave-kernel|ipa-ap-to-modem|ipa-modem-to-a?=
 =?us-ascii?Q?p|wlan-ap-to-wpss|wlan-wpss-to-ap$',?= '^pinctrl-[0-9]+$'
Message-ID: <20261209222716.qk7IC0px-lkp@intel.com>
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
head:   3992fe79694c1f69e85c1e23d2669824d0b2a9c5
commit: 2334f8419168336614b03c2279639614e5e94fb1 [258/391] arm64: dts: qcom: sdm670: add adsp
:::::: branch date: 3 hours ago
:::::: commit date: 7 days ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261209/20261209222716.qk7IC0px-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261209/20261209222716.qk7IC0px-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261209222716.qk7IC0px-lkp@intel.com/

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

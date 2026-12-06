Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556538;
	b=c/nuq6V3el+KMOly0JrKDr9bm9So5YRNmK/gnkKPpQlpKOfFBAiPdvK8DFuQ5JrNRfaY
	 LnC0+G2rSdHPr7ZIw5I7Tvt+8AOjgopU/uf3rwAMQzDUmj+H4zhOkAUahyz/KCThLpHJm
	 CIjezG1/YjPn4M6g/KLBHjFy2tBqbcXoCpwhw9XbaSbc2Bt0XWw9mc/9nmE58JJUWCDIL
	 fUWoWr9D9AI8zktWdXdVKUTaU061Zn+DeSSuphtQVcj8nqr2C+WY+XK1ymFBHh9osZflg
	 oeg6mXypTWIQXeHf8glyjreQZyDjM54pAn03fiYfHj+Z3Yl6kKDChXp9CSOBOXnE1zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556538;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=HouisYFty30/xmv2BRi0tAAoyNKCVYIg4ZxMIB2Ac2c=;
	b=YTKbPY+uf7bUa6udbTNZICNoGoWvEvWTzI31PYkl8yoQzIotdMzLIHInKf0PT9SrXaPV
	 Ry3eogZ4NcTMAtHHsl+IQ/jAUJZ6Xs8aXwOBGYrVFTJKhrE0Rcis4eSMxjymzh1TcxiCW
	 2woP4MZuANsnEf+kTpyrj/1tnSfY15JzGRa21zIZ0xgKCY0c0DqhNJhn0g8HttTyT+xFJ
	 Vsdgj9eHOLm+62LkFvlDjVIek6dq0Be9yu4MA3eQGM/6OKO16LNBeOQiO9MXMn5ZaRLMJ
	 Sr2pPKNnZLR1KMkblAxhNJhPOxFWjhgtGW9OB2IlCKGxX/Feo5ZR87QMurrVtSfuYKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="HRA/1MTw";
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60A68606A680
	for <oe-kbuild@lists.linux.dev>; Sun,  6 Dec 2026 11:28:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60A68606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HRA/1MTw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556538; x=1828092538;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=HouisYFty30/xmv2BRi0tAAoyNKCVYIg4ZxMIB2Ac2c=;
  b=HRA/1MTw33D3XrcUU7Qp/9nY47mT35FGV3ezwCfBZp+ru2sd5ZHTw+B9
   bYTFTd5a+qDEm7IHQKBL/R8YScFZ4XFJoL40nM5ZMe3i8sPOOrsPhniZi
   EO3K7m+zy2D5ADQ4FKLfuxJ896Ff61R3iX2pXyIJJE589QXK+8tVpwOXr
   Cli2n8ADvIa9x0Hx+07HPt+sw/BY4/7AFFsAGPs9NW8U7CBUldWDBQyV2
   4w2goVNOMdVMGBdvgDWjD0GSWNqku06BQiZfIi+REMND6e/obZ5Ye2Rtp
   NHRlqdQVVnz566yuf6u8ADuScloE+GkH3IFJUeBUYQ8hb9khstN93/GZe
   Q==;
X-CSE-ConnectionGUID: tFSUr4HpSB+PKDSj/iMyYQ==
X-CSE-MsgGUID: Vu8AoF8fTaKN6Gs/rKVhaw==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5498703"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5498703"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:28:55 -0800
X-CSE-ConnectionGUID: T/M2DECzQJWTUzWjpNKv0A==
X-CSE-MsgGUID: GwcqeCBITbyl+0fXUrVQGg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14804111"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 06 Dec 2026 03:28:55 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaAQH-000000004wc-0Vls;
	Sun, 06 Dec 2026 11:28:53 +0000
Date: Sun, 06 Dec 2026 12:28:48 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [qcom:arm64-for-7.5 258/363]
 arch/arm64/boot/dts/qcom/sdm670-google-bonito-tianma.dtb: smp2p-lpass
 (qcom,smp2p): 'sleepstate' does not match any of the regexes:
 =?us-ascii?Q?'^master-kernel|slave-kernel|ipa-ap-to-modem|ipa-modem-to-a?=
 =?us-ascii?Q?p|wlan-ap-to-wpss|wlan-wpss-to-ap$',?= '^pinctrl-[0-9]+$'
Message-ID: <20261205104930.yizoXtsn-lkp@intel.com>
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
head:   286c11fc35dcd121fed499cbab4ca5f0dbc9f35d
commit: 2334f8419168336614b03c2279639614e5e94fb1 [258/363] arm64: dts: qcom: sdm670: add adsp
:::::: branch date: 11 hours ago
:::::: commit date: 2 days ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261205/20261205104930.yizoXtsn-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261205/20261205104930.yizoXtsn-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261205104930.yizoXtsn-lkp@intel.com/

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

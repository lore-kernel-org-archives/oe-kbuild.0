Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796629719;
	b=siyN11NcX8hSn7LQ44rdq9CtcgWD7MZE269tS1KuSKP07vqJGt1eW5uM5d7OieQ3n+z9
	 0OKKI80B1byynsNTpKVeQapV6vlFNfeGhuA/HHXqmf7dqCw1P0nHmEBum8MY5HfyYc0oV
	 Uz2S8/ygKw4VqWEbUIwa3oRkRgBoevW2j++jQ2RaAHiPSDDts0+0M0bmriFe31TBtH0+Z
	 /xW+a9HZFM9Xb7h0StqZdM0LP2yKmflgnnn5c92EgIT844e5IcMLAkLV4Z1wHIQE9oOJT
	 zkRd/m9eDkUPhJKUP5+2BgT3ERLKQCO1ixs3vpzakYyjRyOnOAFzadsuFwE0gsbkpvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796629719;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=RX0Uyr7OP73l0AgF6Q3q7IE3AFETSJbeZOn/GSce2k8=;
	b=F1awSuritX+xl/dRawMWT8KjpYi+qLFRlY6tuomNx9UxRe4VnSk2vq2MZ/yZT80X5Ja1
	 nhYTAJ0/aHfVNL89uXWIWElSTC5RwlBqWOiVbMQl7OVgzFmLIB4hEvOeGYjyxJ42fkdCP
	 yJMO8tMypb8SycT1MJWnu330hY/NVzYIBlEJkrGS3Lg4ayBy9TUOL7JXIbAhTHRdyLwOY
	 yIzBj+JRa392CgEUFiUsNUt2L3XVhCN+660ggNtRU/4+rqHzD5PzcAzcUo1DRC0Vel23M
	 a9U+8oy2iBm8bxlnvUJA9mY0t9H2Gp1bInuPG8nG8bXh9OqAErBqvl1XppNkz42WCxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=icqmIxGz;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF4C0606A681
	for <oe-kbuild@lists.linux.dev>; Mon,  7 Dec 2026 07:48:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF4C0606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=icqmIxGz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796629718; x=1828165718;
  h=date:from:to:cc:subject:message-id;
  bh=RX0Uyr7OP73l0AgF6Q3q7IE3AFETSJbeZOn/GSce2k8=;
  b=icqmIxGz48nMIUevTHIJuNmrmMOMyeXifH31/BqaOXQc7Xh+d9/xc4qj
   RQdxCsEHtbi11bCPS1n3ZkLg4I8Lk+wML2mfz5cIDa7BWdx8/A9+7XSgQ
   D6ezEM1rPOEYAGyir2FErAcliX5MHyMUIrApbar3A2Z3YlTdYyQlZGejg
   oW0AEfI7pi9f0NOnznfoLlk9DmqLVAcmDt/sktKeW6xxmHNh1+UPAyeFL
   M81QFNMRcQ3rI9QYnKAcSAn8TDzxif8Ivd3RTFs84YpNsrM4/Wja8SJxV
   x33ENtw1T0oedvQeNrlwyl6S4U/DQ/o6pnMb03fDPu7JPz/ZOUdXJi2/d
   g==;
X-CSE-ConnectionGUID: DCXlEMJXSHai9Dg2rQms1A==
X-CSE-MsgGUID: x5dGmGhkSy660PcbL/nFKQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5435661"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5435661"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 23:48:37 -0800
X-CSE-ConnectionGUID: VqfsHfSJSxmMxjjF0s/lIw==
X-CSE-MsgGUID: 2j5Tr52bTgqxvJYTG6IlTQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="15140474"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa001.fm.intel.com with ESMTP; 06 Dec 2026 23:48:36 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaTSc-000000005Pg-1WhO;
	Mon, 07 Dec 2026 07:48:34 +0000
Date: Mon, 07 Dec 2026 08:48:22 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [qcom:arm64-for-7.5 232/364]
 arch/arm64/boot/dts/qcom/lemans-sa8255p-ride.dtb: /soc@0/phy@8901000: failed
 to match any schema with compatible: ['qcom,sa8255p-dwmac-sgmii-phy']
Message-ID: <20261207084446.fFqmU0mQ-lkp@intel.com>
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
TO: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
CC: Bjorn Andersson <andersson@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/qcom/linux arm64-for-7.5
head:   3aacab7e565ecdd591d174b67a33e07d5da23ed5
commit: 88b58557a2661f7139b2f55351ef670ae68faa1c [232/364] arm64: dts: qcom: lemans-sa8255p: add ethernet nodes
:::::: branch date: 27 hours ago
:::::: commit date: 4 days ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261207/20261207084446.fFqmU0mQ-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261207/20261207084446.fFqmU0mQ-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261207084446.fFqmU0mQ-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
   arch/arm64/boot/dts/qcom/lemans.dtsi:3532.28-3563.6: Warning (avoid_unnecessary_addr_size): /soc@0/display-subsystem@ae00000/dsi@ae94000: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
   arch/arm64/boot/dts/qcom/lemans.dtsi:3565.28-3596.6: Warning (avoid_unnecessary_addr_size): /soc@0/display-subsystem@ae00000/dsi@ae96000: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
>> arch/arm64/boot/dts/qcom/lemans-sa8255p-ride.dtb: /soc@0/phy@8901000: failed to match any schema with compatible: ['qcom,sa8255p-dwmac-sgmii-phy']
   arch/arm64/boot/dts/qcom/lemans-sa8255p-ride.dtb: /soc@0/phy@8902000: failed to match any schema with compatible: ['qcom,sa8255p-dwmac-sgmii-phy']

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796866888;
	b=DLwgYOGfTGbWC2SnHOn54E38nIxtqQRx5SvCbyBaF6nRN258cVpPfsIPyCDh+SAGtGUv
	 tMr9WmFGN0ZC4s5Kg5ezUe8ZiBdJvQcXyW0nRJsJi9/gJh8pukFHY9LmS78PAbeM4VxAl
	 ilRMwGvk8EPCbxepNFmTxawBks54J6zcpDEfGP93KcAFkZnbaII9pbgevqnnseUJxeZ/b
	 Rmk3LITmYiqfaiN4CZS6kMdAFLbRAQGMPO0qF9QGDuG/dZ9UvbJ6/Gn7zThmUxOiV0VY9
	 T4Cz91KjS3fQD5Rvud3mfKYwfhqJlPwnSlqLnayIPRIfpjIcoCa/pDjyMsnWPWf+/KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796866888;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=3+3q+CDQFsU+k3mIvPjJOcr6wJGAXbo8W0fdB560alQ=;
	b=fioIr4NkVA8alZGInztNMCCLvi9YFhp1rQKmlZUyURK7PH8c5Dz5vUi0Bt9cxSxUWsBK
	 sn8OhtN91WcFNBWhCCG69tFdbaren4z4JmqTLLrQAx2iE6pS0Syss1lfmaVv4zGsARz10
	 TSqD2V5j0DavD6JylOmkwhlyRhXW36Lxj9fgz9V2WBkRNboX3SeUwj1ZB3jVQ7vAPWYlK
	 sYKKNRbu9sizlhYVwwNE0pqFzxY+cctgOPBCtkBTyguc0GIHkbFaTzP5uOzZls+wfqSIs
	 xtzeDjSAHebF3e6X0ILZetjaQIIcan4DfKhI6lMWjUV+eY3xnNZfl5X37XNdZRlGeJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lbYPD0XV;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50D67606A31A
	for <oe-kbuild@lists.linux.dev>; Thu, 10 Dec 2026 01:41:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50D67606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lbYPD0XV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796866887; x=1828402887;
  h=date:from:to:cc:subject:message-id;
  bh=3+3q+CDQFsU+k3mIvPjJOcr6wJGAXbo8W0fdB560alQ=;
  b=lbYPD0XV0ivvuRZa/LO1i5c4xD8OuWkhOlrFs+55l3IhGQ4xe3MV4fpM
   mw5ZsCVeSAyCJv67Eh7ZY8CAWI4cynxC7mfpjQO6adhMGWc54R8tETM8N
   8LfjtxZvGXkjbmh4gVdJpgSZIORAxVRFOaNQoYGSyxydeWZAwdv9WGrz/
   RcB1fLaGjmrcuoHc8zwmhi7Qjnr8OALnKfFHwJuKGB5zlP+fg8/9dQ8sf
   1kCvJ1ulNlhcoesG3vbNh9Pddqd+Y/xXIjZ1Lx1pr2mAhAC68nye4i/j2
   E1GisR5VP1KVCs95wXZHpk4POeMkYPrwCwP0WIURNLJMLuq9neTUFW5Lb
   w==;
X-CSE-ConnectionGUID: 6Le/dkJ3QNOdPZTBcSSXhw==
X-CSE-MsgGUID: nfvV2iMdQU6h7/3QXt0nKw==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5795683"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5795683"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 17:41:14 -0800
X-CSE-ConnectionGUID: DVz3o8c/Q1aDU57Y0HlcDA==
X-CSE-MsgGUID: 1cHcLnVwQFqCn2zQSmTsCQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="6939598"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 09 Dec 2026 17:41:12 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbT9i-000000001PR-18KK;
	Thu, 10 Dec 2026 01:41:10 +0000
Date: Thu, 10 Dec 2026 02:40:23 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [qcom:arm64-for-7.5 245/391]
 arch/arm64/boot/dts/qcom/kaanapali-mtp-camera-s5kjn5.dtb: /soc@0/isp@900b000:
 failed to match any schema with compatible: ['qcom,kaanapali-camss']
Message-ID: <20261210023520.VXCuMOMu-lkp@intel.com>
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
CC: "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>
CC: Abel Vesa <abel.vesa@oss.qualcomm.com>
CC: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
CC: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/qcom/linux arm64-for-7.5
head:   3992fe79694c1f69e85c1e23d2669824d0b2a9c5
commit: 807dfb950e3e4f447b7e75db8afaea8c20580e34 [245/391] arm64: dts: qcom: kaanapali-mtp-camera-s5kjn5: Add DT overlay
:::::: branch date: 7 hours ago
:::::: commit date: 7 days ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261210/20261210023520.VXCuMOMu-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261210/20261210023520.VXCuMOMu-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261210023520.VXCuMOMu-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
>> arch/arm64/boot/dts/qcom/kaanapali-mtp-camera-s5kjn5.dtb: /soc@0/isp@900b000: failed to match any schema with compatible: ['qcom,kaanapali-camss']
>> arch/arm64/boot/dts/qcom/kaanapali-mtp-camera-s5kjn5.dtb: /soc@0/phy@9523000: failed to match any schema with compatible: ['qcom,kaanapali-csi2-phy']
   arch/arm64/boot/dts/qcom/kaanapali-mtp-camera-s5kjn5.dtb: /soc@0/phy@9525000: failed to match any schema with compatible: ['qcom,kaanapali-csi2-phy']
   arch/arm64/boot/dts/qcom/kaanapali-mtp-camera-s5kjn5.dtb: /soc@0/phy@9527000: failed to match any schema with compatible: ['qcom,kaanapali-csi2-phy']
   arch/arm64/boot/dts/qcom/kaanapali-mtp-camera-s5kjn5.dtb: /soc@0/phy@9529000: failed to match any schema with compatible: ['qcom,kaanapali-csi2-phy']
>> arch/arm64/boot/dts/qcom/kaanapali-mtp-camera-s5kjn5.dtb: /soc@0/phy@952b000: failed to match any schema with compatible: ['qcom,kaanapali-csi2-phy']
>> arch/arm64/boot/dts/qcom/kaanapali-mtp-camera-s5kjn5.dtb: /soc@0/phy@952d000: failed to match any schema with compatible: ['qcom,kaanapali-csi2-phy']

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

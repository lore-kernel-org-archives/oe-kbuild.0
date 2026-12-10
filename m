Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796882845;
	b=QOgaEYD+vE4POVmifFTVyo5Rnu59n5lC1NTDXVf/zLqq6cV1lYdff3UixJJSxCjqdSXD
	 ytFerZBEuW3IdjTUq/eE4mLFsKKGwZ5tD06iCsrr+A5e28Q7cJQ+VVeW9Dc647Sxk/TkC
	 vnSf578swQsWFjCJNUHywX/Fz4IDJ6fA5Y0V5Ze2Z8usXfIQ/HxktrPVx2EmNaInL25uo
	 99FW0/PhVIqoevNt1RsyK3rkCzr2gYmNZAOr9yaDlBDf/l8SxnAJt7zvrAdXz/JkFj6BZ
	 SynXTr5RGvwcTOwiItKGLGF5KKSEELDxdpOwpSwz9FvQDswan5N6J2H/fKY7capauvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796882845;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=jRLmJnaBW72INFarvp5XqARPGFtNvaxsoOIpkA53kMw=;
	b=aBX1I8X2v6ditKmnhRbMLRsVOkh8gB/8D9f7eSY41iiQoAVczQDfUnWx5S/sJao1iBiR
	 jssXYyQknH0BcvZaCh4VXBaRsMz+gVBe2Zyy6sMVpcT6rSQ6FqyVHfuhAIp0jtZrTvqq3
	 AeTMhd5OX2ogPDjd6sQ2UoJoJdP9DgUIk4k2YeCAz2Zq6jKgeq/9+kWahfmXseACWACwu
	 XsIDYFrA3cL2ST/UJbK/nHavPPPw7fS1QH3eeacJtLy+gi/MJFLFvPLxUFjk09NjoVOXA
	 7xJrsajrbyTYhn49PpwEllV1iq6/D012TbJ/PKgImO5/PA6qym9Ze8LS0KeiFTCCo+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aRUmo9NB;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F9E1606A33B
	for <oe-kbuild@lists.linux.dev>; Thu, 10 Dec 2026 06:07:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F9E1606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aRUmo9NB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796882840; x=1828418840;
  h=date:from:to:cc:subject:message-id;
  bh=jRLmJnaBW72INFarvp5XqARPGFtNvaxsoOIpkA53kMw=;
  b=aRUmo9NB4phtItn21ATWz4lXssEwo7VVGLxPpdyqrzSuQEOGp5Ssgg2H
   1t8XWr4Ukt5R//vDwkBCKUOSgKS6J7M7RkflD+fcqpifQu3S4VbTM6JuN
   320KSUaYaF8axbgMaTAQMkg285TDDFZv1odVTzsHCUBMLeyv6t6AhsFel
   fg6s62eEpA16xUbon0L21bd0SlEF7wcbmTJteZknmElX92VNPXpXXVMpR
   OnnUaSeQ9ICwCMrC9VgOsWvSohj/fbJkL9cxmbkzsmIdlfnntSceUq0oA
   dUcmxtb74ZNnR9aKRhAQfLMYtGG2wRoUoFEC9bkEmIUd4J7pEd8x8sPI9
   g==;
X-CSE-ConnectionGUID: CnA+iN1ZQIKd88NdDkVKMA==
X-CSE-MsgGUID: C9+/QpnfS+adNYTxzWLcTQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5882836"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5882836"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 22:07:20 -0800
X-CSE-ConnectionGUID: 731DP9UMTdeLCoUMg+o4Mw==
X-CSE-MsgGUID: eUpZiv6ESqyuhTnuPQT7zA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15293410"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 09 Dec 2026 22:07:19 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbXJE-000000001S7-26Do;
	Thu, 10 Dec 2026 06:07:16 +0000
Date: Thu, 10 Dec 2026 07:06:57 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [qcom:arm64-for-7.5 160/391]
 arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a14-ux3407na.dtb:
 /soc@0/clock-controller@15220000: failed to match any schema with compatible:
 ['qcom,glymur-av1ecc']
Message-ID: <20261210065824.HV71FEcH-lkp@intel.com>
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
TO: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
CC: Bjorn Andersson <andersson@kernel.org>
CC: Abel Vesa <abel.vesa@oss.qualcomm.com>
CC: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/qcom/linux arm64-for-7.5
head:   3992fe79694c1f69e85c1e23d2669824d0b2a9c5
commit: 317a30a3e423c411c3a5d80584e056704d6eb649 [160/391] arm64: dts: qcom: glymur: Add support for AV1E clock controller
:::::: branch date: 11 hours ago
:::::: commit date: 4 weeks ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261210/20261210065824.HV71FEcH-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261210/20261210065824.HV71FEcH-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261210065824.HV71FEcH-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
>> arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a14-ux3407na.dtb: /soc@0/clock-controller@15220000: failed to match any schema with compatible: ['qcom,glymur-av1ecc']
--
>> arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dtb: /soc@0/clock-controller@15220000: failed to match any schema with compatible: ['qcom,glymur-av1ecc']
--
>> arch/arm64/boot/dts/qcom/glymur-crd.dtb: /soc@0/clock-controller@15220000: failed to match any schema with compatible: ['qcom,glymur-av1ecc']
--
>> arch/arm64/boot/dts/qcom/glymur-hp-elitebook-x-g2q.dtb: /soc@0/clock-controller@15220000: failed to match any schema with compatible: ['qcom,glymur-av1ecc']
--
>> arch/arm64/boot/dts/qcom/glymur-lenovo-yoga-slim7x.dtb: /soc@0/clock-controller@15220000: failed to match any schema with compatible: ['qcom,glymur-av1ecc']
--
>> arch/arm64/boot/dts/qcom/glymur-qcb.dtb: /soc@0/clock-controller@15220000: failed to match any schema with compatible: ['qcom,glymur-av1ecc']
--
>> arch/arm64/boot/dts/qcom/kalambo-crd.dtb: /soc@0/clock-controller@15220000: failed to match any schema with compatible: ['qcom,glymur-av1ecc']
--
>> arch/arm64/boot/dts/qcom/mahua-crd.dtb: /soc@0/clock-controller@15220000: failed to match any schema with compatible: ['qcom,glymur-av1ecc']
--
>> arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dtb: /soc@0/clock-controller@15220000: failed to match any schema with compatible: ['qcom,glymur-av1ecc']

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

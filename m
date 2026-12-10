Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796923298;
	b=cp/CkwFFFQCqPpfxl3JBCSdkS6RL2qElCB2aX/ePmJQ0OcU4fMnFRvB3zGvsrx3NJrrs
	 7NTCLX4H8e85qLJ6NF9YU1FY9ITFX9+LvajbdmtgiddbrRsbLcgrSyerf8Y+uZD/ROqsh
	 o6m6NCqmLgftAJz/nyY95Ah2Vo9fqVD8zMZCy/ZMYlt/ZEq7by9F7kmEanhjeYTxNVFzn
	 fdynDZfyNc9DLikusBtRQ1wzBwl9J0rlsY6UYeRQuUkCRvNDlig/LrEPhLt6MZxtuyESU
	 sVidQ+2ALCh7em9gyphVOeLuRJ5XKJmgrBMP/wRfGqGIjtSuhCWfKqhXrECxIA5ugFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796923298;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=7xg8SIsxKsHaXCFlAqA++l8WCuzbBXWIksYgXiYw0Gk=;
	b=N576VjG9/s7edxDBAw23rHKEYME0GjAQV1gCNl7fQpchElKTM/K/FF775CfybBcPjmiq
	 /jUHRiUnSVLh0cYQXusqx5fSvyKd5q4dlqA29/ntaYRX2lBUkiehr06XjQAOg7LV5tBoE
	 HoVn/D16Jsmg//begqN/ljlKo30nzzHr/Oibf0NNRTGqTaNA33MUNiMZgP9YbAs6hrxLD
	 opiCyL1iOzKmy6RuLzuGBzzE6KFFahAAdAtkJDRsHZSDG1xEFmOvSfSY4vaFmMeYDKMuv
	 gihZTOaWfNDWBTU3R9Ox192UqI6V3g5GlrJzLfahRDrp485KQ1i70kxcX1qIK9cLAHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SacrnIJ8;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1C82606A31A
	for <oe-kbuild@lists.linux.dev>; Thu, 10 Dec 2026 17:21:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1C82606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SacrnIJ8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796923298; x=1828459298;
  h=date:from:to:cc:subject:message-id;
  bh=7xg8SIsxKsHaXCFlAqA++l8WCuzbBXWIksYgXiYw0Gk=;
  b=SacrnIJ86ETLBh/JPlHtJX1XYl0mc42f9/+qtjXrtdFJxAeE7MzaZ14H
   pRpVJAAGXoldvskrO+jzxXptV9v9M+iMYSSLb3Cs9dmykdG8BrpKBbQ++
   c8nGcxQhyR2GsbBjbQNVkZHxv3/Az8jbU3pShWvryJoxHrYMGeV9Nwbly
   M2WWZhsVKNXCtYeOFTZB4YeKn6eZLvwjzY/j6W5B5hL/GzqfU48zmb5YT
   SnxDGQkMyjVHnpBwyWyrVmg1gq6DTfkiCfS3YP4r8PwnqDH/JHin+1Jay
   BGvPv0LAzHtp7txvePIqWky5cRmJExcRkBlxuRNZRapjal2t+hFSvVgZe
   g==;
X-CSE-ConnectionGUID: UX/9RVKdRzSwuSz956KaUw==
X-CSE-MsgGUID: /LHBGtnlSRm4TwNFvPzfbw==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5944307"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5944307"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 09:21:30 -0800
X-CSE-ConnectionGUID: KZoBp599SAGfIQUe9qKrFQ==
X-CSE-MsgGUID: vzHYj1MQRKy012lbiyurfg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="15745309"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 10 Dec 2026 09:21:29 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbhpf-000000001aJ-0grf;
	Thu, 10 Dec 2026 17:21:27 +0000
Date: Thu, 10 Dec 2026 18:21:16 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [qcom:arm64-for-7.5 376/391]
 arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao.dtb: pmic-glink
 (xiaomi,taoyao-pmic-glink): compatible: 'oneOf' conditional failed, one must
 be fixed:
Message-ID: <20261210181725.Lcua1emJ-lkp@intel.com>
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
TO: Stanislav Zaikin <zstaseg@gmail.com>
CC: Bjorn Andersson <andersson@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/qcom/linux arm64-for-7.5
head:   3992fe79694c1f69e85c1e23d2669824d0b2a9c5
commit: 9e0036354a8944186895c37d24a01621054c262c [376/391] arm64: dts: qcom: sm7325-xiaomi-taoyao: switch to device-specific pmic-glink compatible
:::::: branch date: 22 hours ago
:::::: commit date: 24 hours ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261210/20261210181725.Lcua1emJ-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261210/20261210181725.Lcua1emJ-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261210181725.Lcua1emJ-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
   arch/arm64/boot/dts/qcom/kodiak.dtsi:5515.26-5590.6: Warning (avoid_unnecessary_addr_size): /soc@0/display-subsystem@ae00000/dsi@ae94000: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
>> arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao.dtb: pmic-glink (xiaomi,taoyao-pmic-glink): compatible: 'oneOf' conditional failed, one must be fixed:
   	['xiaomi,taoyao-pmic-glink', 'qcom,qcm6490-pmic-glink', 'qcom,pmic-glink'] is too long
   	'xiaomi,taoyao-pmic-glink' is not one of ['qcom,glymur-pmic-glink', 'qcom,kaanapali-pmic-glink', 'qcom,qcm6490-pmic-glink', 'qcom,sc8180x-pmic-glink', 'qcom,sc8280xp-pmic-glink', 'qcom,sm8350-pmic-glink', 'qcom,sm8450-pmic-glink', 'qcom,sm8550-pmic-glink']
   	'xiaomi,taoyao-pmic-glink' is not one of ['qcom,hawi-pmic-glink', 'qcom,maili-pmic-glink']
   	'xiaomi,taoyao-pmic-glink' is not one of ['qcom,sm7325-pmic-glink']
   	'xiaomi,taoyao-pmic-glink' is not one of ['qcom,eliza-pmic-glink', 'qcom,milos-pmic-glink', 'qcom,sm8650-pmic-glink', 'qcom,sm8750-pmic-glink', 'qcom,x1e80100-pmic-glink']
   	'qcom,pmic-glink' was expected
   	'qcom,kaanapali-pmic-glink' was expected
   	'qcom,sm8550-pmic-glink' was expected
   	from schema $id: http://devicetree.org/schemas/soc/qcom/qcom,pmic-glink.yaml
>> arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao.dtb: /pmic-glink: failed to match any schema with compatible: ['xiaomi,taoyao-pmic-glink', 'qcom,qcm6490-pmic-glink', 'qcom,pmic-glink']

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

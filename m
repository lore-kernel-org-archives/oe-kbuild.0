Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797208431;
	b=EwvZkkcbIa6V7QwAG14+6SJp0KtOIysSDWCfabEA2wxd1B8wm9DauUZWihnpg+g+HU2v
	 I0+2vBfvhizfjT7tmy0fphyqrgbykUDExmNj0PxvhxruBUtIKfOUL3SfT17t5+f+D67BT
	 vBvtCUPEpZfzuLnCwrZiQuPA4UK2yNdec4TeISmCluebEuXPa2XvtYUdnYkWpeJQGhgb/
	 SpCINFOnw/I3l5ufNqT0Dq+uK4PgFQUQD+4a2KcXI19kwrF/Ma0kBn3L5QsJD/Ic8AmgM
	 7iNcVpvLFEAGha02mu6YRbucQ7VIk0kgcWm0R6odocqBFMj1lkdfdFbwVpuKgi/IPJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797208431;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=ovaPVQnCBXvbYxNcEPJqGDlSgcFUCUAsJtDelEHXNCA=;
	b=tOetB0v1dfYYtv3JF9+CDA5/1X3LYrDPVULP/szqYik9iZUeqxh/GX0WX/WztDkmy5r3
	 TdEClCYAdRzz9eBc5jpOE4mCs0Jzw7cixNTZ22ce3dCSD71AHvfjpA3g2UUI9zmMGCB83
	 IwYp7YcFL6FNgJxF/tkLEn+NvkIBbv0raBVktKV6Paf6mqsPkjb4j9iRZJuSu68NlsvJ0
	 BN4rBMEj7c1HDEXEBXu02JleRyuAfSPQWl6ECwTHJUYxMqIMlSWCdBv84Csty7WMpUliZ
	 XXjVsPmLY0IJbflrE9OIWGIqsKnCgH7hYRzNMvNsmzFYNJhj4KpsozuWJMEDcE9M5HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mGBMEceX;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8D39606A32F
	for <oe-kbuild@lists.linux.dev>; Mon, 14 Dec 2026 00:33:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8D39606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mGBMEceX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797208431; x=1828744431;
  h=date:from:to:cc:subject:message-id;
  bh=ovaPVQnCBXvbYxNcEPJqGDlSgcFUCUAsJtDelEHXNCA=;
  b=mGBMEceXbQmyrViBh+Kz45IBG3lNS/O2XuqX5lqMzoqIqhNDoi17ZmIs
   DKTgQCQkRpoUwxz9dhTLcT2Uta5mi/jWCi0I4dqVNmhqTe8ztF/8g/XDZ
   3uxHqJvInkaeCE9/cdHIcE+gaBVXO4tVzCzLSmN1Kf5EyZn4GAlPC4iSx
   5hxO0/ToJGk9K8oje15wf0zg7AJ3VirkPthAlGhq9YbpTLdgGcT+f9SCS
   2Yuh2PoFNt1XhPIsJWekqVW6keCttX+MLkajp5cS8sRyGffx5+RIp2+Xf
   Qy83FI+C6wvXFtOjPD/rroCukAeLa3YZ9srHpi2f1mWDasZJ2ubJ5/san
   g==;
X-CSE-ConnectionGUID: 3WrhazUSSCuR+QvqnjA+Zw==
X-CSE-MsgGUID: XHtA88UnSyKm1UUtVH07DQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6244590"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6244590"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 16:33:50 -0800
X-CSE-ConnectionGUID: /FeJ2owZQeetpXFI+rWlZg==
X-CSE-MsgGUID: RTwmdle9T9iCIir5uTsjBA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16232054"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 13 Dec 2026 16:33:49 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcu0h-000000002iD-0LLE;
	Mon, 14 Dec 2026 00:33:47 +0000
Date: Mon, 14 Dec 2026 01:33:22 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [superna9999:topic/sm8650/el2-integ-next 35/42]
 arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dtb: clock-controller@6bc0000
 (qcom,sm8650-lpassaudiocc): clock-names: ['bi_tcxo', 'iface'] is too short
Message-ID: <20261214012850.Ovsy4nMb-lkp@intel.com>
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
TO: Neil Armstrong <neil.armstrong@linaro.org>

tree:   https://github.com/superna9999/linux topic/sm8650/el2-integ-next
head:   f35d48f2ac65c55ba3f551938a0eda809d1ee941
commit: 8d56727e06ec75b039eb8ac939b44c7fc3fa153c [35/42] arm64: dts: qcom: add SM8650 LPASS CPU dtsi
:::::: branch date: 3 days ago
:::::: commit date: 3 days ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261214/20261214012850.Ovsy4nMb-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261214/20261214012850.Ovsy4nMb-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261214012850.Ovsy4nMb-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
   arch/arm64/boot/dts/qcom/sm8650.dtsi:5234.27-5309.6: Warning (avoid_unnecessary_addr_size): /soc@0/display-subsystem@ae00000/dsi@ae94000: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
   arch/arm64/boot/dts/qcom/sm8650.dtsi:5331.27-5387.6: Warning (avoid_unnecessary_addr_size): /soc@0/display-subsystem@ae00000/dsi@ae96000: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
>> arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dtb: clock-controller@6bc0000 (qcom,sm8650-lpassaudiocc): clock-names: ['bi_tcxo', 'iface'] is too short
   	from schema $id: http://devicetree.org/schemas/clock/qcom,sm8650-lpasscorecc.yaml
>> arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dtb: clock-controller@6bc0000 (qcom,sm8650-lpassaudiocc): clocks: [[68], [182, 0]] is too short
   	from schema $id: http://devicetree.org/schemas/clock/qcom,sm8650-lpasscorecc.yaml
>> arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dtb: audio@7b87000 (qcom,sm8650-lpass-cpu): iommus: [[76, 4352, 0], [76, 4353, 0], [76, 4354, 0], [76, 4357, 0]] is too long
   	from schema $id: http://devicetree.org/schemas/sound/qcom,lpass-cpu.yaml

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798590522;
	b=dI658HiOROKYHhHlY9bJEZgN97Tb7z+e84GUymlJpvIUXfGT4X72OPLfp0X5yPO+rIkx
	 zPQS5sx1ongd2kv/UCWU0pRxAeZL1mjo++K9zYgBg6wOVzauKRMgJFtzwiY+7K3EWe3mn
	 fby4eGIqGm0qOsyJZMVEJ/9M4p7Axyl+aNJJ45S2tR6IQrU7KKmHor4OYyDXsp0CfIqJF
	 lkpEnWuVoDtWzCMfZy/O+yY/fDmW0jatBRY9AAIuyeGSsNDJUIgURjzwPoZlZUSjzfsGt
	 buGj+PVXDS5EOdigPgeYnXoJt7hgi64tEDklzUklIYrdq1+sUwJ2GQ0FwVZFSOg3e1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798590522;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=lXjyv/mBcYMW1QrPkHjnopp83bEpk88tfS6yOdwuPSg=;
	b=VwGqYK+cUwAx3BTxBva+nUCw7R/uJfshNWvzoiLiIcNoUg/mH88FFb2S8SWQ3n3vTlja
	 Kl9XRxrT5oeurydZ8sdgF2/PwZr7bL88JNlPc9CF3pEskFg88tqMa7iDHVUAdr3qVQkmo
	 Pk9wVpnNd0xW6vqj2w/9xKqGGh4Ug/sA7wNVVzD50eKx/RziNVziQhk4ZE1AYMZIvv4UT
	 nU3dUgGjbdGdNLF7Mn4ZwO8QGMRBQc+FQgSbza2EOMrTXdW71dKR7ab+cT+uyi0LE+irB
	 PE2+7UkI9psKfUHvR+ABDxu6BrJCNLVMdnuHCDH9AbHleos3r66sU/kk+5rEvSIIzAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Qhe7V1kc;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D419606A31F
	for <oe-kbuild@lists.linux.dev>; Wed, 30 Dec 2026 00:28:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D419606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Qhe7V1kc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798590522; x=1830126522;
  h=date:from:to:cc:subject:message-id;
  bh=lXjyv/mBcYMW1QrPkHjnopp83bEpk88tfS6yOdwuPSg=;
  b=Qhe7V1kcLFUK672spMxl1tYpvWOQGnY87CYsFKdTzUOirWShYOVP1OUB
   DvurCJunVmZhTE/OPCy1ENWDW63UnXxcVbuCwg37OdfLZwu2t83b5IxhR
   rmNBkKmZKR5K9rNZEYBA5h4xpA70KiyPmC8f1voxfH/516sBpW4nPBmtt
   WWLX8g2ZRF0eDNs7uOsVI9GW/fj80xnGISXxZW6pyPI89FWtWmR4wHfh9
   sEa3eDMYQZ3Z+NFsJwDLt6d7E1ojpZb4G7tXrKa+TyysNuKEodAKDu9Sk
   T11AUJfBxmhGXxXWeFvuUlhuaJD2LmBJETTT95bRCIE9mzX6FhbUVI6u1
   g==;
X-CSE-ConnectionGUID: uuXxjY06TG+0F9D64dWQXQ==
X-CSE-MsgGUID: m1AUxl0KTfiKyDzkA4CRvA==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7374654"
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="7374654"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 16:28:41 -0800
X-CSE-ConnectionGUID: uBTfWmHFTCyPxVa1hHKBOQ==
X-CSE-MsgGUID: FzwNDMyWQYiBfzzVeByDvA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="20894662"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 29 Dec 2026 16:28:39 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xihYT-000000004Rp-1gmQ;
	Wed, 30 Dec 2026 00:28:37 +0000
Date: Wed, 30 Dec 2026 01:27:39 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [krzk-github:track/x1e-t14s-v7.4 4/11]
 arch/arm64/boot/dts/qcom/glymur-crd.dtb: embedded-controller@76
 (qcom,glymur-crd-ec): '#thermal-sensor-cells' is a required property
Message-ID: <20261230012215.Ol3NTkVo-lkp@intel.com>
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
TO: Anvesh Jain P <anvesh.p@oss.qualcomm.com>
CC: Krzysztof Kozlowski <krzk@kernel.org>
CC: Abel Vesa <abel.vesa@oss.qualcomm.com>

tree:   https://github.com/krzk/linux track/x1e-t14s-v7.4
head:   7c9964d7d4d3ecbd06f0a914fcd899e23f34d616
commit: 3b2aca14fe1d04b403d76e50d395dfc24a0ce38e [4/11] dt-bindings: embedded-controller: qcom,hamoa-crd-ec: Add thermal sensors
:::::: branch date: 34 hours ago
:::::: commit date: 34 hours ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261230/20261230012215.Ol3NTkVo-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261230/20261230012215.Ol3NTkVo-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261230012215.Ol3NTkVo-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
>> arch/arm64/boot/dts/qcom/glymur-crd.dtb: embedded-controller@76 (qcom,glymur-crd-ec): '#thermal-sensor-cells' is a required property
   	from schema $id: http://devicetree.org/schemas/embedded-controller/qcom,hamoa-crd-ec.yaml
   arch/arm64/boot/dts/qcom/glymur-crd.dtb: remoteproc@32300000 (qcom,glymur-cdsp-pas): glink-edge:fastrpc: 'compute-cb@c', 'compute-cb@d', 'compute-cb@e' do not match any of the regexes: '(compute-)?cb@[0-9]*$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/remoteproc/qcom,sm8550-pas.yaml
   arch/arm64/boot/dts/qcom/glymur-crd.dtb: remoteproc@32300000 (qcom,glymur-cdsp-pas): Unevaluated properties are not allowed ('glink-edge', 'interconnects', 'iommus' were unexpected)
   	from schema $id: http://devicetree.org/schemas/remoteproc/qcom,sm8550-pas.yaml
   arch/arm64/boot/dts/qcom/glymur-crd.dtb: fastrpc (qcom,glymur-fastrpc): 'compute-cb@c', 'compute-cb@d', 'compute-cb@e' do not match any of the regexes: '(compute-)?cb@[0-9]*$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/misc/qcom,fastrpc.yaml
--
>> arch/arm64/boot/dts/qcom/glymur-qcb.dtb: embedded-controller@76 (qcom,glymur-qcb-ec): '#thermal-sensor-cells' is a required property
   	from schema $id: http://devicetree.org/schemas/embedded-controller/qcom,hamoa-crd-ec.yaml
   arch/arm64/boot/dts/qcom/glymur-qcb.dtb: remoteproc@32300000 (qcom,glymur-cdsp-pas): glink-edge:fastrpc: 'compute-cb@c', 'compute-cb@d', 'compute-cb@e' do not match any of the regexes: '(compute-)?cb@[0-9]*$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/remoteproc/qcom,sm8550-pas.yaml
   arch/arm64/boot/dts/qcom/glymur-qcb.dtb: remoteproc@32300000 (qcom,glymur-cdsp-pas): Unevaluated properties are not allowed ('glink-edge', 'interconnects', 'iommus' were unexpected)
   	from schema $id: http://devicetree.org/schemas/remoteproc/qcom,sm8550-pas.yaml
   arch/arm64/boot/dts/qcom/glymur-qcb.dtb: fastrpc (qcom,glymur-fastrpc): 'compute-cb@c', 'compute-cb@d', 'compute-cb@e' do not match any of the regexes: '(compute-)?cb@[0-9]*$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/misc/qcom,fastrpc.yaml
--
>> arch/arm64/boot/dts/qcom/mahua-crd.dtb: embedded-controller@76 (qcom,glymur-crd-ec): '#thermal-sensor-cells' is a required property
   	from schema $id: http://devicetree.org/schemas/embedded-controller/qcom,hamoa-crd-ec.yaml
   arch/arm64/boot/dts/qcom/mahua-crd.dtb: remoteproc@32300000 (qcom,glymur-cdsp-pas): glink-edge:fastrpc: 'compute-cb@c', 'compute-cb@d', 'compute-cb@e' do not match any of the regexes: '(compute-)?cb@[0-9]*$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/remoteproc/qcom,sm8550-pas.yaml
   arch/arm64/boot/dts/qcom/mahua-crd.dtb: remoteproc@32300000 (qcom,glymur-cdsp-pas): Unevaluated properties are not allowed ('glink-edge', 'interconnects', 'iommus' were unexpected)
   	from schema $id: http://devicetree.org/schemas/remoteproc/qcom,sm8550-pas.yaml
   arch/arm64/boot/dts/qcom/mahua-crd.dtb: fastrpc (qcom,glymur-fastrpc): 'compute-cb@c', 'compute-cb@d', 'compute-cb@e' do not match any of the regexes: '(compute-)?cb@[0-9]*$', '^pinctrl-[0-9]+$'
   	from schema $id: http://devicetree.org/schemas/misc/qcom,fastrpc.yaml

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

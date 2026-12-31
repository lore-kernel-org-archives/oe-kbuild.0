Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798735336;
	b=zJd46XkGy0Z7TygtUpcY9vx2e2IzuXOssYMO3n246UyE1rx9vDafU8Scju1Cr6cETPRK
	 bD6NMcNR0FHhWkxeHzqxYL08VX2F4XUDolQIlWVW3KR54XoZWE8K+TmEVbdH8lLmJXklP
	 FTIIHO+J5BfOCKrZ6F+7OjPwXPRdtSeeIY+2Go4YTIbwc3P8mvUV6celvuD/D6x9k5/td
	 pQ3rzmsZh81XMXh/51LgEieqDi6ma+q9i4mFLr09ID6d/KnBc5Heaj1WzU30QADO+wmmG
	 WjELYPYRlVmShCOg90UOzluDhhEhZSq55dl6vjUirwa0L7htYq6dE+3BWVNuG7FSDuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798735336;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=6qWY+Jeojo2Fq0qkQKxEdAVDKMf+cQjGtWkK6OUnhpI=;
	b=vX9iJFpHQR5P1v4lApKXog4Vl8Bx2BexnKbFHo2Y8Top4SZkOFJ4ulYw7tcIyt7c7DbX
	 BnblL9eqNoRFf9tY32vBLZXohUyDKZNH47ABSWtx+ebfHv+IKiDTpNyCxnyIgQl8M/7vD
	 6OPgbieFPlMJD6khxrNR24W4QcOtHAUCML42lsdFf5i7Wtkbrf2zggcZTZLPINqtYULgw
	 KhqQ8mYEqj87ENCnowmBeY2jIt68NOZkv8DQcjtjnYblNYgjh6tFALzeyJXJK+smjk0r1
	 nGLw07uTn0Z9ZyuO/aeCw34rG0drxXQT8Mf7niYijDxm5sIvxG/20pWhzkDPM/iNcjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Yn8nOXnB;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9BCA606A31F
	for <oe-kbuild@lists.linux.dev>; Thu, 31 Dec 2026 16:42:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9BCA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Yn8nOXnB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798735336; x=1830271336;
  h=date:from:to:cc:subject:message-id;
  bh=6qWY+Jeojo2Fq0qkQKxEdAVDKMf+cQjGtWkK6OUnhpI=;
  b=Yn8nOXnB07FZ34NPZi2f/7NiKOp14Oirb7AHsxcVCkQrCllWxOrZ2Kpm
   MxLpX1vgv4rZ4gw8w16yMGQSH4WaWFjvh0/Bymi40OHnqkS4vccHZJ+2O
   5M3piI32At+juc2UWf3iN9FZpKl4RkdRqJHibwJzzSiE7Hjk6X3UdjM22
   APTTjJ8WogtpQ1Wi3yNbwxTTdt7R/TR+ZSOeV5Ia9DscSNujuFKEE5Z5I
   WxaoTQq/YPps8LoMjFiIz6w9FfSQ8s2+4jt1d5kwfnTZGR3suo3IBe6+l
   AWYMG3R9RTOxcU57pUm2FDxHKrDc4EmO+RtjbuCZlahjxL9WzoE/XbSS+
   Q==;
X-CSE-ConnectionGUID: E9wx5hocRRm+kNTPxQmn+g==
X-CSE-MsgGUID: 6VwntfqCRNW2kNKBxePfbQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7529092"
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="7529092"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 08:42:15 -0800
X-CSE-ConnectionGUID: Pb5Y7KzeTlWUOdpCiOW6hw==
X-CSE-MsgGUID: APmwmnHVS22w6GkwpRRwbg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="20669046"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa004.jf.intel.com with ESMTP; 31 Dec 2026 08:42:14 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjJEC-000000000Vl-1gdK;
	Thu, 31 Dec 2026 16:42:12 +0000
Date: Thu, 31 Dec 2026 17:42:10 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [krzk-github:track/x1e-t14s 4/6]
 arch/arm64/boot/dts/qcom/glymur-sip-crd.dtb: embedded-controller@76
 (qcom,glymur-crd-ec): '#thermal-sensor-cells' is a required property
Message-ID: <20261231173545.QbYkYJFR-lkp@intel.com>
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

tree:   https://github.com/krzk/linux track/x1e-t14s
head:   f91c20f6ffe2c7f0282b5592140aef7821564e4e
commit: a8b50623402c8d4e9637716ec6ccada7f90fb16b [4/6] dt-bindings: embedded-controller: qcom,hamoa-crd-ec: Add thermal sensors
:::::: branch date: 2 days ago
:::::: commit date: 2 days ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261231/20261231173545.QbYkYJFR-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261231/20261231173545.QbYkYJFR-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261231173545.QbYkYJFR-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
>> arch/arm64/boot/dts/qcom/glymur-sip-crd.dtb: embedded-controller@76 (qcom,glymur-crd-ec): '#thermal-sensor-cells' is a required property
   	from schema $id: http://devicetree.org/schemas/embedded-controller/qcom,hamoa-crd-ec.yaml
--
>> arch/arm64/boot/dts/qcom/kalambo-crd.dtb: embedded-controller@76 (qcom,glymur-crd-ec): '#thermal-sensor-cells' is a required property
   	from schema $id: http://devicetree.org/schemas/embedded-controller/qcom,hamoa-crd-ec.yaml
--
>> arch/arm64/boot/dts/qcom/mahua-qcb.dtb: embedded-controller@76 (qcom,glymur-qcb-ec): '#thermal-sensor-cells' is a required property
   	from schema $id: http://devicetree.org/schemas/embedded-controller/qcom,hamoa-crd-ec.yaml
--
>> arch/arm64/boot/dts/qcom/hamoa-iot-evk-edp.dtb: embedded-controller@76 (qcom,hamoa-iot-evk-ec): '#thermal-sensor-cells' is a required property
   	from schema $id: http://devicetree.org/schemas/embedded-controller/qcom,hamoa-crd-ec.yaml

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

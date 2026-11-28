Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795884769;
	b=rBWNsoJ7PouDnk5fxQ82xNxkBf2KymgKi+YaeOxzLsxh+q5mA+UfA80of9LAchiYN7Qv
	 A/LtB2hrNim0Iu1hV0UbKD0ndF+f1X0djVABANVOJze+1QjOQBxP9YwjZ0UP2iV2JhXMH
	 ZENsOv63NnQXdW4q/BkcnYC8rPsT2WLRV7xZHBiRqqzs48xHI9v7uzzSASJxfSIuGVzXB
	 useyXyL1sjZvmxZU7/xR7wq3HVSUBAvgZV4hTdxj/RlhYj77AdQ4JlsHXM1pBSPZF02Kv
	 JPyJgFeCZ4cxtf0HIijjBjrLbkkzZI4s823lqdRqusa9ULQZOk+aCyqaq4MBJdSykvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795884769;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=tyRedCDBC10PYQPUTRfjt8Rt3l63QkHGKa8nB8o1Zls=;
	b=1vxP6WTWNfixc9lLvDqHNUQwJ5nQ1rNw37ouNJmrEqdIhNCuueHr2KarQMpLsazXjZx7
	 Ki4C1zBenCnyHC9B0WJhGRIKAdRMol+SwVk5ZRpwWZV+BhKM2RUGLmR2X8mcwIifygpni
	 N0/v/yjTj0IBgFRwl9+JbhG3jAR7ynL/BilXMhMv/S2ojQX8vg6hBX4Qm9ejUMiWMfYDH
	 rQGfxzlksdqxJk27zCuR1M8nvs6gXoiZb46jHH4IEhCNEn/n5I9Dz9j7XcNi0VkRfKKj2
	 SuM7ihymSQtayiOq1oCL+z2UR8ZV1n5phAlgxrselGOpgf2XtjZTcQvEYvrsgDuagFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SgPj5uZi;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE32E606A321
	for <oe-kbuild@lists.linux.dev>; Sat, 28 Nov 2026 16:52:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE32E606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SgPj5uZi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1795884767; x=1827420767;
  h=date:from:to:cc:subject:message-id;
  bh=eE3zYtcNQ78N5nfUMeZRnOw3ZFEMRYXqwcVVySud91w=;
  b=SgPj5uZiv2J1sq+mNXLWAkFHV0kc5lkeLPR6aBaPGysslEUuyLSXVJ+9
   +E9d7cimhUxSMGiTn4GxEfkUWxfs6L3Vq6OqZsT7vE1aGOKl895OU8tvM
   L5tkXzpcQFbKQiUkpaViSDLakScsXmstQk2kJVfckmI/vtZ39zSHgBp+X
   DoV+9bRHUKpJluMIK2U/lSbtndaBp3VTZaLnQbjX0aZEtItkOylc0QBxI
   l4pTuRCig/Ff6nPSPGSpifGwUecy/+cvb1xzQW/7Wd0qaZBmf/URpuqCz
   IoRDRcqelcyyPXdn5afztISUWVS7JePGsu80Yd+UUUpZEKRaj/WC7gtFu
   Q==;
X-CSE-ConnectionGUID: LysdWQv1SiK4Yt3tjXLOwQ==
X-CSE-MsgGUID: SuHgXRRxSoqi4A6ZHzUzzQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11980"; a="4759290"
X-IronPort-AV: E=Sophos;i="6.27,238,1787036400"; 
   d="scan'208";a="4759290"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Nov 2026 08:52:46 -0800
X-CSE-ConnectionGUID: pRnPQccYSkal+zGLUXgIjw==
X-CSE-MsgGUID: olXQHpjKQXa+8SSFkYQLNg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,238,1787036400"; 
   d="scan'208";a="12616627"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa006.jf.intel.com with ESMTP; 28 Nov 2026 08:52:45 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXLfG-000000000kQ-42wN;
	Sat, 28 Nov 2026 16:52:42 +0000
Date: Sat, 28 Nov 2026 17:52:33 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: 
 [geert-renesas-drivers:topic/rcar-x5h-ironhide-scmi-cpg-mdlc-remapping-v6
 123/138] arch/arm64/boot/dts/renesas/r9a09g047e57-smarc.dtb: i3c@12400000
 (renesas,r9a09g047-i3c): interrupt-names: 'oneOf' conditional failed, one
 must be fixed:
Message-ID: <20261128174828.dh7ct1Ce-lkp@intel.com>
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
CC: linux-renesas-soc@vger.kernel.org
TO: Wolfram Sang <wsa-dev@sang-engineering.com>
CC: Geert Uytterhoeven <geert+renesas@glider.be>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/geert/renesas-drivers.git topic/rcar-x5h-ironhide-scmi-cpg-mdlc-remapping-v6
head:   2f7885eb0dd437a7c098ce75d9583916beea59e2
commit: ce95d3d9981e92d38f2291d3124a1851af600d20 [123/138] dt-bindings: i3c: renesas,i3c: add R-Car Gen 5 support
:::::: branch date: 25 hours ago
:::::: commit date: 25 hours ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261128/20261128174828.dh7ct1Ce-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261128/20261128174828.dh7ct1Ce-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261128174828.dh7ct1Ce-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
>> arch/arm64/boot/dts/renesas/r9a09g047e57-smarc.dtb: i3c@12400000 (renesas,r9a09g047-i3c): interrupt-names: 'oneOf' conditional failed, one must be fixed:
   	['ierr', 'terr', 'abort', 'resp', 'cmd', 'ibi', 'rx', 'tx', 'rcv', 'st', 'sp', 'tend', 'nack', 'al', 'tmo', 'wu'] is too short
   	['ierr', 'terr', 'abort', 'resp', 'cmd', 'ibi', 'rx', 'tx', 'rcv', 'st', 'sp', 'tend', 'nack', 'al', 'tmo', 'wu'] is too long
   	'main' was expected
   	from schema $id: http://devicetree.org/schemas/i3c/renesas,i3c.yaml
>> arch/arm64/boot/dts/renesas/r9a09g047e57-smarc.dtb: i3c@12400000 (renesas,r9a09g047-i3c): interrupts: 'oneOf' conditional failed, one must be fixed:
   	[[0, 674, 4], [0, 675, 4], [0, 676, 4], [0, 677, 1], [0, 678, 1], [0, 679, 1], [0, 680, 1], [0, 681, 1], [0, 682, 1], [0, 689, 4], [0, 690, 4], [0, 692, 4], [0, 693, 4], [0, 694, 4], [0, 695, 4], [0, 696, 4]] is too short
   	[[0, 674, 4], [0, 675, 4], [0, 676, 4], [0, 677, 1], [0, 678, 1], [0, 679, 1], [0, 680, 1], [0, 681, 1], [0, 682, 1], [0, 689, 4], [0, 690, 4], [0, 692, 4], [0, 693, 4], [0, 694, 4], [0, 695, 4], [0, 696, 4]] is too long
   	from schema $id: http://devicetree.org/schemas/i3c/renesas,i3c.yaml
   arch/arm64/boot/dts/renesas/r9a09g047e57-smarc.dtb: sound@13c00000 (renesas,r9a09g047-sound): Unevaluated properties are not allowed ('clock-frequency' was unexpected)
   	from schema $id: http://devicetree.org/schemas/sound/renesas,r9a09g047-sound.yaml
--
>> arch/arm64/boot/dts/renesas/r9a09g056n48-rzv2n-evk.dtb: i3c@12400000 (renesas,r9a09g056-i3c): interrupt-names: 'oneOf' conditional failed, one must be fixed:
   	['ierr', 'terr', 'abort', 'resp', 'cmd', 'ibi', 'rx', 'tx', 'rcv', 'st', 'sp', 'tend', 'nack', 'al', 'tmo', 'wu'] is too short
   	['ierr', 'terr', 'abort', 'resp', 'cmd', 'ibi', 'rx', 'tx', 'rcv', 'st', 'sp', 'tend', 'nack', 'al', 'tmo', 'wu'] is too long
   	'main' was expected
   	from schema $id: http://devicetree.org/schemas/i3c/renesas,i3c.yaml
>> arch/arm64/boot/dts/renesas/r9a09g056n48-rzv2n-evk.dtb: i3c@12400000 (renesas,r9a09g056-i3c): interrupts: 'oneOf' conditional failed, one must be fixed:
   	[[0, 674, 4], [0, 675, 4], [0, 676, 4], [0, 677, 1], [0, 678, 1], [0, 679, 1], [0, 680, 1], [0, 681, 1], [0, 682, 1], [0, 689, 4], [0, 690, 4], [0, 692, 4], [0, 693, 4], [0, 694, 4], [0, 695, 4], [0, 696, 4]] is too short
   	[[0, 674, 4], [0, 675, 4], [0, 676, 4], [0, 677, 1], [0, 678, 1], [0, 679, 1], [0, 680, 1], [0, 681, 1], [0, 682, 1], [0, 689, 4], [0, 690, 4], [0, 692, 4], [0, 693, 4], [0, 694, 4], [0, 695, 4], [0, 696, 4]] is too long
   	from schema $id: http://devicetree.org/schemas/i3c/renesas,i3c.yaml
--
>> arch/arm64/boot/dts/renesas/r9a09g057h44-rzv2h-evk.dtb: i3c@12400000 (renesas,r9a09g057-i3c): interrupt-names: 'oneOf' conditional failed, one must be fixed:
   	['ierr', 'terr', 'abort', 'resp', 'cmd', 'ibi', 'rx', 'tx', 'rcv', 'st', 'sp', 'tend', 'nack', 'al', 'tmo', 'wu'] is too short
   	['ierr', 'terr', 'abort', 'resp', 'cmd', 'ibi', 'rx', 'tx', 'rcv', 'st', 'sp', 'tend', 'nack', 'al', 'tmo', 'wu'] is too long
   	'main' was expected
   	from schema $id: http://devicetree.org/schemas/i3c/renesas,i3c.yaml
>> arch/arm64/boot/dts/renesas/r9a09g057h44-rzv2h-evk.dtb: i3c@12400000 (renesas,r9a09g057-i3c): interrupts: 'oneOf' conditional failed, one must be fixed:
   	[[0, 674, 4], [0, 675, 4], [0, 676, 4], [0, 677, 1], [0, 678, 1], [0, 679, 1], [0, 680, 1], [0, 681, 1], [0, 682, 1], [0, 689, 4], [0, 690, 4], [0, 692, 4], [0, 693, 4], [0, 694, 4], [0, 695, 4], [0, 696, 4]] is too short
   	[[0, 674, 4], [0, 675, 4], [0, 676, 4], [0, 677, 1], [0, 678, 1], [0, 679, 1], [0, 680, 1], [0, 681, 1], [0, 682, 1], [0, 689, 4], [0, 690, 4], [0, 692, 4], [0, 693, 4], [0, 694, 4], [0, 695, 4], [0, 696, 4]] is too long
   	from schema $id: http://devicetree.org/schemas/i3c/renesas,i3c.yaml
--
>> arch/arm64/boot/dts/renesas/r9a09g057h48-kakip.dtb: i3c@12400000 (renesas,r9a09g057-i3c): interrupt-names: 'oneOf' conditional failed, one must be fixed:
   	['ierr', 'terr', 'abort', 'resp', 'cmd', 'ibi', 'rx', 'tx', 'rcv', 'st', 'sp', 'tend', 'nack', 'al', 'tmo', 'wu'] is too short
   	['ierr', 'terr', 'abort', 'resp', 'cmd', 'ibi', 'rx', 'tx', 'rcv', 'st', 'sp', 'tend', 'nack', 'al', 'tmo', 'wu'] is too long
   	'main' was expected
   	from schema $id: http://devicetree.org/schemas/i3c/renesas,i3c.yaml
>> arch/arm64/boot/dts/renesas/r9a09g057h48-kakip.dtb: i3c@12400000 (renesas,r9a09g057-i3c): interrupts: 'oneOf' conditional failed, one must be fixed:
   	[[0, 674, 4], [0, 675, 4], [0, 676, 4], [0, 677, 1], [0, 678, 1], [0, 679, 1], [0, 680, 1], [0, 681, 1], [0, 682, 1], [0, 689, 4], [0, 690, 4], [0, 692, 4], [0, 693, 4], [0, 694, 4], [0, 695, 4], [0, 696, 4]] is too short
   	[[0, 674, 4], [0, 675, 4], [0, 676, 4], [0, 677, 1], [0, 678, 1], [0, 679, 1], [0, 680, 1], [0, 681, 1], [0, 682, 1], [0, 689, 4], [0, 690, 4], [0, 692, 4], [0, 693, 4], [0, 694, 4], [0, 695, 4], [0, 696, 4]] is too long
   	from schema $id: http://devicetree.org/schemas/i3c/renesas,i3c.yaml
--
>> arch/arm64/boot/dts/renesas/r9a09g047e57-smarc-cru-csi-ov5645.dtb: i3c@12400000 (renesas,r9a09g047-i3c): interrupt-names: 'oneOf' conditional failed, one must be fixed:
   	['ierr', 'terr', 'abort', 'resp', 'cmd', 'ibi', 'rx', 'tx', 'rcv', 'st', 'sp', 'tend', 'nack', 'al', 'tmo', 'wu'] is too short
   	['ierr', 'terr', 'abort', 'resp', 'cmd', 'ibi', 'rx', 'tx', 'rcv', 'st', 'sp', 'tend', 'nack', 'al', 'tmo', 'wu'] is too long
   	'main' was expected
   	from schema $id: http://devicetree.org/schemas/i3c/renesas,i3c.yaml
>> arch/arm64/boot/dts/renesas/r9a09g047e57-smarc-cru-csi-ov5645.dtb: i3c@12400000 (renesas,r9a09g047-i3c): interrupts: 'oneOf' conditional failed, one must be fixed:
   	[[0, 674, 4], [0, 675, 4], [0, 676, 4], [0, 677, 1], [0, 678, 1], [0, 679, 1], [0, 680, 1], [0, 681, 1], [0, 682, 1], [0, 689, 4], [0, 690, 4], [0, 692, 4], [0, 693, 4], [0, 694, 4], [0, 695, 4], [0, 696, 4]] is too short
   	[[0, 674, 4], [0, 675, 4], [0, 676, 4], [0, 677, 1], [0, 678, 1], [0, 679, 1], [0, 680, 1], [0, 681, 1], [0, 682, 1], [0, 689, 4], [0, 690, 4], [0, 692, 4], [0, 693, 4], [0, 694, 4], [0, 695, 4], [0, 696, 4]] is too long
   	from schema $id: http://devicetree.org/schemas/i3c/renesas,i3c.yaml
   arch/arm64/boot/dts/renesas/r9a09g047e57-smarc-cru-csi-ov5645.dtb: sound@13c00000 (renesas,r9a09g047-sound): Unevaluated properties are not allowed ('clock-frequency' was unexpected)
   	from schema $id: http://devicetree.org/schemas/sound/renesas,r9a09g047-sound.yaml
--
>> arch/arm64/boot/dts/renesas/r9a09g056n48-rzv2n-evk-cn15-emmc.dtb: i3c@12400000 (renesas,r9a09g056-i3c): interrupt-names: 'oneOf' conditional failed, one must be fixed:
   	['ierr', 'terr', 'abort', 'resp', 'cmd', 'ibi', 'rx', 'tx', 'rcv', 'st', 'sp', 'tend', 'nack', 'al', 'tmo', 'wu'] is too short
   	['ierr', 'terr', 'abort', 'resp', 'cmd', 'ibi', 'rx', 'tx', 'rcv', 'st', 'sp', 'tend', 'nack', 'al', 'tmo', 'wu'] is too long
   	'main' was expected
   	from schema $id: http://devicetree.org/schemas/i3c/renesas,i3c.yaml
>> arch/arm64/boot/dts/renesas/r9a09g056n48-rzv2n-evk-cn15-emmc.dtb: i3c@12400000 (renesas,r9a09g056-i3c): interrupts: 'oneOf' conditional failed, one must be fixed:
   	[[0, 674, 4], [0, 675, 4], [0, 676, 4], [0, 677, 1], [0, 678, 1], [0, 679, 1], [0, 680, 1], [0, 681, 1], [0, 682, 1], [0, 689, 4], [0, 690, 4], [0, 692, 4], [0, 693, 4], [0, 694, 4], [0, 695, 4], [0, 696, 4]] is too short
   	[[0, 674, 4], [0, 675, 4], [0, 676, 4], [0, 677, 1], [0, 678, 1], [0, 679, 1], [0, 680, 1], [0, 681, 1], [0, 682, 1], [0, 689, 4], [0, 690, 4], [0, 692, 4], [0, 693, 4], [0, 694, 4], [0, 695, 4], [0, 696, 4]] is too long
   	from schema $id: http://devicetree.org/schemas/i3c/renesas,i3c.yaml
--
>> arch/arm64/boot/dts/renesas/r9a09g056n48-rzv2n-evk-cn15-sd.dtb: i3c@12400000 (renesas,r9a09g056-i3c): interrupt-names: 'oneOf' conditional failed, one must be fixed:
   	['ierr', 'terr', 'abort', 'resp', 'cmd', 'ibi', 'rx', 'tx', 'rcv', 'st', 'sp', 'tend', 'nack', 'al', 'tmo', 'wu'] is too short
   	['ierr', 'terr', 'abort', 'resp', 'cmd', 'ibi', 'rx', 'tx', 'rcv', 'st', 'sp', 'tend', 'nack', 'al', 'tmo', 'wu'] is too long
   	'main' was expected
   	from schema $id: http://devicetree.org/schemas/i3c/renesas,i3c.yaml
>> arch/arm64/boot/dts/renesas/r9a09g056n48-rzv2n-evk-cn15-sd.dtb: i3c@12400000 (renesas,r9a09g056-i3c): interrupts: 'oneOf' conditional failed, one must be fixed:
   	[[0, 674, 4], [0, 675, 4], [0, 676, 4], [0, 677, 1], [0, 678, 1], [0, 679, 1], [0, 680, 1], [0, 681, 1], [0, 682, 1], [0, 689, 4], [0, 690, 4], [0, 692, 4], [0, 693, 4], [0, 694, 4], [0, 695, 4], [0, 696, 4]] is too short
   	[[0, 674, 4], [0, 675, 4], [0, 676, 4], [0, 677, 1], [0, 678, 1], [0, 679, 1], [0, 680, 1], [0, 681, 1], [0, 682, 1], [0, 689, 4], [0, 690, 4], [0, 692, 4], [0, 693, 4], [0, 694, 4], [0, 695, 4], [0, 696, 4]] is too long
   	from schema $id: http://devicetree.org/schemas/i3c/renesas,i3c.yaml
--
>> arch/arm64/boot/dts/renesas/r9a09g057h44-rzv2h-evk-cn15-emmc.dtb: i3c@12400000 (renesas,r9a09g057-i3c): interrupt-names: 'oneOf' conditional failed, one must be fixed:
   	['ierr', 'terr', 'abort', 'resp', 'cmd', 'ibi', 'rx', 'tx', 'rcv', 'st', 'sp', 'tend', 'nack', 'al', 'tmo', 'wu'] is too short
   	['ierr', 'terr', 'abort', 'resp', 'cmd', 'ibi', 'rx', 'tx', 'rcv', 'st', 'sp', 'tend', 'nack', 'al', 'tmo', 'wu'] is too long
   	'main' was expected
   	from schema $id: http://devicetree.org/schemas/i3c/renesas,i3c.yaml
>> arch/arm64/boot/dts/renesas/r9a09g057h44-rzv2h-evk-cn15-emmc.dtb: i3c@12400000 (renesas,r9a09g057-i3c): interrupts: 'oneOf' conditional failed, one must be fixed:
   	[[0, 674, 4], [0, 675, 4], [0, 676, 4], [0, 677, 1], [0, 678, 1], [0, 679, 1], [0, 680, 1], [0, 681, 1], [0, 682, 1], [0, 689, 4], [0, 690, 4], [0, 692, 4], [0, 693, 4], [0, 694, 4], [0, 695, 4], [0, 696, 4]] is too short
   	[[0, 674, 4], [0, 675, 4], [0, 676, 4], [0, 677, 1], [0, 678, 1], [0, 679, 1], [0, 680, 1], [0, 681, 1], [0, 682, 1], [0, 689, 4], [0, 690, 4], [0, 692, 4], [0, 693, 4], [0, 694, 4], [0, 695, 4], [0, 696, 4]] is too long
   	from schema $id: http://devicetree.org/schemas/i3c/renesas,i3c.yaml
--
>> arch/arm64/boot/dts/renesas/r9a09g057h44-rzv2h-evk-cn15-sd.dtb: i3c@12400000 (renesas,r9a09g057-i3c): interrupt-names: 'oneOf' conditional failed, one must be fixed:
   	['ierr', 'terr', 'abort', 'resp', 'cmd', 'ibi', 'rx', 'tx', 'rcv', 'st', 'sp', 'tend', 'nack', 'al', 'tmo', 'wu'] is too short
   	['ierr', 'terr', 'abort', 'resp', 'cmd', 'ibi', 'rx', 'tx', 'rcv', 'st', 'sp', 'tend', 'nack', 'al', 'tmo', 'wu'] is too long
   	'main' was expected
   	from schema $id: http://devicetree.org/schemas/i3c/renesas,i3c.yaml
>> arch/arm64/boot/dts/renesas/r9a09g057h44-rzv2h-evk-cn15-sd.dtb: i3c@12400000 (renesas,r9a09g057-i3c): interrupts: 'oneOf' conditional failed, one must be fixed:
   	[[0, 674, 4], [0, 675, 4], [0, 676, 4], [0, 677, 1], [0, 678, 1], [0, 679, 1], [0, 680, 1], [0, 681, 1], [0, 682, 1], [0, 689, 4], [0, 690, 4], [0, 692, 4], [0, 693, 4], [0, 694, 4], [0, 695, 4], [0, 696, 4]] is too short
   	[[0, 674, 4], [0, 675, 4], [0, 676, 4], [0, 677, 1], [0, 678, 1], [0, 679, 1], [0, 680, 1], [0, 681, 1], [0, 682, 1], [0, 689, 4], [0, 690, 4], [0, 692, 4], [0, 693, 4], [0, 694, 4], [0, 695, 4], [0, 696, 4]] is too long
   	from schema $id: http://devicetree.org/schemas/i3c/renesas,i3c.yaml
--
>> arch/arm64/boot/dts/renesas/r9a09g057h48-kakip-pixpaper.dtb: i3c@12400000 (renesas,r9a09g057-i3c): interrupt-names: 'oneOf' conditional failed, one must be fixed:
   	['ierr', 'terr', 'abort', 'resp', 'cmd', 'ibi', 'rx', 'tx', 'rcv', 'st', 'sp', 'tend', 'nack', 'al', 'tmo', 'wu'] is too short
   	['ierr', 'terr', 'abort', 'resp', 'cmd', 'ibi', 'rx', 'tx', 'rcv', 'st', 'sp', 'tend', 'nack', 'al', 'tmo', 'wu'] is too long
   	'main' was expected
   	from schema $id: http://devicetree.org/schemas/i3c/renesas,i3c.yaml
>> arch/arm64/boot/dts/renesas/r9a09g057h48-kakip-pixpaper.dtb: i3c@12400000 (renesas,r9a09g057-i3c): interrupts: 'oneOf' conditional failed, one must be fixed:
   	[[0, 674, 4], [0, 675, 4], [0, 676, 4], [0, 677, 1], [0, 678, 1], [0, 679, 1], [0, 680, 1], [0, 681, 1], [0, 682, 1], [0, 689, 4], [0, 690, 4], [0, 692, 4], [0, 693, 4], [0, 694, 4], [0, 695, 4], [0, 696, 4]] is too short
   	[[0, 674, 4], [0, 675, 4], [0, 676, 4], [0, 677, 1], [0, 678, 1], [0, 679, 1], [0, 680, 1], [0, 681, 1], [0, 682, 1], [0, 689, 4], [0, 690, 4], [0, 692, 4], [0, 693, 4], [0, 694, 4], [0, 695, 4], [0, 696, 4]] is too long
   	from schema $id: http://devicetree.org/schemas/i3c/renesas,i3c.yaml

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

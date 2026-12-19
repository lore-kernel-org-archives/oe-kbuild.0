Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797723649;
	b=ghLKaClvlUIbJ4S5zv2sfXVqcAekIHJ9zMufMl5E9LXjb6GSleYD+TAwjzdp2deFs2J7
	 2MULXdcaaNJMhJLQRWBwXpiw2YfL/eNwbmREk6iwMK5zoHxQ+YGEY3XyRTTMVYLF1LU0f
	 egZK5tNeuVkohfe4qZtD7b4PceTR+8R7Yjrhnb+v9IewUtOQQPFW/VDVDF6XYpotVfnnS
	 UBYodBvYgZgfVhoJTOibryznmbjYAVi1C4a+8Sr1ul+ZZG8fCc0/4RfY5zzd6I/VvOc9g
	 doplSwaeKR3itUBCLs4lVVqNGJDiSoL8vRzbpgA9GWNQbt89RB9m5I1Q0x8tb1k8NDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797723649;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-Ironport-Invalid-End-Of-Message:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=51OwHR/oKwAyAo6YgjvAWFHZ6udVLd79uTmKbtwzsVw=;
	b=bKQNoZwqcnQ3feNRrvbFA5MyATfFEE/bxb6g5pvf61xZG+VDsnbBZhjRUMsnElb8Yvnv
	 84EmHFGQDmjY1jxM1Zn30zneiRIzcl4ZIGO5rMv15GGaVKboQB2Y53myjKz0w8YCx6tWr
	 wUS1ykv3mMrhR2IRe+D8XcrK6hbOY78hYSyzvVRbEUoP85v9G7kKn8Rz+s0huN+DOWdBe
	 DkKDg4flJPHn+Mt9mgAEFfbfG94VcmHyFJqEUDxXzenGsTMRWir2/at3xavkHP24rMYDd
	 1yrEkwSsSO9ZsY8ohD1Hjhnl764hV3pDrhYRfvIJotSuzV/9AxwpK0raN0lGw9S8/VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PaUtY0YK;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4757606A32F
	for <oe-kbuild@lists.linux.dev>; Sat, 19 Dec 2026 23:40:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4757606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PaUtY0YK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797723648; x=1829259648;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=dw3s9tpwZgQufjRxv57vFdj5d6mqblrme6mU24Bh4GM=;
  b=PaUtY0YK4wp/M9AcPrVDVNz+048hJlhFwCJovfTxO8Lkiu+tH778NqbO
   +7g0aQwswWmwrCDV0+VdhVrvPK6rLxGZg44OhoAWRUFKELizT44IrbJBh
   lUnCpkQKRagCDuoc+bE1WkkkCsUEtF+vVb6h5ipLF3+zCw+Am7jipt7+z
   az0uwyhyYgW89OYx1BfrDfUVYv7FR4nFmCrwv6TSUCEdrPDBZSsx6mVL+
   WQYx9Y5C04padfllaOCBmm2gy3Ew0gaQCvRc+ZbdoWgwdug0jnRMRdm6g
   Li0Q20tAbUkM/OryAeKMKqEdkc6aBkoVsEmiQOewUBV4V/LVZ9l+zGh17
   w==;
X-CSE-ConnectionGUID: 0syYG2oCTESYd+PkIR4+cg==
X-CSE-MsgGUID: mdKz8uvNShe9NsdEuTkojg==
X-IronPort-AV: E=McAfee;i="6800,10657,12001"; a="200403"
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="200403"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 19 Dec 2026 15:40:47 -0800
X-CSE-ConnectionGUID: Xv3ghTGRS3Wf9gFpHi+71g==
X-CSE-MsgGUID: wzjywCzZQXGqhTBVkVa6kA==
X-Ironport-Invalid-End-Of-Message: True
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="18074547"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa005.jf.intel.com with ESMTP; 19 Dec 2026 15:40:46 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xf42e-0000000057R-0COb;
	Sat, 19 Dec 2026 23:40:44 +0000
Date: Sun, 20 Dec 2026 00:39:57 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v6] arm64: dts: amlogic: c3: Add tempsensor controller
 node
Message-ID: <20261220003653.eAg8kDvp-lkp@intel.com>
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
Content-Disposition: inline

:::::: 
:::::: Manual check reason: "dtcheck: binding changes may go via different trees"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261216-c3-thermal-v6-1-a839b6fcf8a0@amlogic.com>
References: <20261216-c3-thermal-v6-1-a839b6fcf8a0@amlogic.com>
TO: Xianwei Zhao via B4 Relay <devnull+xianwei.zhao.amlogic.com@kernel.org>
TO: Guillaume La Roque <glaroque@baylibre.com>
TO: "Rafael J. Wysocki" <rafael@kernel.org>
TO: Zhang Rui <rui.zhang@intel.com>
TO: Lukasz Luba <lukasz.luba@arm.com>
TO: Rob Herring <robh@kernel.org>
TO: Krzysztof Kozlowski <krzk@kernel.org>
TO: Conor Dooley <conor+dt@kernel.org>
TO: Neil Armstrong <neil.armstrong@linaro.org>
TO: Kevin Hilman <khilman@baylibre.com>
TO: Jerome Brunet <jbrunet@baylibre.com>
TO: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
TO: Daniel Lezcano <daniel.lezcano@kernel.org>
CC: linux-pm@vger.kernel.org
CC: linux-amlogic@lists.infradead.org
CC: devicetree@vger.kernel.org
CC: linux-kernel@vger.kernel.org
CC: linux-arm-kernel@lists.infradead.org
CC: Liming Xue <liming.xue@amlogic.com>
CC: Xianwei Zhao <xianwei.zhao@amlogic.com>

Hi Xianwei,

kernel test robot noticed the following build warnings:

[auto build test WARNING on 706f2c822c2e65b77d2be43618f8ad38e89ae495]

url:    https://github.com/intel-lab-lkp/linux/commits/Xianwei-Zhao-via-B4-Relay/arm64-dts-amlogic-c3-Add-tempsensor-controller-node/20261216-101405
base:   706f2c822c2e65b77d2be43618f8ad38e89ae495
patch link:    https://lore.kernel.org/r/20261216-c3-thermal-v6-1-a839b6fcf8a0%40amlogic.com
patch subject: [PATCH v6] arm64: dts: amlogic: c3: Add tempsensor controller node
:::::: branch date: 4 days ago
:::::: commit date: 4 days ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261220/20261220003653.eAg8kDvp-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261220/20261220003653.eAg8kDvp-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261220003653.eAg8kDvp-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
>> arch/arm64/boot/dts/amlogic/amlogic-c3-c302x-aw409.dtb: temperature-sensor@20000 (amlogic,c3-cpu-thermal): compatible: 'oneOf' conditional failed, one must be fixed:
   	['amlogic,c3-cpu-thermal', 'amlogic,t7-thermal'] is too long
   	'amlogic,c3-cpu-thermal' is not one of ['amlogic,g12a-cpu-thermal', 'amlogic,g12a-ddr-thermal']
   	'amlogic,c3-cpu-thermal' is not one of ['amlogic,a1-cpu-thermal', 'amlogic,t7-thermal']
   	'amlogic,g12a-thermal' was expected
   	from schema $id: http://devicetree.org/schemas/thermal/amlogic,thermal.yaml
>> arch/arm64/boot/dts/amlogic/amlogic-c3-c302x-aw409.dtb: /soc/bus@fe000000/temperature-sensor@20000: failed to match any schema with compatible: ['amlogic,c3-cpu-thermal', 'amlogic,t7-thermal']
--
>> arch/arm64/boot/dts/amlogic/amlogic-c3-c308l-aw419.dtb: temperature-sensor@20000 (amlogic,c3-cpu-thermal): compatible: 'oneOf' conditional failed, one must be fixed:
   	['amlogic,c3-cpu-thermal', 'amlogic,t7-thermal'] is too long
   	'amlogic,c3-cpu-thermal' is not one of ['amlogic,g12a-cpu-thermal', 'amlogic,g12a-ddr-thermal']
   	'amlogic,c3-cpu-thermal' is not one of ['amlogic,a1-cpu-thermal', 'amlogic,t7-thermal']
   	'amlogic,g12a-thermal' was expected
   	from schema $id: http://devicetree.org/schemas/thermal/amlogic,thermal.yaml
>> arch/arm64/boot/dts/amlogic/amlogic-c3-c308l-aw419.dtb: /soc/bus@fe000000/temperature-sensor@20000: failed to match any schema with compatible: ['amlogic,c3-cpu-thermal', 'amlogic,t7-thermal']

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

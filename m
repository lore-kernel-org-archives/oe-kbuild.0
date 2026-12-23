Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798051298;
	b=RU5GVTp97WGw9B8t5b7mea2DoGJ3L4hyroJnDVrF+tBBKDfxiuCGsfQ0UjnAFYzuxgtI
	 K8FBqhOrJxp3uFq/fefRatqV03nNVJ2qK3kFBbFReRHbv2aDP0/zn6zaJAjXVZHMnyep/
	 QczDl8q2Puaulqe0R0+e0sD9dgkjZxvNZ3GTBYj8C0QCT9YP+xRP2CkxNR7Lq5PpyXuSA
	 xpnlhB3BynKYJlvdBpKGR75ZUqBK0siN/Hp82kbNB8bAzDSA+SQiXpaTj2jncnqXPpd40
	 +ojBZ3M9VZBXQdAcivB/HfxW645WOtX0Zz7cOZis5T+pZr5271YiqWzSe4T1KGGp+3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798051298;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-Ironport-Invalid-End-Of-Message:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=8O/8v6UucVKbFLTY+A8YR+j8juNwpRZK8KLQX4eJ250=;
	b=nHoGJnqABTDAHWyvhu6BP0ggKOR6VWxUUyD8PQYd2SMUTuL8/ksiGYW6O5PTkXHEapUh
	 wpwXoI5bCOhGjm1/kxHZgKI1FE9u/SN3k46WBPuYLaDcDcJe05eRG4zRE/IrNROy9hYc1
	 YvhOWt/R5Kf4fH0LKrKnajU+nHi9QGPBxC6EOX9CtsMIfRiEAeO8oThv9Ab03NrbG7Ho0
	 4ro0/Vp9rmNT7Zld5xGiTqLD6fN530BKA3bMqbLJM+twMky7zvaFSw+7P/3SB2cV1WW3F
	 N8E6y9BLLwMZa3eGEwcUm7OM+OCPFAcyLtUCBKeX5Ig5pK9VB3xbZ1KFyvOge/ys1AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PIvgIr5y;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECD73606A684
	for <oe-kbuild@lists.linux.dev>; Wed, 23 Dec 2026 18:41:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECD73606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PIvgIr5y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798051297; x=1829587297;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=8O/8v6UucVKbFLTY+A8YR+j8juNwpRZK8KLQX4eJ250=;
  b=PIvgIr5yDwFr21XoyewcVCL6BH/GJy55ckzlabFlwZnwhy3veQ6vXJ20
   l7bM8FZTeBUXofu5YtbQqKjIlCz9wg8QoFNgJxW6Srp5bFPKvdeZBBDoM
   VgMT5uCuIKN1ALCiTaendj+lYyPWDS/xPaRiBh1a3uuklAWrjLMaKwv7w
   AJjsrRzgJC8+2o7lb/K46T0+mTTCZyrYjXcFEEe3UOujID3xcl7xwrNaw
   ydnFXJTIkSSuzZEz90/7XzGS5HIr7WbSl/buvwyDGnFd7sqswQ/29lLEK
   BxJLsoln38OBZldlhHdlUpxDrx1/utkC65mc5CzZ97ULxEWreYSGOBjg4
   w==;
X-CSE-ConnectionGUID: PmFIPJ13Qhe81d5wqMTaig==
X-CSE-MsgGUID: Aa4vmWVZRXiqKfjnJOP1Jg==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7080697"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="7080697"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 10:41:37 -0800
X-CSE-ConnectionGUID: cLLKx//KS0ysosqKRONvAA==
X-CSE-MsgGUID: jxmBUKoxSYeybwlp0rBQgQ==
X-Ironport-Invalid-End-Of-Message: True
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="19258291"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 23 Dec 2026 10:41:35 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgRHJ-000000001Qd-20ta;
	Wed, 23 Dec 2026 18:41:33 +0000
Date: Wed, 23 Dec 2026 19:41:20 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v6] arm64: dts: amlogic: c3: Add tempsensor controller
 node
Message-ID: <20261223193339.FtyFRwqV-lkp@intel.com>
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
:::::: branch date: 7 days ago
:::::: commit date: 7 days ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261223/20261223193339.FtyFRwqV-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261223/20261223193339.FtyFRwqV-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261223193339.FtyFRwqV-lkp@intel.com/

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

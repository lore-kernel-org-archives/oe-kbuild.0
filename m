Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798669630;
	b=TUf69Vc+/Tq0LYJvmLkEwGNab02jtQLHS/NNIgQBlYf0G5V7hY/ZCHJpEjzI2nImU5qJ
	 yOWh6SaKR+pC95ldHXmkZ/zmvoP0hCh2oV+oJb2Hjnii2vQPA74F1/g37RnWFTLHplPq2
	 2k2Ft0SHsH4ihD2K2H0ytza4jaNucpmhH/2sjUlCu/4DzB4G/03htrU0+D+h0/3E1AH5x
	 eMyJq11SRHSiD+SdcoeJ2EKy2PzcCZvl3P/BpRQnuP7V2ON6V0Pf95VVjqzMXpoS3/DWe
	 rvENrQy9Q5U1XvvsMVy2nE+JMGyzpbHJp5pIpCRQp6kFj2CY7EhXkQz21WIyryaoZTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798669630;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=m40beJprMFTeyLqmQTIRsueQTCzn1bzva5aE5/imEho=;
	b=1V07zpZYKtmvVUhl3EungK67rO34UBwekYyid6RNqIR0wNpULD4kJAiYheT6u7ygiKoP
	 aRkfZ3PVZ8Ap5LzS68W2EHpKWNetLt+pji3N+UsnjIZ9dRizU7hEMpmdGw5S8+gEyvpP5
	 D6kpp6vYUv56tgvVs7kK0/ZpQDp/7DUBETNX4fa5peEqrw/ZOhGJvqFwH0OZBLjlLtSSQ
	 mCydR69P5gkZTTppICg92TW2zwegh9ZI7QIAhJgujc0UQC9JWP23/cchnO+4FsTkAUMtA
	 SuNh308ludohhWcke0M5jHxbWD550jwux0zAErbIkaio0R4FwnIsN6gPCfnCoOh/n0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FkudQU3S;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54079606A31F
	for <oe-kbuild@lists.linux.dev>; Wed, 30 Dec 2026 22:27:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54079606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FkudQU3S
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798669629; x=1830205629;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=m40beJprMFTeyLqmQTIRsueQTCzn1bzva5aE5/imEho=;
  b=FkudQU3Sakagafhc4aaI/qNzUe5A1Md2Ps+z59miGQIjIfiOsKsYQlZl
   wQg8SU/zuqW3mjmMNHRu1zuvdDjBgb4Gk+/ZJau9noXiqw3oT9vutSrLd
   upSZ9Q+PeqKSRpVUd+x48GU7E6meGK28ontn8GS+Hwq0+CKkaIhRztHMZ
   ayP+PtkSGR11A2bF5mYu52cNOCaTt0Tp1Q+kt/Hzxxpqm29QCc/kxfOq8
   8QD1shNEcD5FqQiehsj2HCJWhi4FnoDaIqX/Zi+ShYy1q695VLznUTabQ
   iWGtmtWu0YKsoW/6e9biOPpjPWVn/pqnYt1AIeRV38noDqYQkyaL87Z1e
   g==;
X-CSE-ConnectionGUID: yJSWtCp4QL+kGUP5eJU5fg==
X-CSE-MsgGUID: 1vKpHBdoTdKEvPUsHQ4wOQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7583061"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7583061"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 14:26:35 -0800
X-CSE-ConnectionGUID: zTTvcyBNS8q9/JEhcrBFnA==
X-CSE-MsgGUID: mgezS1LWSkK87isH6DJXJw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="20645271"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa006.jf.intel.com with ESMTP; 30 Dec 2026 14:26:35 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xj27r-0000000005D-48K8;
	Wed, 30 Dec 2026 22:26:31 +0000
Date: Wed, 30 Dec 2026 23:25:47 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH 3/6] dt-bindings: media: Add OmniVision OV13855 sensor
Message-ID: <20261230232403.s0TuC4t0-lkp@intel.com>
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
In-Reply-To: <20261229091725.345469-3-123v.mathesh@gmail.com>
References: <20261229091725.345469-3-123v.mathesh@gmail.com>
TO: Mathesh Velayudan <123v.mathesh@gmail.com>
TO: mchehab@kernel.org
TO: sakari.ailus@linux.intel.com
TO: dan.scally@ideasonboard.com
TO: robh@kernel.org
TO: krzk+dt@kernel.org
TO: conor+dt@kernel.org
CC: git@apitzsch.eu
CC: linux-media@vger.kernel.org
CC: devicetree@vger.kernel.org
CC: linux-kernel@vger.kernel.org
CC: Mathesh Velayudan <123v.mathesh@gmail.com>

Hi Mathesh,

kernel test robot noticed the following build warnings:

[auto build test WARNING on robh/for-next]
[also build test WARNING on linuxtv-media-pending/master linus/master v7.4 next-20261229]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Mathesh-Velayudan/media-i2c-dw9719-Add-support-for-DW9800W/20261229-144719
base:   https://git.kernel.org/pub/scm/linux/kernel/git/robh/linux.git for-next
patch link:    https://lore.kernel.org/r/20261229091725.345469-3-123v.mathesh%40gmail.com
patch subject: [PATCH 3/6] dt-bindings: media: Add OmniVision OV13855 sensor
:::::: branch date: 28 hours ago
:::::: commit date: 2 days ago
config: nios2-allnoconfig (https://download.01.org/0day-ci/archive/20261230/20261230232403.s0TuC4t0-lkp@intel.com/config)
compiler: nios2-linux-gcc (GCC) 11.5.0
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261230/20261230232403.s0TuC4t0-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261230232403.s0TuC4t0-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
>> Documentation/devicetree/bindings/media/i2c/ovti,ov13855.yaml:118:4: [error] no new line character at the end of file (new-line-at-end-of-file)

vim +118 Documentation/devicetree/bindings/media/i2c/ovti,ov13855.yaml

d8c592688a114d Mathesh Velayudan 2026-12-29   89  
d8c592688a114d Mathesh Velayudan 2026-12-29   90  examples:
d8c592688a114d Mathesh Velayudan 2026-12-29   91    - |
d8c592688a114d Mathesh Velayudan 2026-12-29   92      #include <dt-bindings/clock/qcom,gcc-msm8953.h>
d8c592688a114d Mathesh Velayudan 2026-12-29   93      #include <dt-bindings/gpio/gpio.h>
d8c592688a114d Mathesh Velayudan 2026-12-29   94  
d8c592688a114d Mathesh Velayudan 2026-12-29   95      &cci_i2c0 {
d8c592688a114d Mathesh Velayudan 2026-12-29   96          camera-sensor@10 {
d8c592688a114d Mathesh Velayudan 2026-12-29   97              compatible = "ovti,ov13855";
d8c592688a114d Mathesh Velayudan 2026-12-29   98              reg = <0x10>;
d8c592688a114d Mathesh Velayudan 2026-12-29   99  
d8c592688a114d Mathesh Velayudan 2026-12-29  100              clocks = <&gcc GCC_CAMSS_MCLK2_CLK>;
d8c592688a114d Mathesh Velayudan 2026-12-29  101              clock-frequency = <24000000>;
d8c592688a114d Mathesh Velayudan 2026-12-29  102  
d8c592688a114d Mathesh Velayudan 2026-12-29  103              reset-gpios = <&tlmm 129 GPIO_ACTIVE_LOW>;
d8c592688a114d Mathesh Velayudan 2026-12-29  104  
d8c592688a114d Mathesh Velayudan 2026-12-29  105              avdd-supply = <&avdd_cam_rear>;
d8c592688a114d Mathesh Velayudan 2026-12-29  106              dvdd-supply = <&pm8953_l2>;
d8c592688a114d Mathesh Velayudan 2026-12-29  107              dovdd-supply = <&pm8953_l6>;
d8c592688a114d Mathesh Velayudan 2026-12-29  108  
d8c592688a114d Mathesh Velayudan 2026-12-29  109              port {
d8c592688a114d Mathesh Velayudan 2026-12-29  110                  rear_cam_ep: endpoint {
d8c592688a114d Mathesh Velayudan 2026-12-29  111                      data-lanes = <0 1 2 3>;
d8c592688a114d Mathesh Velayudan 2026-12-29  112                      remote-endpoint = <&csiphy1_ep>;
d8c592688a114d Mathesh Velayudan 2026-12-29  113                      link-frequencies = /bits/ 64 <550000000 275000000>;
d8c592688a114d Mathesh Velayudan 2026-12-29  114                  };
d8c592688a114d Mathesh Velayudan 2026-12-29  115              };
d8c592688a114d Mathesh Velayudan 2026-12-29  116          };
d8c592688a114d Mathesh Velayudan 2026-12-29  117      };
d8c592688a114d Mathesh Velayudan 2026-12-29 @118  ...

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

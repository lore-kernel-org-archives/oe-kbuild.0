Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798632897;
	b=fWanSBCqEDAYGXrL11yPlGYPLNjKP0g3px6+8B2WSDF6zbOW0fPOKQ3OsQMOK0alBaF8
	 ea4sqXLyIxy7lsL8kOx0DXuHWHFZ0aOK+RU2Y760PPDeVxVMEm2JFSNrPQA8klg7aHRC1
	 mVKajbsntBhicVZR2w9eyH0rYBhwuculUQy5Ld7KF0SnAYlHfuNMHmVoy0upDsTuuI3AR
	 EPkLrqV1H/i6L35qhF5QEqSvnoA1XhuV9Jy+QBKXWcuHMlJV7ZkuIUXOgg7g9IuEq1hGB
	 Uu2zYvEKGid+XAt/guBTC7UfaPxMKIbWooB7K1YIU3nFHVpj/5YQqhHdUES7CgIN6IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798632897;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=axAqfLD5xeV2QWbRYgf41nLavHOy8q3cN8kifW8SpT4=;
	b=h4CjPAIePNkpMo1fI/Ihbp/9d6rLvx4E6Ko3rGhQRAHbGojnOAZy6l29RVVZ0JachETF
	 KK92Uh9P5h/pMI8ymvF97X+b1omXUUosEaj8qmYUcX2/oG66PMK8udSqaBjuR15cNN0CI
	 baPpK9hfSq1qxl5/PtUwtZ9cYyQ2B1XaST92frGMEQwYdzYH/htw+xro5mLEM1nkI8T3V
	 kksSqZy9upPuJ0fXWZ6ADtb5QQu5/WeqPyAEg75Nbnq/MqoRofrY/IrrnxNOsNx77SScs
	 syxiC9sVi9cAI0GL11Yuce9Biayg6Bg1LQOlM5vLDCGoYNMjWqKj3InNzT0ZrdL7zvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=l2GcmI7x;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5749A606A335
	for <oe-kbuild@lists.linux.dev>; Wed, 30 Dec 2026 12:14:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5749A606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=l2GcmI7x
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798632897; x=1830168897;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=BpSLB1L+N0L1bmBqJ6R7g2TDu9b/EwWonfFESa0f58o=;
  b=l2GcmI7xXvsa3IFCBFFk4hFdqtQweylY+Vq2ncaGhRUbcWtTm1pN33RI
   Az+kYb8J2XVD6EmhUKXNezdj6wfEObWksInsdk10ycjc6aS9IZWUbiel6
   a3MiCgfMRrjHhGCemI3NZeDIO0er4xpuRlYKYtAhE9+HjvrT9WQ1O++y6
   IV41LEWRJaVM16OTd8rL5BnadeEPoG3NeGINopwvofIzMmaXZ4ADQA02O
   qpm5afx7dlyGgxzW9KFDCLcQ0uutnL4ogJAHd0iE0ZQ1MTrH+rmlBrdHb
   nETcT1MyS40JKlHrQ0cgVuWjI5c0cJP60pcdOFyncKUBTs9ZFNQJRfIGK
   Q==;
X-CSE-ConnectionGUID: fMQqKejIRiuwsqEiTyXo5A==
X-CSE-MsgGUID: 5860oKgYT1ud0+uYQUHTCA==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="1206457"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="1206457"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 04:14:56 -0800
X-CSE-ConnectionGUID: jfCjIfkpSOuG/N4LsIvhfg==
X-CSE-MsgGUID: IdiOo/jWSbe0XpQBmHe4VQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="20968691"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa001.jf.intel.com with ESMTP; 30 Dec 2026 04:14:54 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xisZw-000000004bR-1MKl;
	Wed, 30 Dec 2026 12:14:52 +0000
Date: Wed, 30 Dec 2026 13:14:49 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH 3/6] dt-bindings: media: Add OmniVision OV13855 sensor
Message-ID: <20261230130821.cUd6kzox-lkp@intel.com>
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
[also build test WARNING on linuxtv-media-pending/master sailus-media-tree/master linus/master v7.4 next-20261229]
[cannot apply to sailus-media-tree/streams]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Mathesh-Velayudan/media-i2c-dw9719-Add-support-for-DW9800W/20261229-144719
base:   https://git.kernel.org/pub/scm/linux/kernel/git/robh/linux.git for-next
patch link:    https://lore.kernel.org/r/20261229091725.345469-3-123v.mathesh%40gmail.com
patch subject: [PATCH 3/6] dt-bindings: media: Add OmniVision OV13855 sensor
:::::: branch date: 18 hours ago
:::::: commit date: 27 hours ago
config: nios2-allnoconfig (https://download.01.org/0day-ci/archive/20261230/20261230130821.cUd6kzox-lkp@intel.com/config)
compiler: nios2-linux-gcc (GCC) 11.5.0
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261230/20261230130821.cUd6kzox-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261230130821.cUd6kzox-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
>> Documentation/devicetree/bindings/media/i2c/ovti,ov13855.yaml:118:4: [error] no new line character at the end of file (new-line-at-end-of-file)

vim +118 Documentation/devicetree/bindings/media/i2c/ovti,ov13855.yaml

d8c592688a114d9 Mathesh Velayudan 2026-12-29   89  
d8c592688a114d9 Mathesh Velayudan 2026-12-29   90  examples:
d8c592688a114d9 Mathesh Velayudan 2026-12-29   91    - |
d8c592688a114d9 Mathesh Velayudan 2026-12-29   92      #include <dt-bindings/clock/qcom,gcc-msm8953.h>
d8c592688a114d9 Mathesh Velayudan 2026-12-29   93      #include <dt-bindings/gpio/gpio.h>
d8c592688a114d9 Mathesh Velayudan 2026-12-29   94  
d8c592688a114d9 Mathesh Velayudan 2026-12-29   95      &cci_i2c0 {
d8c592688a114d9 Mathesh Velayudan 2026-12-29   96          camera-sensor@10 {
d8c592688a114d9 Mathesh Velayudan 2026-12-29   97              compatible = "ovti,ov13855";
d8c592688a114d9 Mathesh Velayudan 2026-12-29   98              reg = <0x10>;
d8c592688a114d9 Mathesh Velayudan 2026-12-29   99  
d8c592688a114d9 Mathesh Velayudan 2026-12-29  100              clocks = <&gcc GCC_CAMSS_MCLK2_CLK>;
d8c592688a114d9 Mathesh Velayudan 2026-12-29  101              clock-frequency = <24000000>;
d8c592688a114d9 Mathesh Velayudan 2026-12-29  102  
d8c592688a114d9 Mathesh Velayudan 2026-12-29  103              reset-gpios = <&tlmm 129 GPIO_ACTIVE_LOW>;
d8c592688a114d9 Mathesh Velayudan 2026-12-29  104  
d8c592688a114d9 Mathesh Velayudan 2026-12-29  105              avdd-supply = <&avdd_cam_rear>;
d8c592688a114d9 Mathesh Velayudan 2026-12-29  106              dvdd-supply = <&pm8953_l2>;
d8c592688a114d9 Mathesh Velayudan 2026-12-29  107              dovdd-supply = <&pm8953_l6>;
d8c592688a114d9 Mathesh Velayudan 2026-12-29  108  
d8c592688a114d9 Mathesh Velayudan 2026-12-29  109              port {
d8c592688a114d9 Mathesh Velayudan 2026-12-29  110                  rear_cam_ep: endpoint {
d8c592688a114d9 Mathesh Velayudan 2026-12-29  111                      data-lanes = <0 1 2 3>;
d8c592688a114d9 Mathesh Velayudan 2026-12-29  112                      remote-endpoint = <&csiphy1_ep>;
d8c592688a114d9 Mathesh Velayudan 2026-12-29  113                      link-frequencies = /bits/ 64 <550000000 275000000>;
d8c592688a114d9 Mathesh Velayudan 2026-12-29  114                  };
d8c592688a114d9 Mathesh Velayudan 2026-12-29  115              };
d8c592688a114d9 Mathesh Velayudan 2026-12-29  116          };
d8c592688a114d9 Mathesh Velayudan 2026-12-29  117      };
d8c592688a114d9 Mathesh Velayudan 2026-12-29 @118  ...

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

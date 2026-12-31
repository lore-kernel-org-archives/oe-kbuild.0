Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798681246;
	b=QaB8wrp2oP4n/Lpd79cWyF+K3vjZg7kmIEgWZ/zB5CnLwQOl9VpvrHy4DEws5E0EX6WO
	 3lkau0OpynbReWcKH/S0zuVKX8zQTq/9dtA+IDiM2iMN2we7VEMmXeBxlaL8nztSCCy8H
	 UAs3W7cIsheOKbJoT3OcjXki5L01Dcc7Dt+JpCwsSgrjmP2WMyTKvWbbkfVYD3p+PM81e
	 f2kretjFJJwFxa5KFpmVDZiCs301c1s9wcDS6T68oIP4YgGbRFUqY+PvqluU4MOU/4u2u
	 3U3Bcis5/iZ/XjuZmfEuoQaArHQf0ddDCa/pBvdaDBQ1mCvuWigMHy6hv3Mwh9K0cKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798681246;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=y8378w3YG435hQzL0CKupDA9eZY497FsRU/ADXLgp20=;
	b=z5OuijzbCp//YuTiPAf0WevFtChyiukierwr890elKLxK5l4CL6jpfxL5Zr1Y2xcLcui
	 1eYczWv+prBzzQf9gdBQ9D+ZkdJyhaUanPTdYpnadA78JvATccCrjSfbChjdmArJglM1g
	 2z3ntovvS/wIA3Lhceb/KaJ6sVVIlB69seXceiG8sd3JLB0aTHdpkfiyhDLFcDEnNxXJC
	 9zld3+MolLnax9f79IQ+o6C+SmTWSy73iwsSWOj5uvNTWXtwaVd5GR2EvVWRJQfGCgUtn
	 53FtH1DfPNLqUjJzSLE9xMxeOdsO1Dt9Z5pHvYxLn9jKEc59swP4vsC5k9T6wuO3eeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HatxymFj;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69FB1606A31F
	for <oe-kbuild@lists.linux.dev>; Thu, 31 Dec 2026 01:40:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69FB1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HatxymFj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798681244; x=1830217244;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=6OOEoTT2/+4nk3jvnQwQzaY1xRi6JQbfFrMIeg7YXJY=;
  b=HatxymFjkDc1cSwMy2/lfPHxIwy1m1TlLpp28UM4SnUKTQRlJP4u3r4d
   1TUczCNTMkJcm7iHFf++riFt1AEUB4oHjoP8kdh/ClwRWStNolJAw2TvK
   dJatFKP3moLiSjR1sA1xTf8+oJY74hDJcXJHAyzbq51nNMbkR5XWvy+sk
   JRgXsI1k0UK4pGE/YPNJ0OFVLQvCjrPbcCN/VgNb8a36+wSIlnM4FiYDk
   20Nnv3QqhUa5g5QmBUETtz10XJR7MMTzovbT2qjiodYbisH9j+oH42R2M
   roAsmbd7YUUaHAn2AKkc0fSFvjjDpRk0P5p/ENljOXtAGQY/i0sqMcQgC
   A==;
X-CSE-ConnectionGUID: JfqFb8gZRKuR2V1yB6pyEg==
X-CSE-MsgGUID: u68HpmpVT4ahydmGMQbRtQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="2350400"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="2350400"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 17:40:43 -0800
X-CSE-ConnectionGUID: FKV41IL3SqSxx8gPF4T6IQ==
X-CSE-MsgGUID: Nkzro8keR42jGFvSdwV/wg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="20671177"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa006.jf.intel.com with ESMTP; 30 Dec 2026 17:40:42 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xj59k-000000000Br-1oRE;
	Thu, 31 Dec 2026 01:40:40 +0000
Date: Thu, 31 Dec 2026 02:40:00 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH 5/6] dt-bindings: media: Add OmniVision OV13358 sensor
Message-ID: <20261231023626.O8iUXJ7s-lkp@intel.com>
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
In-Reply-To: <20261229091725.345469-5-123v.mathesh@gmail.com>
References: <20261229091725.345469-5-123v.mathesh@gmail.com>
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
patch link:    https://lore.kernel.org/r/20261229091725.345469-5-123v.mathesh%40gmail.com
patch subject: [PATCH 5/6] dt-bindings: media: Add OmniVision OV13358 sensor
:::::: branch date: 31 hours ago
:::::: commit date: 2 days ago
config: nios2-allnoconfig (https://download.01.org/0day-ci/archive/20261231/20261231023626.O8iUXJ7s-lkp@intel.com/config)
compiler: nios2-linux-gcc (GCC) 11.5.0
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261231/20261231023626.O8iUXJ7s-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261231023626.O8iUXJ7s-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
>> Documentation/devicetree/bindings/media/i2c/ovti,ov13358.yaml:119:4: [error] no new line character at the end of file (new-line-at-end-of-file)
   Documentation/devicetree/bindings/media/i2c/ovti,ov13855.yaml:118:4: [error] no new line character at the end of file (new-line-at-end-of-file)

vim +119 Documentation/devicetree/bindings/media/i2c/ovti,ov13358.yaml

a31eee22fb55bd Mathesh Velayudan 2026-12-29   90  
a31eee22fb55bd Mathesh Velayudan 2026-12-29   91  examples:
a31eee22fb55bd Mathesh Velayudan 2026-12-29   92    - |
a31eee22fb55bd Mathesh Velayudan 2026-12-29   93      #include <dt-bindings/clock/qcom,gcc-msm8953.h>
a31eee22fb55bd Mathesh Velayudan 2026-12-29   94      #include <dt-bindings/gpio/gpio.h>
a31eee22fb55bd Mathesh Velayudan 2026-12-29   95  
a31eee22fb55bd Mathesh Velayudan 2026-12-29   96      &cci_i2c1 {
a31eee22fb55bd Mathesh Velayudan 2026-12-29   97          camera-sensor@36 {
a31eee22fb55bd Mathesh Velayudan 2026-12-29   98              compatible = "ovti,ov13358";
a31eee22fb55bd Mathesh Velayudan 2026-12-29   99              reg = <0x36>;
a31eee22fb55bd Mathesh Velayudan 2026-12-29  100  
a31eee22fb55bd Mathesh Velayudan 2026-12-29  101              clocks = <&gcc GCC_CAMSS_MCLK0_CLK>;
a31eee22fb55bd Mathesh Velayudan 2026-12-29  102              clock-frequency = <24000000>;
a31eee22fb55bd Mathesh Velayudan 2026-12-29  103  
a31eee22fb55bd Mathesh Velayudan 2026-12-29  104              reset-gpios = <&tlmm 40 GPIO_ACTIVE_LOW>;
a31eee22fb55bd Mathesh Velayudan 2026-12-29  105  
a31eee22fb55bd Mathesh Velayudan 2026-12-29  106              avdd-supply = <&pm8953_l22>;
a31eee22fb55bd Mathesh Velayudan 2026-12-29  107              dvdd-supply = <&pm8953_l2>;
a31eee22fb55bd Mathesh Velayudan 2026-12-29  108              dovdd-supply = <&pm8953_l6>;
a31eee22fb55bd Mathesh Velayudan 2026-12-29  109  
a31eee22fb55bd Mathesh Velayudan 2026-12-29  110              port {
a31eee22fb55bd Mathesh Velayudan 2026-12-29  111                  mono_cam_ep: endpoint {
a31eee22fb55bd Mathesh Velayudan 2026-12-29  112                      data-lanes = <0 1 2 3>;
a31eee22fb55bd Mathesh Velayudan 2026-12-29  113                      remote-endpoint = <&csiphy0_ep>;
a31eee22fb55bd Mathesh Velayudan 2026-12-29  114                      link-frequencies = /bits/ 64 <550000000 275000000>;
a31eee22fb55bd Mathesh Velayudan 2026-12-29  115                  };
a31eee22fb55bd Mathesh Velayudan 2026-12-29  116              };
a31eee22fb55bd Mathesh Velayudan 2026-12-29  117          };
a31eee22fb55bd Mathesh Velayudan 2026-12-29  118      };
a31eee22fb55bd Mathesh Velayudan 2026-12-29 @119  ...

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

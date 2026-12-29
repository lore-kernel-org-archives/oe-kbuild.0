Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798583110;
	b=Gkc2/Irj2XrREsBrHypBFXd3TBhITybh8/zhEuQMluQgDJNE+LN+3QlFDthabn5HUJUB
	 KwFraF+GsQTiHBlFS2GQ9kcULxPYcvd4RCrtIo6UnbHLwwP7/fnKjY4tJgIx7FRaluK/e
	 JsnQso26Q9O4F+knR8UVgHxqea61ZF603s/OVGBur7mUUf77U6lBU1VofcOJcXKp8PhFc
	 nXBzdUcVnMWX6VmUgESKvdgC5e9bt2j3bZepwDP8qqtjA2nE0XlbLjvybBIIjcJuOaBzq
	 Dhm4nV1OSYURMVp08a6T71j0AgWzAgF+iFoTDvdOsEHsyCJi4qY3cUTRlPzziqQK5wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798583110;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=35wsyitnuH6Rv3fDPmnk0zFGa1OzoJ/G1aBuZkFN9ig=;
	b=Es9GB+v5R1vcgdAi7q9x4xD4w7Jr5PHbPtdBMesr95IfNgGjTcdWe+N1NJ4ThpYQT1nd
	 qeo4ETN3E82DFf/h4bBE+ZLpmzeSWnlBmYkngG6/2P4kAE5nOXiRm+axg3Xjk3leXleZQ
	 0Hjnp8TCb6AgjzaqX2zByPVXfWxI6K7nAmhWsMCZrFiGvaTxwrpFzFr5t5LSl0DUJOOKP
	 x2EV69qEFMGvOVRFpnk33kyh6iIm9zEpduhjqLThH8idv5Jk+cPkCHom2C4jYJ3wrL1E4
	 MzspKysSH4VbXxyny2AIn0YMHUNbZckQaNYYt0xdSoG0U7JQh1LiCwL8bToq1G/7gxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="n0Al/l0p";
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB8CF606A31F
	for <oe-kbuild@lists.linux.dev>; Tue, 29 Dec 2026 22:25:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB8CF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=n0Al/l0p
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798583110; x=1830119110;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=35wsyitnuH6Rv3fDPmnk0zFGa1OzoJ/G1aBuZkFN9ig=;
  b=n0Al/l0ptOR6OdoTmYY5w0Y8L91BLcio+pNKJqHqXyXHb5bdHlxU3YHK
   LeIwLO58DtxHF0xFQgNjoslSe7i8fTs3RB/88R5rjo00I7TUWzl2vykJg
   dJDK4NazzI1aQ5ok6Uf2lGClyOOEhYLuBG7IEQgJXFM43BFg1ANi/w2jo
   6dzsaLsliY414sx2ho6o+J08zxenTyUYJV2c3UtLujjrbiLWCXssVKjIU
   I+tYiVVMV7rj/iVXRIbDUgjwWyciwq3xZcC09Bg0e1JaxoXGfCHuO9PTq
   UO+crhkF0jCVEKvAcHY55oy9i8vli1U4sMDdPLbLzxhX6AgEgrK/BxiBl
   A==;
X-CSE-ConnectionGUID: WpopGN85T2Sv5+Nal3gRTQ==
X-CSE-MsgGUID: rMLFIrjgTe+SKFAoTjBAsA==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7432334"
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="7432334"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 14:25:09 -0800
X-CSE-ConnectionGUID: C0g49wpXSuuwWOwrUgX7EQ==
X-CSE-MsgGUID: QatqB1G4SIm+I+tlnow0Bw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="22282003"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa011.fm.intel.com with ESMTP; 29 Dec 2026 14:25:08 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xifcv-000000004Ml-3L16;
	Tue, 29 Dec 2026 22:25:05 +0000
Date: Tue, 29 Dec 2026 23:24:18 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH 3/6] dt-bindings: media: Add OmniVision OV13855 sensor
Message-ID: <20261229231837.KPm7Mu6m-lkp@intel.com>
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
[also build test WARNING on linus/master v7.4 next-20261229]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Mathesh-Velayudan/media-i2c-dw9719-Add-support-for-DW9800W/20261229-144719
base:   https://git.kernel.org/pub/scm/linux/kernel/git/robh/linux.git for-next
patch link:    https://lore.kernel.org/r/20261229091725.345469-3-123v.mathesh%40gmail.com
patch subject: [PATCH 3/6] dt-bindings: media: Add OmniVision OV13855 sensor
:::::: branch date: 4 hours ago
:::::: commit date: 13 hours ago
config: nios2-allnoconfig (https://download.01.org/0day-ci/archive/20261229/20261229231837.KPm7Mu6m-lkp@intel.com/config)
compiler: nios2-linux-gcc (GCC) 11.5.0
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261229/20261229231837.KPm7Mu6m-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261229231837.KPm7Mu6m-lkp@intel.com/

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

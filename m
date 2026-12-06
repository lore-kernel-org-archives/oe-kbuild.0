Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556539;
	b=zxOBL5sFYTBfBUppy/LRtUKZBqE08a4pLrWEpICWCuBxmIcUr5we9BgkGR+yR2Pmkqxb
	 rTm9RNUJbS5LiMiLsYVow4PDnbrvnIs5opCluD0IUrGsFQIms6QA0uiy9+LXZgEnu47/V
	 ruXKMe2u2Ak0LkUJ4Jml7M95eQcglJfYilyWSSXw1gG6WHZF7nox8BDoMuCsevTUtU67d
	 VnvN9yAEIqm72awk2oQRe1FlBTmx2tUQFaZgjPv9UQAZmgucUbdUuDzlC2ORRbm3vorNy
	 aFal7u9GEHcIuEaWGsI5HvngG5JR3gmcZfjNb2vyXk+OLmT0On0W2SYuEj7brusKDRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556539;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=dNqtIoDWSEMZSxEvYJBJIiP5hgxfu5YfV4Si/mlBoao=;
	b=BMeG0BjJtjOwmSsOdtnGqV2BVzqvVYycf7u8uqyJ/rfFThQa0iFrK5OKNiJl1NpVWhZo
	 kYbiBXEa3q4FljVs/+JCRfPdrTMIQrwUbIvF/IFJrMSrg7Z+tly2+1j5NZHYdE4cTAqcM
	 tHiiUowUzxWDPcgW4k92AFklAvXuPotzRuL5FPFQzwwSDOV+/FA1nh/7BQOLgvdI2R7i1
	 j26DdrXeqQ59WeZlJUI27ZaFmONyWkr8J5OebYOppqnmk08xYlZ88GlJECgdaTtvh4s01
	 ZEf7ev7cbLnqWIU4AOqIszzSYhCGC0SqFC3yUWqeDD0LbBd2f++jU4F8dkIQGjw7h9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lILDEzX+;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFE2F606A692
	for <oe-kbuild@lists.linux.dev>; Sun,  6 Dec 2026 11:28:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFE2F606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lILDEzX+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556539; x=1828092539;
  h=date:from:to:cc:subject:message-id;
  bh=dNqtIoDWSEMZSxEvYJBJIiP5hgxfu5YfV4Si/mlBoao=;
  b=lILDEzX+Vo2vkBFbFy4ZZAK0gJ4bjqnj/jbH96Sa7RkvTjgG8qxCiFmj
   7r/U8lZGJelwLNEGfdYJChRrxL9rXhzc4OwRtOwJgWV7yb4ck2zFjF91q
   cByND6NUWrWJEW8xmCF22S2Byd4ZEVEv8pTb/KP6WVzRHPOrIX2JtcXsu
   ZE+PSjHyGh/dt+wiVhDNj2tYnuKLF9bL5o4mFfVfl1oBiBIIVLORGVe6I
   Zk3RH11T+VHhoMkYeHjc8kgt8I34bBPsGFeDUy5kLnU5qT8qtXvfVwaJe
   sLnMm/0+TeCm9XeKXFAX3lpWfEPelN3O11NshwVo9hZmFcurNgm85QWSg
   g==;
X-CSE-ConnectionGUID: n1RrF9RrStmpnsu7GZmVOA==
X-CSE-MsgGUID: Cli4YgtFSriewtevyI52Ng==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5393302"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5393302"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:28:56 -0800
X-CSE-ConnectionGUID: PMgy4E1jQha+JA0Df7ydvg==
X-CSE-MsgGUID: VKNGpbK+R9WVtznYcyI2Uw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5930807"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 06 Dec 2026 03:28:55 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaAQH-000000004wa-0Lem;
	Sun, 06 Dec 2026 11:28:53 +0000
Date: Sun, 06 Dec 2026 12:28:50 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [qcom:arm64-for-7.5 245/363]
 arch/arm64/boot/dts/qcom/kaanapali-mtp-camera-s5kjn5.dtb: /soc@0/isp@900b000:
 failed to match any schema with compatible: ['qcom,kaanapali-camss']
Message-ID: <20261205111225.i4w1kaoh-lkp@intel.com>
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
TO: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
CC: Bjorn Andersson <andersson@kernel.org>
CC: "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>
CC: Abel Vesa <abel.vesa@oss.qualcomm.com>
CC: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
CC: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/qcom/linux arm64-for-7.5
head:   286c11fc35dcd121fed499cbab4ca5f0dbc9f35d
commit: 807dfb950e3e4f447b7e75db8afaea8c20580e34 [245/363] arm64: dts: qcom: kaanapali-mtp-camera-s5kjn5: Add DT overlay
:::::: branch date: 11 hours ago
:::::: commit date: 2 days ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261205/20261205111225.i4w1kaoh-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261205/20261205111225.i4w1kaoh-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261205111225.i4w1kaoh-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
>> arch/arm64/boot/dts/qcom/kaanapali-mtp-camera-s5kjn5.dtb: /soc@0/isp@900b000: failed to match any schema with compatible: ['qcom,kaanapali-camss']
>> arch/arm64/boot/dts/qcom/kaanapali-mtp-camera-s5kjn5.dtb: /soc@0/phy@9523000: failed to match any schema with compatible: ['qcom,kaanapali-csi2-phy']
   arch/arm64/boot/dts/qcom/kaanapali-mtp-camera-s5kjn5.dtb: /soc@0/phy@9525000: failed to match any schema with compatible: ['qcom,kaanapali-csi2-phy']
   arch/arm64/boot/dts/qcom/kaanapali-mtp-camera-s5kjn5.dtb: /soc@0/phy@9527000: failed to match any schema with compatible: ['qcom,kaanapali-csi2-phy']
   arch/arm64/boot/dts/qcom/kaanapali-mtp-camera-s5kjn5.dtb: /soc@0/phy@9529000: failed to match any schema with compatible: ['qcom,kaanapali-csi2-phy']
>> arch/arm64/boot/dts/qcom/kaanapali-mtp-camera-s5kjn5.dtb: /soc@0/phy@952b000: failed to match any schema with compatible: ['qcom,kaanapali-csi2-phy']
>> arch/arm64/boot/dts/qcom/kaanapali-mtp-camera-s5kjn5.dtb: /soc@0/phy@952d000: failed to match any schema with compatible: ['qcom,kaanapali-csi2-phy']

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

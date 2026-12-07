Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643042;
	b=O9bCYQVo1mr8yuBj9yEYQ5jbhFnbfNpfz/SdlYE4ZR+6RchTlA12IXopi/5Vnte8pVQ5
	 EMmEj/mD/ZpFj19eAyVzw3vwMXGfkJoGA9RxMR8I2wBbFip21/Twxwq+1JEU0FEsqiKYF
	 VJw6ARfYZWRk3es6Nqm2yO//H+Th7G+Agf0L7UWcbsbdTcaRTusSRyTOixVQZ5H9k3eZX
	 /OGZH47Ev23h4iD+eBhY+U2lCtJzABipwBXpAkAzJJhVpgGKF2Xhex7spwiWmMcnj+EmS
	 FXwVUoL75h88cZBhdChUzjDT6C6gIY+V9G1qo4qL5JpIfGHDybaob+HzF8DWXoY9uVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643042;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=uV44hX4HKUgwyNUtOEYEQF4qVdbIg4eiegVGUw1dWRA=;
	b=N6ET9L+NkDtZUsMUiVTIGs+w48gfbukeHAgDYl0T415vem2Bj/g+y4RfkxypUR269n/t
	 q5bYagUkZuknWTpBJhgqdes9XoMTKZo55IVPgjjQ1hS/FwLutwGg5twEfANSDR8kAdhYw
	 vi7WorSpQvx8EQnqtlgxRMvWlf17+QFMUDuTZeAx6wtsm+4djJgdCpuUCzIq1qzgP7BBy
	 pjshjJMrSxOrZZgcKbrY4KmpQ3qQVZQVJRQ4RYsszPL94pgkTSp3e8N7RH7xE6JYh/B9r
	 uYuv8tvjGpzJhpsnW/cMd2edo5EePQ54wlXNbtlZVK3F8CAcHFTs8IrMAj255cpq9Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=J5cSWvjy;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E551F606A31D
	for <oe-kbuild@lists.linux.dev>; Mon,  7 Dec 2026 11:30:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E551F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=J5cSWvjy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796643041; x=1828179041;
  h=date:from:to:cc:subject:message-id;
  bh=uV44hX4HKUgwyNUtOEYEQF4qVdbIg4eiegVGUw1dWRA=;
  b=J5cSWvjyTDMTNJvVLP3KlH/Lqmc0mFl57kt/F4j9xDtyfXL8+W4/keSe
   c0Sq2YhOkBnMM1oZuf/VXZi3tuuWCz8fWJlio8JD1Ff3TtlJEkwY3chda
   n0dWc7ySpjWtWU+KeBcmB5KH2TcrnA8BTlJwcqi+C41gtETkm/qS/j8kn
   o9t68DpQG2HzmvTmmVbHP3phJNV7N93ndH9YJ/lkJrhXqlP/LDKdxkc/r
   y70IHGO+jkydq1CG4lssAW4F6y/gjt4eWdddCCOUJ9+pq+EGd13b834kA
   YLwWEiIL8p2RQ+SEguIml9DXKpVmbZ93EX+JLzLbbFiUpKxHwWfwWHnTO
   A==;
X-CSE-ConnectionGUID: Ynyl3005QrSsxqKwcyS8WA==
X-CSE-MsgGUID: UZaTl1xXRgCMrPafUCb3aA==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5438584"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5438584"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 03:30:41 -0800
X-CSE-ConnectionGUID: tLr17PIBQ1G4Ybws64gFgA==
X-CSE-MsgGUID: m6qhAQ8rTauSTkRTS4VrpQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14824330"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa009.fm.intel.com with ESMTP; 07 Dec 2026 03:30:41 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaWvW-000000005Ug-3lNz;
	Mon, 07 Dec 2026 11:30:38 +0000
Date: Mon, 07 Dec 2026 12:30:25 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [qcom:arm64-for-7.5 339/364]
 arch/arm64/boot/dts/qcom/sm8750-lenovo-elden.dtb:
 /soc@0/geniqup@8c0000/i2c@888000/pmic@2f: failed to match any schema with
 compatible: ['willsemi,wl2868c']
Message-ID: <20261207122119.MWtm5ghU-lkp@intel.com>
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
TO: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
CC: Bjorn Andersson <andersson@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/qcom/linux arm64-for-7.5
head:   3aacab7e565ecdd591d174b67a33e07d5da23ed5
commit: ca0eb21c27772d08352fa34281a7991ab1aaa898 [339/364] arm64: dts: qcom: sm8750-lenovo-elden: add Lenovo Legion Y700 Gen4
:::::: branch date: 31 hours ago
:::::: commit date: 3 days ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261207/20261207122119.MWtm5ghU-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261207/20261207122119.MWtm5ghU-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261207122119.MWtm5ghU-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
   arch/arm64/boot/dts/qcom/sm8750.dtsi:3478.27-3565.6: Warning (avoid_unnecessary_addr_size): /soc@0/display-subsystem@ae00000/dsi@ae94000: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
   arch/arm64/boot/dts/qcom/sm8750.dtsi:3587.27-3650.6: Warning (avoid_unnecessary_addr_size): /soc@0/display-subsystem@ae00000/dsi@ae96000: unnecessary #address-cells/#size-cells without "ranges", "dma-ranges" or child "reg" or "ranges" property
>> arch/arm64/boot/dts/qcom/sm8750-lenovo-elden.dtb: /soc@0/geniqup@8c0000/i2c@888000/pmic@2f: failed to match any schema with compatible: ['willsemi,wl2868c']
   arch/arm64/boot/dts/qcom/sm8750-lenovo-elden.dtb: clock-controller@aaf0000 (qcom,sm8750-videocc): clocks: [[36], [108], [37]] is too long
   	from schema $id: http://devicetree.org/schemas/clock/qcom,sm8450-videocc.yaml
   arch/arm64/boot/dts/qcom/sm8750-lenovo-elden.dtb: watchdog@16410000 (qcom,apss-wdt-sm8750): compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,apss-wdt-sm8750', 'qcom,kpss-wdt'] is too long
   	['qcom,apss-wdt-sm8750', 'qcom,kpss-wdt'] is too short
   	'qcom,apss-wdt-sm8750' is not one of ['qcom,apss-wdt-glymur', 'qcom,apss-wdt-hawi', 'qcom,kpss-wdt-ipq4019', 'qcom,apss-wdt-ipq5018', 'qcom,apss-wdt-ipq5210', 'qcom,apss-wdt-ipq5332', 'qcom,apss-wdt-ipq5424', 'qcom,apss-wdt-ipq9574', 'qcom,apss-wdt-ipq9650', 'qcom,apss-wdt-kaanapali', 'qcom,apss-wdt-maili', 'qcom,apss-wdt-msm8226', 'qcom,apss-wdt-msm8974', 'qcom,apss-wdt-msm8994', 'qcom,apss-wdt-nord', 'qcom,apss-wdt-qcm2290', 'qcom,apss-wdt-qcs404', 'qcom,apss-wdt-qcs615', 'qcom,apss-wdt-qcs8300', 'qcom,apss-wdt-sa8255p', 'qcom,apss-wdt-sa8775p', 'qcom,apss-wdt-sc7180', 'qcom,apss-wdt-sc7280', 'qcom,apss-wdt-sc8180x', 'qcom,apss-wdt-sc8280xp', 'qcom,apss-wdt-sdm845', 'qcom,apss-wdt-sdx55', 'qcom,apss-wdt-sdx65', 'qcom,apss-wdt-shikra', 'qcom,apss-wdt-sm6115', 'qcom,apss-wdt-sm6350', 'qcom,apss-wdt-sm8150', 'qcom,apss-wdt-sm8250', 'qcom,apss-wdt-x1e80100']
   	'qcom,kpss-wdt' was expected
   	'qcom,scss-timer' was expected
   	'qcom,apss-wdt-sm8750' is not one of ['qcom,kpss-wdt-apq8064', 'qcom,kpss-wdt-ipq8064', 'qcom,kpss-wdt-mdm9615', 'qcom,kpss-wdt-msm8960']
   	'qcom,msm-timer' was expected

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

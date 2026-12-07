Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796624439;
	b=k0PE4jTDNtWfh2pxH0uAmc7Xxr6RKtW6SUpOlXkvYNSyBnTI5cA8DkkpAL+xZba32VnK
	 vKTeNwV19tVBjVi83e4tSo7tu3VPodbqgekwan9e/N8I30cY5BnkNi9SwQVue0tYmxjmZ
	 qQG4n2mOaOjv+IJROfVnlI7WJceiTNvY8T6enOysuAfmdY4xYyrpjtwihzSkKcKsgavx6
	 entJe/hwRxtg46ZbQllodLUjQ4dsWAZjMzEKPDp/ElNZyU1squE2Z1qlQ6b1TMLP4rAz1
	 n8ihcb8zuKIQTIlculU6pD7zTVYnLYnSSebVlftoqaQFCrOFp3Nu4sR4ynQBeEKoI4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796624439;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=A6gdqEX9Ue7js4wVQH1hZ2C23jBCnWnkGAGZnvgMhBw=;
	b=Hj1miMSesg6U9+KLRzU09P5QXoVsNiHXuFloVfyHLQoa7EnAkT3fWfT3h6VobOCMVSTu
	 YLez/1W8Jb7GndTOUh7ojve3689fHy+FDRj3FqD/l/bRRE14nBBg5MMhqOR0Z1Hitc+es
	 ADWgpetoRwYmZQPp99KWhhBSPgzsXULCkBxwlLYv9pLGpfHMn9LAKrqPULtkCXF0hHLho
	 bUbbRnrBksOSUmFQ35LS2hbRSfTCxZ7t/u1ZSrHQqUWhXadNS3GG0tQpZcQcdjOfQKF4Y
	 g3ZjHhrg8jsq4b32mzsXRXN/T/YnQzO7b+I9XlEZashxpfqFrG8VMWBOZVt7HgpCcWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HpELdaZ6;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C447606A321
	for <oe-kbuild@lists.linux.dev>; Mon,  7 Dec 2026 06:20:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C447606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HpELdaZ6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796624439; x=1828160439;
  h=date:from:to:cc:subject:message-id;
  bh=A6gdqEX9Ue7js4wVQH1hZ2C23jBCnWnkGAGZnvgMhBw=;
  b=HpELdaZ6+5J9GNZAfwl1WE2ceulbFUsSZrsodsRmDLXzMuABAWBlXKVb
   Ob8ejW7F5Tv/z/9lWtdz5T9xY1hsMc4AC75K7l5SOw9UARa4abs5SCt4d
   pg3kLetYjtN/N5Cx7j5CSGooEbSjHhYFuoI5iOn/Ateyaw0qApWbDpiHp
   96SBTBP7ajRNkgXFIE63DP0+j9d8WIloOKr2wvWec2O5HOFP7YH21eStI
   3fC0q3mvLCjtnHusQ3V6Djj0pQw4L/mzDA7jK5O9JpTB+9CHZxEmTSIyW
   kR7egxB7YyA/AHBhNHJTQxQlwaLBlK3QqV0vNZ83de1ZOIz74xbrlm8Xp
   A==;
X-CSE-ConnectionGUID: mFCxDtyrSGiaqhH0jXsVgg==
X-CSE-MsgGUID: bluPbTWmQRK0VF1ZzDAbLw==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5378058"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5378058"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 22:20:37 -0800
X-CSE-ConnectionGUID: VGHbumhjTc6byKd555XDQA==
X-CSE-MsgGUID: GSl0YPwZSOGd7scQHGimpQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="15183623"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa010.fm.intel.com with ESMTP; 06 Dec 2026 22:20:36 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaS5R-000000005Os-2Ecp;
	Mon, 07 Dec 2026 06:20:33 +0000
Date: Mon, 07 Dec 2026 07:20:30 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [qcom:arm64-for-7.5 160/364]
 arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a14-ux3407na.dtb:
 /soc@0/clock-controller@15220000: failed to match any schema with compatible:
 ['qcom,glymur-av1ecc']
Message-ID: <20261207071028.zinwl7s8-lkp@intel.com>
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
TO: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
CC: Bjorn Andersson <andersson@kernel.org>
CC: Abel Vesa <abel.vesa@oss.qualcomm.com>
CC: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/qcom/linux arm64-for-7.5
head:   3aacab7e565ecdd591d174b67a33e07d5da23ed5
commit: 317a30a3e423c411c3a5d80584e056704d6eb649 [160/364] arm64: dts: qcom: glymur: Add support for AV1E clock controller
:::::: branch date: 26 hours ago
:::::: commit date: 4 weeks ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261207/20261207071028.zinwl7s8-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261207/20261207071028.zinwl7s8-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261207071028.zinwl7s8-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
>> arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a14-ux3407na.dtb: /soc@0/clock-controller@15220000: failed to match any schema with compatible: ['qcom,glymur-av1ecc']
--
>> arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dtb: /soc@0/clock-controller@15220000: failed to match any schema with compatible: ['qcom,glymur-av1ecc']
--
>> arch/arm64/boot/dts/qcom/glymur-crd.dtb: /soc@0/clock-controller@15220000: failed to match any schema with compatible: ['qcom,glymur-av1ecc']
--
>> arch/arm64/boot/dts/qcom/glymur-hp-elitebook-x-g2q.dtb: /soc@0/clock-controller@15220000: failed to match any schema with compatible: ['qcom,glymur-av1ecc']
--
>> arch/arm64/boot/dts/qcom/glymur-lenovo-yoga-slim7x.dtb: /soc@0/clock-controller@15220000: failed to match any schema with compatible: ['qcom,glymur-av1ecc']
--
>> arch/arm64/boot/dts/qcom/glymur-qcb.dtb: /soc@0/clock-controller@15220000: failed to match any schema with compatible: ['qcom,glymur-av1ecc']
--
>> arch/arm64/boot/dts/qcom/kalambo-crd.dtb: /soc@0/clock-controller@15220000: failed to match any schema with compatible: ['qcom,glymur-av1ecc']
--
>> arch/arm64/boot/dts/qcom/mahua-crd.dtb: /soc@0/clock-controller@15220000: failed to match any schema with compatible: ['qcom,glymur-av1ecc']
--
>> arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dtb: /soc@0/clock-controller@15220000: failed to match any schema with compatible: ['qcom,glymur-av1ecc']

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

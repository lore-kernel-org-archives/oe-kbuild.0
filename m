Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556538;
	b=uT2ZAiK6Ad4m7pk7AGRlNavdWH5+zmkReTqnSxx3vvXHILJV2Tn7fOpaUXsUsUpKWJJj
	 qo2BzjQhfCehAGGrJR6pFkN0L6PXTZEERQsuMqXBv7pO1bdqFgEEro4pq8QZo4W7k7K25
	 Fq73m3+pfLIymbdXPVPWzwSjnChP4EKkNnUnEig74koqTNPVMZtGO4Z3W8ut4AhL0nH0z
	 r7NDvqUconMaFH1NpKE6ypcXs8M3SbBtr3HmrFTujW6Kw7zDlN5CjNac2utQdQDrLNnO0
	 F8RxxWvyhKVzjZeD3v81frsXFi1e92TH9ocV/qD/csRpJkhf3UOhuuPpZXsEmhESuDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556538;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=MVX4x85jnDiU/t/Ev1cKFuJhwryCAusFNcHSNr78P8U=;
	b=ZN81PEVAaurg55/q7FJHrcZ4UWujDWemtTuip0zEzLqsrWk0R++upVF9DZBUx8ufFhpY
	 ps208vKzAhnyc9atK3uG6ZBPIvL8kMgLWgcHK+f+/q6WDE1JmfUaV5gnW77x18PjxpMVW
	 RYPe5yknUg6f7IoYuRr9DNEqpvh3oZlJdZzpHms6bowTiIvfCP/Nwf/DfhqjvPq3DA+Ey
	 Chs1HDEIowP9A0u3eFzC8/mzsVf9PQJvt8gBpmpuN7uM8hKOn8tpLj34NvJVag4kmfZrE
	 KpzmNZRr/Pas7uuylEqyxVhUulxZNm8EDnYAUq7VqmA24xaz+/sEoqt/gGBCNCKCiuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BVLax12u;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80C63606A339
	for <oe-kbuild@lists.linux.dev>; Sun,  6 Dec 2026 11:28:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80C63606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BVLax12u
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556537; x=1828092537;
  h=date:from:to:cc:subject:message-id;
  bh=MVX4x85jnDiU/t/Ev1cKFuJhwryCAusFNcHSNr78P8U=;
  b=BVLax12uOyJsekXPaueo2ZJrMM4EuseDTHgSwJroI0J1b5GEpjs8ESNA
   3ZP9U5rL0D82DKzr218LMSoJmufAHoyjNd56OjEwo9Gc9wzuKrKQRdIag
   70YVyQUJRrQcoGmmB0/orQk2LGmS4cSm6qZe8l80FiMwTdrFoOPBosO21
   iOOmjqvpgMyMCRtCiuT7hrO3rye7++yCyH0oc7vKmTgdskdHWUlds8PHl
   YVxJClmLp2qEAtcA9uIP4InX3X/L/db8ZrEtvSr/zp//HZyyLY0YrawID
   LoYBMlSb+i8gbVlLBZBcOphnOR7HIaw7SrupxlsxB4gGUd87R5Tm5mqbw
   A==;
X-CSE-ConnectionGUID: M+I0nykBRdmgRsTjqBIkzA==
X-CSE-MsgGUID: UY/BWGkvSzi/Ogp7UBJleg==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5498695"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5498695"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:28:55 -0800
X-CSE-ConnectionGUID: okUbXv5bR5S0kmn2vmdSTQ==
X-CSE-MsgGUID: uTmZ7ZUkTpmzwUUaGfldFw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14804099"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 06 Dec 2026 03:28:55 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaAQG-000000004wI-3VGY;
	Sun, 06 Dec 2026 11:28:52 +0000
Date: Sun, 06 Dec 2026 12:28:17 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [qcom:arm64-for-7.5 160/351]
 arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a14-ux3407na.dtb:
 /soc@0/clock-controller@15220000: failed to match any schema with compatible:
 ['qcom,glymur-av1ecc']
Message-ID: <20261205020936.7hnWXJUc-lkp@intel.com>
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
head:   07d2ce36022ed85f4dd13003a094e6bce7a7c8c0
commit: 317a30a3e423c411c3a5d80584e056704d6eb649 [160/351] arm64: dts: qcom: glymur: Add support for AV1E clock controller
:::::: branch date: 3 hours ago
:::::: commit date: 4 weeks ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261205/20261205020936.7hnWXJUc-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261205/20261205020936.7hnWXJUc-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261205020936.7hnWXJUc-lkp@intel.com/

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

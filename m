Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796710275;
	b=id8Sb0AJAKOB29Tw/FyRwoQbc6Mww1pP48hxqX2EGm/dYjVZYerAMcpZV921sfFwsPPZ
	 AH/Uh1nGpE4zF6Nn2KFzudk8KqbZ2ohjSVvEZJEf6gqBvk+fwNG68rGTj9XY9lEr9rFWk
	 abmx9kX9IyeNLWJucZ2fdE9ZJGN/aIJXSQs7WvVnwCwgH9hyT9WApaV5ILz9gzvXQ53fk
	 /sRDmTPYMKVxs209kcS7Z//4Es2sC5RoIZL07eFAPs0Rd8ob3EGj8t4FdErNignvWZoL1
	 w8eii1L+48T7L/OPHmBjQ7a2myeOfC0A0x+0lhShFkoPPUMclYpfVvJraxN30XgAJwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796710275;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=tofIA15KmFHEWLiZTLRY9RKN4muIMPd92U2F9AwNzAE=;
	b=qbvQ4Y57FDFUtcJ5P/xERHNCvep9ulbN026gsw5I+USgjO6XWMvYhqpKwZek46tGpl/B
	 pDBKG/AmaqG/uHsEqMPSDizYKirhaOR208V0qihfWvooGdi0TugNfI5qkMTgrn+MR0F0z
	 4ab8v1JPL6YgNC7ebBZD47PwPCkOlnS3FmvF+1S1MEVF8w35suZJpKEJXQHyJqdOa+9eH
	 UaJLQxCz7JPvYXRRkVmgM9b8gQq+rTe87qrxBN0wVZdJE5ZJ8az7lgNk4m2IqhgNA6h9C
	 RYw9CNq49KOtWXuzyvhCmJyyVkaPr0tej6XJ6blD1025MT//tgqfM0rSBF8qOTIOKpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=l+ks0UW9;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19F14606A31D
	for <oe-kbuild@lists.linux.dev>; Tue,  8 Dec 2026 06:11:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19F14606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=l+ks0UW9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796710274; x=1828246274;
  h=date:from:to:cc:subject:message-id;
  bh=tofIA15KmFHEWLiZTLRY9RKN4muIMPd92U2F9AwNzAE=;
  b=l+ks0UW9vT2VIMsmpdLd4tVFHkQZIKT35d0FU04YzAYfLCm54Vc3g5+k
   FKLYPooBuTMyXbWDTn7OnKuXQ8xSoJuOgx9KKBV30wYAhq05kjF6BHULl
   i4THKSylEFBytqMsSpD0p4xnOYRypK/9tcRVNok3u2RViFDtm49zGMNHx
   oUpfd0YDqvFseOCAWBpSEhOWqgOXDFsjur9uMxZ9MxpMWUNY18GJKOVS3
   3YV6sjl6tpIdF6N4AuU7kDrpN5N346WJsy4m/4OmR2SzkXyY1K6Te7JJf
   Xu2ze+ejjHgrX9UOB3XRZmtwJX29AZlNoS9sEs30sk57DdPTSsOQhVYZI
   A==;
X-CSE-ConnectionGUID: oPpRUtC7QUmRIb0ARQLdJA==
X-CSE-MsgGUID: PX4Pl3sYTdC7QeJy/GSYFg==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5749356"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5749356"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 22:11:14 -0800
X-CSE-ConnectionGUID: 4K/GXW2BRxGD+FVE7X4EcQ==
X-CSE-MsgGUID: 2ShOOFM7QOCWuXld01nF3g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15361019"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa009.jf.intel.com with ESMTP; 07 Dec 2026 22:11:13 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaoPu-000000005ny-2c60;
	Tue, 08 Dec 2026 06:11:10 +0000
Date: Tue, 08 Dec 2026 07:10:42 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [qcom:arm64-for-7.5 160/386]
 arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a14-ux3407na.dtb:
 /soc@0/clock-controller@15220000: failed to match any schema with compatible:
 ['qcom,glymur-av1ecc']
Message-ID: <20261208070701.XYqQ4N2H-lkp@intel.com>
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
head:   6c353dcfe604092f223c2b4f133925a1c4a9d07b
commit: 317a30a3e423c411c3a5d80584e056704d6eb649 [160/386] arm64: dts: qcom: glymur: Add support for AV1E clock controller
:::::: branch date: 7 hours ago
:::::: commit date: 4 weeks ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261208/20261208070701.XYqQ4N2H-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261208/20261208070701.XYqQ4N2H-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261208070701.XYqQ4N2H-lkp@intel.com/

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

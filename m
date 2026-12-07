Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796624438;
	b=NEUHRN2XOf4c6dSS7/zYJCQbhZBt2tHFjQLPGB+9M4eeAiylPFuzOF/Lp+NDiONQQOI1
	 DDtxF6qLJgLJzdPOh7c4qUlPDjbw5/QISeFxpct9mh4juBqWPcku022siPf+tsGMIgJpb
	 CIRaVu53ymlZGaYnspzm0G1KYrTB+AAN4LdNL6V/bi7hyjyCD74yi/PT5Gws68LBLqi3h
	 +fm9jKBxQN+0N42uCbRj2R7TmOhkX9vWw3zuU9xmsNpOGGvlHUPSZAe2XlPCCqC8MW0+I
	 C0OcnUfJqK5PZL74L2INZ4oqxk9kwQW4rjzrFpL3qhS8MnI8So3GNwRehwxeZfxAqzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796624438;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=/hIRbkF5p/TnZuNytZneH5rZk9CHPB9Ow/uo/RKmqTA=;
	b=lTJjCVtbRKy+Z2SZdvUiQp4njTdL4tpdtbyl4ZxF760zC1g8+GIJaoajB88p3kNncNoK
	 DXqIsZfoOls1w/02Nr+WeaQh2OpaBvmVApdE6tv0WmdOMblqJPS/8IfvZ3bCVf7z075kf
	 HVfBmnF/ndOb8nl4/pV+7vUT2aljXCugi1IcQoQ/GUer+BYkD2hck2ib640leirjSQDnA
	 C4l+Mals0UlZ+WQoTDUxhCXgzc8l4nXL5kzXmAsl+Se5OcTq3KCFxCvNn2SpL6MemaNCp
	 mzUQo0haWgDHaDPg7QDD+Mq8xhtONg5EOn+nFByyErau5Sz1kejjvk62hCPQqS/CjLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nlK1C9D9;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B12B606A31D
	for <oe-kbuild@lists.linux.dev>; Mon,  7 Dec 2026 06:20:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B12B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nlK1C9D9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796624437; x=1828160437;
  h=date:from:to:cc:subject:message-id;
  bh=/hIRbkF5p/TnZuNytZneH5rZk9CHPB9Ow/uo/RKmqTA=;
  b=nlK1C9D9jWiEBqCFbwWF71Ub2afFujaKfG7Fa+DdM671B7xf6Ls7eROR
   e3ha3cxZunf/90F7Xe9W9hT0HkG3WsqqhasXo7rNgbLbtRzUj7YPk2W3q
   vURxKvJqo0gadbpYNpHNykF/iYIFE8ebqqMDlNHWl1KndPvERHB2bAkDz
   Zbs7XzKr49mXMYA6TL/8pbKrp0xZUVyLStAHISUb65TULWdKPfdUW2G6g
   J63sF49f6qwSg/ttIuZvaT7O9XhpLD6WBxdcjJikNW5igtyDmGvDCCECa
   mAKJppiXG+eaT0kF3B+FdG+XJpfSssA03U9c+vIQKxmDdxQboRaxZT6iO
   g==;
X-CSE-ConnectionGUID: F5QocJEBQ7SPG0pGCYBBGg==
X-CSE-MsgGUID: vu6KGJRdQX2/EmntneESsw==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5378057"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5378057"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 22:20:36 -0800
X-CSE-ConnectionGUID: U1lFso5eSl2zb4vEer/VEA==
X-CSE-MsgGUID: KkwOP7QeR5GpPZKRNJe1Qw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="15183621"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa010.fm.intel.com with ESMTP; 06 Dec 2026 22:20:36 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaS5R-000000005Ou-2Sr2;
	Mon, 07 Dec 2026 06:20:33 +0000
Date: Mon, 07 Dec 2026 07:20:31 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [qcom:arm64-for-7.5 195/364]
 arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a14-ux3407na.dtb:
 /soc@0/geniqup@ac0000/i2c@a84000/embedded-controller@76: failed to match any
 schema with compatible: ['asus,zenbook-a14-ux3407na-ec']
Message-ID: <20261207071122.Gf05CpSe-lkp@intel.com>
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
TO: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
CC: Bjorn Andersson <andersson@kernel.org>
CC: Abel Vesa <abel.vesa@oss.qualcomm.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/qcom/linux arm64-for-7.5
head:   3aacab7e565ecdd591d174b67a33e07d5da23ed5
commit: 2622886dcb5fcc519cd8e697e35c476c1b46392f [195/364] arm64: dts: qcom: glymur-zenbook-a14: Add Embedded Controller
:::::: branch date: 26 hours ago
:::::: commit date: 3 weeks ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261207/20261207071122.Gf05CpSe-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261207/20261207071122.Gf05CpSe-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261207071122.Gf05CpSe-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
>> arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a14-ux3407na.dtb: /soc@0/geniqup@ac0000/i2c@a84000/embedded-controller@76: failed to match any schema with compatible: ['asus,zenbook-a14-ux3407na-ec']
   arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a14-ux3407na.dtb: /soc@0/clock-controller@15220000: failed to match any schema with compatible: ['qcom,glymur-av1ecc']

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

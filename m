Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797141147;
	b=vPRigVTdVk//EZU82Up7FhDruRAY73C5XKehqwFFw6bWKHTHwMxUqupsgPjWDgFEBYKO
	 YH1Pu7YIHgF4Awvyv9fN9LEwr8GjJBcWfnZJj7zqd+wKVZCwlIAClgKSlGXmRTVSfI2Hz
	 C3aII+w6psYhCUaCIzUJ/QIg+Y76YBzpIhyGQOGFcvantz3G7N+T7opCyi96+5SnP1QZU
	 PGicfhWKn7RXRaOGQ6FAmTU7j/lfn2K5n0EElwFpifvJIJIeEnLhCD05LKCEK693+rXLY
	 GFQzHMGEThwlf+7qx9gHc7fCi0YJUmzUZ3eIVnQpE0zPG3NLArdGN0RLPFFNVEHYtCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797141147;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=bh0/XzeUEK8J2bgcemmjv9OEDsVdOftsJ4KioZgKo6k=;
	b=YI5pi+J/FfJLB/TXZtAh7g6MZr+zIWrX1MZY+1dU9ZJlIznUOMQgIEdVepcRvL14dw8w
	 njtJXyaHUL/Y+tHDdfm5t85WQ2iGEwgxwAq8Mxtbc3GFVeB78UR1ZlKLwAgzJBlP/sfV+
	 qj3O/48em5e4FkM4ZgMlYGpvOyYClI6mBT3p3GpPJ6OEIyIKGBF0sY6h0995hENPjXNCk
	 OG/y6OvzIZH3sj08zdOfKnEzeEfc1jh5Xkg9GeHO/9cvnmAZU/vlLF6H8mJSz2x4V7vrM
	 U5hH8vRApRwI744Gx2OgaVnIp/vJ7kPuz9HGVq4bnTMLfmChiIF4ReYnWOnZpp8CvGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HhvPgZMs;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76CA8606A334
	for <oe-kbuild@lists.linux.dev>; Sun, 13 Dec 2026 05:52:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76CA8606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HhvPgZMs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797141147; x=1828677147;
  h=date:from:to:cc:subject:message-id;
  bh=bh0/XzeUEK8J2bgcemmjv9OEDsVdOftsJ4KioZgKo6k=;
  b=HhvPgZMs7wereK4qDkzONeJhCvXsnyLoOYhTaYS2hytsUVeTZlLuLMv2
   09jnjvpoN6Zsld16ne6nGZ6axNtyy7fX4KAkzA/xgtCA5Q8HrKH/tVdU8
   UDwEjlCw2pDQxnmGXtDAGPdxWljWSrMOWTS/IXfUC167jIwvFStUxRzVG
   eX/4tsB4uEWgZnxinmWAEGaF/QNLc6FuJsC01TcuGLiKo9WagwBQ/IgJd
   XQHA/WSW0nEEC0gw3zILBNrCxI8isut9rNFcCYIpHGcBrNAEDc66ho2ka
   WvzukUn2ppbQgIr9ora1BX1PhemRiycsJZPI2Oa6IzvzQZV197rkmCgpV
   A==;
X-CSE-ConnectionGUID: xdS4sbIDRI+Y2dz9S5AqaA==
X-CSE-MsgGUID: zgwaJsZvQcOK/fFgY91oKw==
X-IronPort-AV: E=McAfee;i="6800,10657,11994"; a="6161026"
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="6161026"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 21:52:26 -0800
X-CSE-ConnectionGUID: C8YdJ5JJT5SYKjrc0hQWhA==
X-CSE-MsgGUID: y4Sie6CLQwWgh1aEZmDEFQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="16189554"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa004.fm.intel.com with ESMTP; 12 Dec 2026 21:52:25 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xccVT-000000002Kz-0MJ0;
	Sun, 13 Dec 2026 05:52:23 +0000
Date: Sun, 13 Dec 2026 06:51:29 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [qcom:arm64-for-7.5 393/406]
 arch/arm64/boot/dts/qcom/glymur-lenovo-yoga-slim7x.dtb:
 /soc@0/geniqup@ac0000/i2c@a84000/embedded-controller@70: failed to match any
 schema with compatible: ['lenovo,yoga-slim7x-gen11-ec']
Message-ID: <20261213064421.uBxZbg3b-lkp@intel.com>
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
TO: Oleg Keri <okerixx@gmail.com>
CC: Bjorn Andersson <andersson@kernel.org>
CC: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
CC: Abel Vesa <abel.vesa@oss.qualcomm.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/qcom/linux arm64-for-7.5
head:   90a44fb36062b767370792952417b1bf5ba729dd
commit: b58098d4bf1f69d40452113c1c4743d7b23676e6 [393/406] arm64: dts: qcom: glymur-lenovo-yoga-slim7x: add the embedded controller
:::::: branch date: 2 days ago
:::::: commit date: 2 days ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261213/20261213064421.uBxZbg3b-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261213/20261213064421.uBxZbg3b-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261213064421.uBxZbg3b-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
>> arch/arm64/boot/dts/qcom/glymur-lenovo-yoga-slim7x.dtb: /soc@0/geniqup@ac0000/i2c@a84000/embedded-controller@70: failed to match any schema with compatible: ['lenovo,yoga-slim7x-gen11-ec']
   arch/arm64/boot/dts/qcom/glymur-lenovo-yoga-slim7x.dtb: codec@6a70000 (qcom,glymur-lpass-rx-macro): compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,glymur-lpass-rx-macro', 'qcom,sm8550-lpass-rx-macro'] is too long
   	'qcom,glymur-lpass-rx-macro' is not one of ['qcom,sc7280-lpass-rx-macro', 'qcom,sm6115-lpass-rx-macro', 'qcom,sm8250-lpass-rx-macro', 'qcom,sm8450-lpass-rx-macro', 'qcom,sm8550-lpass-rx-macro', 'qcom,sc8280xp-lpass-rx-macro']
   	'qcom,glymur-lpass-rx-macro' is not one of ['qcom,eliza-lpass-rx-macro', 'qcom,kaanapali-lpass-rx-macro', 'qcom,sm8650-lpass-rx-macro', 'qcom,sm8750-lpass-rx-macro', 'qcom,x1e80100-lpass-rx-macro']
   	from schema $id: http://devicetree.org/schemas/sound/qcom,lpass-rx-macro.yaml
   arch/arm64/boot/dts/qcom/glymur-lenovo-yoga-slim7x.dtb: /soc@0/codec@6a70000: failed to match any schema with compatible: ['qcom,glymur-lpass-rx-macro', 'qcom,sm8550-lpass-rx-macro']
   arch/arm64/boot/dts/qcom/glymur-lenovo-yoga-slim7x.dtb: codec@6a90000 (qcom,glymur-lpass-tx-macro): compatible: 'oneOf' conditional failed, one must be fixed:
   	['qcom,glymur-lpass-tx-macro', 'qcom,sm8550-lpass-tx-macro'] is too long
   	'qcom,glymur-lpass-tx-macro' is not one of ['qcom,sc7280-lpass-tx-macro', 'qcom,sm6115-lpass-tx-macro', 'qcom,sm8250-lpass-tx-macro', 'qcom,sm8450-lpass-tx-macro', 'qcom,sm8550-lpass-tx-macro', 'qcom,sc8280xp-lpass-tx-macro']
   	'qcom,glymur-lpass-tx-macro' is not one of ['qcom,eliza-lpass-tx-macro', 'qcom,kaanapali-lpass-tx-macro', 'qcom,sm8650-lpass-tx-macro', 'qcom,sm8750-lpass-tx-macro', 'qcom,x1e80100-lpass-tx-macro']

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

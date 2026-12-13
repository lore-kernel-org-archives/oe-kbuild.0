Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797168086;
	b=LVsjbMoqIruCqEgnWjRQr+v46u4HUhkGUvO2sn6W+slMmjXpdH0OaPcObcKYjj/ZV4OQ
	 jMqj/DY5r6WJwOWcJRQIr7i1oXSRNX5eAfaSV4SAZ+fSyTUC6pXfoRExT/fMY0YLF5HSA
	 8NYmgRDMFzOEs+MHOI3cQvCjPHYU3DutN4faJvTAU7liKdg2/YjnMrWr9V54WQ5Tr5HNW
	 rgYCiy+J2HzdQJWFadHJm+Q5V0nPUeoNemIJ0wxWu0zFAIyGNvTNF+7VBkCmFD69HGXuL
	 KKrSUiTWrneyjU36gHBQW8mWNjJy3PgIqbsE6B1Muamlf5kSMQDVjLLm8dgjZ1dlRhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797168086;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=qXC2XT8+XB8TuDCs+n+p9O49Kw2AdpsTposB7D1c1+w=;
	b=OlQh89d42jqDAFyZ1RH9eyDSG3TW5eu9lUkEFkq7EtgetwnWJvUuUgwnh/wLns2T9tet
	 sPDusUS3iyv30SwR/8GJoM5dpn2eYOZmc0wgDIixaF4iCNDqfP4Pv1rpuMBi2BZGjjwW8
	 1qs7tZXssadUedXVGzLxPZosAGLAaVPzkm8eeiI1TSVCpdaAD8a6bUWnLxk8mru0AbQqB
	 JT5kOwV3ev7mtTSchrqqiAE3kmiwyvTSdx5NwF3GO/E/CrirpnYz2A9dsrMZymkln9NGz
	 dy4cvTDVrm57PUd0R6+RDINJ2jnCeK+o/lxjssbEaJZX0V1p6GI/TTyRz4t4uWNf7IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BPgorIvy;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E718606A31D
	for <oe-kbuild@lists.linux.dev>; Sun, 13 Dec 2026 13:21:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E718606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BPgorIvy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797168086; x=1828704086;
  h=date:from:to:cc:subject:message-id;
  bh=qXC2XT8+XB8TuDCs+n+p9O49Kw2AdpsTposB7D1c1+w=;
  b=BPgorIvynptwlhplP3YGXJrM2LsGw6hQIL39v0I3X/Vf4cZOuvyC++vr
   7stTQlH/AjOHoMOs7ulHjt9i/HmzAVntCmrcGGG7qvarVQDrbA2nkX07X
   rQMXZbQKulO7x3/+j4oQ5c+S9SWcxl0aQZRaGYd4OGpoQ+0rxTgCEqGO9
   htzFWnHjILcdK/4ZW4vIJyRN5Iu/GQT5B956RcueIiE+CD719/kh6LiqT
   K8NSLBTqufylDzSoiTcIfNC5QDO6p3XbH/Iu/lLkuOcifP12C8WfmgyaS
   Ccvh/BpjdB9zU4xd+B7rLy+0416iqyCf/xvu59oNoqDtXg17vuT2IBfGE
   Q==;
X-CSE-ConnectionGUID: 8ck7Bh2AQJ23ycX1Eo+ZkQ==
X-CSE-MsgGUID: G7szs9ouQIeZxJyqi9Kr7Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6098766"
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="6098766"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 05:21:26 -0800
X-CSE-ConnectionGUID: iGADKiiURIKGr83fje2Rsw==
X-CSE-MsgGUID: 9beAMW0UQoSTbThwVpXruA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="16562403"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa001.jf.intel.com with ESMTP; 13 Dec 2026 05:21:25 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcjVz-000000002YD-0AWR;
	Sun, 13 Dec 2026 13:21:23 +0000
Date: Sun, 13 Dec 2026 14:21:03 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [sj:damon/next 112/145] access_memory_even.c:25:13: error:
 implicit declaration of function 'prctl'
Message-ID: <20261213141955.IzuXY2n3-lkp@intel.com>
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
:::::: Manual check reason: "low confidence bisect report"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: SJ Park <sj@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/sj/linux.git damon/next
head:   2da1ab9003903f05a788c63cb2e81c47997a3728
commit: a775ccc830c609ec696c5a6926f81123c5b25c1a [112/145] selftests/damon/access_memory_even: disable THP
:::::: branch date: 16 hours ago
:::::: commit date: 18 hours ago
config: i386-allnoconfig-bpf (https://download.01.org/0day-ci/archive/20261213/20261213141955.IzuXY2n3-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261213/20261213141955.IzuXY2n3-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261213141955.IzuXY2n3-lkp@intel.com/

Note: the sj/damon/next HEAD 2da1ab9003903f05a788c63cb2e81c47997a3728 builds fine.
      It only hurts bisectability.

All errors (new ones prefixed by >>):

   access_memory_even.c: In function 'main':
>> access_memory_even.c:25:13: error: implicit declaration of function 'prctl' [-Wimplicit-function-declaration]
      25 |         if (prctl(PR_SET_THP_DISABLE, 1, 0, 0, 0)) {
         |             ^~~~~
>> access_memory_even.c:25:19: error: 'PR_SET_THP_DISABLE' undeclared (first use in this function)
      25 |         if (prctl(PR_SET_THP_DISABLE, 1, 0, 0, 0)) {
         |                   ^~~~~~~~~~~~~~~~~~
   access_memory_even.c:25:19: note: each undeclared identifier is reported only once for each function it appears in

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

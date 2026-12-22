Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797928965;
	b=cjRWPfnLsezuflJSeW1+8Fidi1QZDezOYaDaKB+NlFzbw9rjkgNIkQ5ckyFde9oRoZ4b
	 LUVIRU5oHJga35m6AkmhWMGsfIIpvOoLTvBXaRb71jZa10F1u1tUFM8F0mhu8DdwPoHLW
	 sseJD7ZRRncSNgY79MmO3JuflkVFd3KTQDvY+mNvTSujN9PGkbGhhkNvja1xXfdrSAK4S
	 Jkbx1BJRsjPqGtt4EBuBXxSXxmn5biT/0IOxaBDQqG8UI4+6Evai9LK/3v89r2ITJn+/S
	 xKw6MTcJwYzTmkn6MX2u+3DEWLN0B98+bMVlcSu5EyqT0xFmVWirx4lHL8BXW1Zgccw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797928965;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=X4wl0frVNx/Y19ab2mO2KbKgPcQBzXJq7AWWPLQTDek=;
	b=IhzsG1aeSJu9MzC+pbEjN+MmOZV5jIgRjOs3u+WNPQzOJ1tN00jf5mgeeuhT1pQ6pXpD
	 oTiNp6xtJelQC9yVBeZw2ZFRxJRoMF40aAa5xIEWTCDfURc7UFwzRpl2drJye5kVWD0AG
	 aJyojyHBjXnOBGrKRtUKZCJxvmJuIYv8Vcxr5trChIeWOHhMZxoXJl2flWLv4syRgMc3i
	 qoFojSLT6vRZz8h0G1o0W2DYPiHv15JaOK2fjeSmy6NH6l6FXAEKRimexxFVGWLyfIP0v
	 19h9zfkzKai/jnqYW5FvTIWjvkJ9qLwCRpRCfiQ0731gCpM/g0q9kwUZNeEg+4nKruw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lIYqIhGC;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C350606A333
	for <oe-kbuild@lists.linux.dev>; Tue, 22 Dec 2026 08:42:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C350606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lIYqIhGC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797928965; x=1829464965;
  h=date:from:to:cc:subject:message-id;
  bh=X4wl0frVNx/Y19ab2mO2KbKgPcQBzXJq7AWWPLQTDek=;
  b=lIYqIhGCTGKqRivLsHfT2XK75mt0BArM8Onp9wE5EjbT1mCDok29thLV
   koGGi+PhNYGtdH/nKlXtQSpzUvtXrp7rR4zUZqkT1nMNhxxTolhOsV2NV
   blx0y3WkrW5yyENQpcXAOl0nUJpKKCuft2+iHsWcAZZwhEeRjX7YovX3O
   3ry3NvL2dHR9/2PAIyGW2Vyad1WUezUhMKNKIaF70HShUpnX3e7nTMbXX
   sPguECDEBe4DiHuP4cBJq3pGY82+xCAeNjmF+WqrVIuaPcbYNnSKpxnzO
   uu6E4/ADyrBTlcq9YA+U86Is2cl2DHCLy5LbcEialX2cVlmS+CD0FEHZU
   Q==;
X-CSE-ConnectionGUID: eZ/gu2LYQR2T2ZmnAMzgzg==
X-CSE-MsgGUID: mrN5iBB8SHSReOphRB0y2w==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7046297"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7046297"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 00:42:45 -0800
X-CSE-ConnectionGUID: RxbiUTYcT8eFxjhJq0SZOw==
X-CSE-MsgGUID: nNZmhaG+RUyuasJYvequiA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="18874871"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa003.jf.intel.com with ESMTP; 22 Dec 2026 00:42:43 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfvSD-000000000jN-0pTX;
	Tue, 22 Dec 2026 08:42:41 +0000
Date: Tue, 22 Dec 2026 09:42:03 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: /usr/bin/ld: cannot find -lfuse3: No such file or directory
Message-ID: <20261222093813.VZHUxm2k-lkp@intel.com>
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
:::::: Manual check reason: "too many reports for this commit"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Luis Henriques <luis@igalia.com>
CC: Miklos Szeredi <mszeredi@redhat.com>
CC: Amir Goldstein <amir73il@gmail.com>

Hi Luis,

FYI, the error/warning still remains.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   c912c0c963de8cfd561de2f7711a06eb3a623f6c
commit: c7d054ac8ee905801db370b3fddbf2bd0775ca5d selftests/fuse: factor-out test fixture setup/teardown
date:   10 weeks ago
:::::: branch date: 7 hours ago
:::::: commit date: 10 weeks ago
config: i386-allnoconfig-bpf (https://download.01.org/0day-ci/archive/20261222/20261222093813.VZHUxm2k-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261222/20261222093813.VZHUxm2k-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: c7d054ac8ee9 ("selftests/fuse: factor-out test fixture setup/teardown")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261222093813.VZHUxm2k-lkp@intel.com/

All errors (new ones prefixed by >>):

>> /usr/bin/ld: cannot find -lfuse3: No such file or directory
   collect2: error: ld returned 1 exit status

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

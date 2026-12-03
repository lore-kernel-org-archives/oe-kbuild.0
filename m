Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796321116;
	b=o1lfRFrb3t4LkVcsxxg4lPlCs+CKDLJ20lEdvvMylIIZZHgvRffmWog6j++L69pq9lRz
	 NzWNB0QvnQV51Da+8jQHYp9IeaKYfQat0noE7OPYHKNIATT8oXKu8u0FbXd2L0DfnLecC
	 QUPU1TS/gSN1Jw83cOzOLOUw+4cohhtluqYXHv5vKn6qUwjP6ZVvoTNZQiYPgqfv614PL
	 vNOb55yHTlFpAlGh42J5ihkwpyYD+IQxpJsUZKvETtT5AVfNDaPinBnElmsztOnxJJ+xN
	 Sr0Lx2PZJhGXIhQuYGQzfT7ygcOU5uhcRSboyb7zLWov+4xT5L2bO+DzIRa+J2ktdHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796321116;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=2nYy2qx6WbgvlOIryv7c35IYmLPEcFYZjKuwpidWaoo=;
	b=ELwkaIjvC2GPHEjg3FbbtwrlkeqWqeAOrlxJcsSK3ZLKWDMYJECuNdsfvdANg2qSP4Kv
	 oNl6ZI13WkjzzjpLTwTUYkyEjnimbcYZjInofQwB0o51lpoCl0kCm7hBkxgD5eEIDMnMK
	 sHH+Kcjdv34ApndHcasbGPN3p8v/H7jjDLkSoJwuel2ylRjURQm2U7ZS6xUB+Smi9ppmJ
	 xUsoCPVDTpnJqKPVeoNH9lTEvMYaIoMskbVeWQVaRZHjPK76/dhESwjum/7NvO8Q9hrD/
	 ygBc13WmJ6zEE9F2G7RqFekReZtkghm8VgXxq9r5GKALLDtKyk2rfDSIWQbTytxlYvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SaNHSIDh;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22CDB606A32C
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 18:05:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22CDB606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SaNHSIDh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796321116; x=1827857116;
  h=date:from:to:cc:subject:message-id;
  bh=2nYy2qx6WbgvlOIryv7c35IYmLPEcFYZjKuwpidWaoo=;
  b=SaNHSIDhGQy5+AO7BBRC51J+eHatW1oitDgL6XOpV4KYIGGLdiEnnZB9
   DwFUJv70+JrzZhFvCqcKbZQj4EcYtD+LtNeznLMuatwhcL/D8QYyDnpvc
   8bwRFsQ87XpB8drmB3JdY9z3Kh1eFaMFddrJBnJkrcs2ED2LqZ8j1WjGy
   wzmUl6gKwnSNaqaRsuXwNkLiA/o/SDJXxMjcaFixYk3JGDT16iypelXYk
   jnohWaSQJVIxxjqs88LKG7vPldW00gTml547G9NV3olqBd98y9OQD1drv
   jaCeB+/oZDuSpJnec6w2215lpIwl2+91dEa/YRrzL6DD7TJjMtRx8OQ+i
   w==;
X-CSE-ConnectionGUID: TETt00enRvaNiEq90u16yg==
X-CSE-MsgGUID: CAqwYTrVRmG8nukjmpuFlA==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5191049"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5191049"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 10:05:15 -0800
X-CSE-ConnectionGUID: E+92cCwyRnK/0DdrQDKpqw==
X-CSE-MsgGUID: zKhFABxaT9mrhK8qItRSDw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14043760"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa009.fm.intel.com with ESMTP; 03 Dec 2026 10:05:15 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZBBA-000000003re-2lxY;
	Thu, 03 Dec 2026 18:05:12 +0000
Date: Thu, 03 Dec 2026 19:04:59 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: clang: error: linker command failed with exit code 1 (use -v
 to see invocation)
Message-ID: <20261203185458.eLHiuUrZ-lkp@intel.com>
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
:::::: Manual check reason: "too many reports for this commit"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Rong Xu <xur@google.com>
CC: Nathan Chancellor <nathan@kernel.org>
CC: Masahiro Yamada <masahiroy@kernel.org>

Hi Rong,

FYI, the error/warning still remains.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
commit: 9f2aee8f7d1842be08da860e45265d30dba0d1f7 kbuild: distributed build support for Clang ThinLTO
date:   6 months ago
:::::: branch date: 17 hours ago
:::::: commit date: 6 months ago
config: um-randconfig-r2305-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203185458.eLHiuUrZ-lkp@intel.com/config)
compiler: clang version 20.1.8 (https://github.com/llvm/llvm-project 87f0227cb60147a26a1eeb4fb06e3b505e9c7261)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203185458.eLHiuUrZ-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 9f2aee8f7d18 ("kbuild: distributed build support for Clang ThinLTO")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203185458.eLHiuUrZ-lkp@intel.com/

All errors (new ones prefixed by >>):

   clang: warning: argument unused during compilation: '-mno-3dnow' [-Wunused-command-line-argument]
   /usr/lib/gcc/i686-linux-gnu/14/../../../../i686-linux-gnu/bin/ld: ../lib/LLVMgold.so: cannot open shared object file: No such file or directory
>> clang: error: linker command failed with exit code 1 (use -v to see invocation)

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

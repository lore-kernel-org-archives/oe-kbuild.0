Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305267;
	b=tOfBY/aBDbr9qsrbskYk0fuIEghpGf/dK+/4b7wvuWAtDN4iZi6jkmWkLDHh+l1dC9VW
	 iEmsxqa1DUKiUlOJ32NGDw6qsbctXeGFhIRulbycdIwX8HTYLvtiKygpU/A9Xe4VmCd3x
	 2QU4I+/nCIMHGwJ3Xz/OO+hue4HMEoxIXXaZRZ5MAuawDh7X6LAO64ULnB6KlGtCxHj4R
	 9P1OYEMd2+Cv+fxtyfmNzMAcKsrWiborM6n3/zFsHSOi9MKxUrVTNJp5l8WBYnhX3t19P
	 +B+cIRKdtDjw3G1hojXc3KMlqwzIiVFkqdm6AAqKtJyhKjY8rXNG1X1rcCvG7LssQew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305267;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=sWacCi0R2SDw7RbCcpQjMVDhgqfl1Dp4OvlRmaBb1f0=;
	b=YMy14hO01dKzltqgTZp+J4sDxyzeG48BRROHh70tbHbFgKFT2S1xH0kykG3GyNjxmPRl
	 vlx3oNOXS7oHmj9rA4/b32U4VLIB3YYoQBgnEr5qeM82O2awe7wMyZMcDhIceimtwJ/a2
	 cPsh157q2bk5zhwBF9HwLDGRbQLtqFwZcw2VdA528Xip8qwlFqpVDasQCWvVLQCzg7gtX
	 uxmE2E9yIQbXP/T4HqGKMKL9/NhHul/JWBJvWkcZ4/H7jGc5EeRx1Z3XscFl6lWfGTdZh
	 oCr06AVoLpxVZa7WPG1cJ9boGKwvjlS2rvBXmY6yPMEVIxPbjl2ZZCHN9Jr+uW4L8XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jQPp1pSQ;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C05F3606A322
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 13:41:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C05F3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jQPp1pSQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796305267; x=1827841267;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=sWacCi0R2SDw7RbCcpQjMVDhgqfl1Dp4OvlRmaBb1f0=;
  b=jQPp1pSQpM+ituIJ2rkOqmNMsPeBxb/1LQByJAmHkMQsup1ohGsmNcf9
   RyKSXj+4LQB4avFl3PVovW1We/ehMG0c7TwZdR/xGz0MzazWalHPL2GkN
   LrjOi0ufJrD24q4P2HARq45hpyDxYNKJSWi9peHFkv6TUsukbCzxKTs5a
   e79y4xNVW43hdOKEXm7RxSxA8P1Jn52KbznnW8azOWb9X+WNS6/ZJSuLj
   d8hpokda+kQOoMiTqfEMyWmy0o3FVx/rd8w7OiUE1jvs2mdlpMsP0SXSx
   5GVUXSrST6fpKfcFC+k6sH7lH842CS3+g7k1veirMFZ4FtwoNrtL/oAlB
   A==;
X-CSE-ConnectionGUID: iKIaXDrOSU2S+Y+WZ3LVcg==
X-CSE-MsgGUID: mF1HNvqNTbC7sTR5ubiIOQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5281840"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5281840"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 05:41:05 -0800
X-CSE-ConnectionGUID: hK1/+3JlTPuPN2CzYZRswg==
X-CSE-MsgGUID: YO/GQZpKSVSKci9BVjZHhw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="13849024"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 03 Dec 2026 05:41:04 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ73V-000000003lj-48T1;
	Thu, 03 Dec 2026 13:41:01 +0000
Date: Thu, 03 Dec 2026 14:40:56 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/s390/char/tape_3490.c:143:18: sparse: sparse:
 Initializer entry defined twice
Message-ID: <20261203143053.dbGxKIAk-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

::::::=20
:::::: Manual check reason: "sparse: Initializer entry defined twice"
::::::=20

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: "Jan H=C3=B6ppner" <hoeppner@linux.ibm.com>
CC: Heiko Carstens <hca@linux.ibm.com>
CC: Jens Remus <jremus@linux.ibm.com>

Hi Jan,

First bad commit (maybe !=3D root cause):

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git =
master
head:   d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
commit: 9872dae6102eb4d8c3cde83ded9df0d60f4e67d0 s390/tape: Rename tape_34x=
x.c to tape_3490.c
date:   10 months ago
:::::: branch date: 12 hours ago
:::::: commit date: 10 months ago
config: s390-randconfig-r2304-20261203 (https://download.01.org/0day-ci/arc=
hive/20261203/20261203143053.dbGxKIAk-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project c81=
a35549c5c976f799dc394e6eaf41da1ff2f64)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=3D1 build): (https://download.01.org/0day-ci/archive=
/20261203/20261203143053.dbGxKIAk-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Fixes: 9872dae6102e ("s390/tape: Rename tape_34xx.c to tape_3490.c")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203143053.dbGxKIAk-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/s390/char/tape_3490.c:143:18: sparse: sparse: Initializer entry =
defined twice
   drivers/s390/char/tape_3490.c:143:18: sparse:   also defined here
   drivers/s390/char/tape_3490.c:772:9: sparse: sparse: Initializer entry d=
efined twice
   drivers/s390/char/tape_3490.c:773:9: sparse:   also defined here

vim +143 drivers/s390/char/tape_3490.c

^1da177e4c3f415 drivers/s390/char/tape_34xx.c Linus Torvalds     2005-04-16=
  137 =20
^1da177e4c3f415 drivers/s390/char/tape_34xx.c Linus Torvalds     2005-04-16=
  138  static int
9872dae6102eb4d drivers/s390/char/tape_3490.c Jan H=C3=B6ppner        2026-=
02-02  139  tape_3490_schedule_work(struct tape_device *device, enum tape_o=
p op)
^1da177e4c3f415 drivers/s390/char/tape_34xx.c Linus Torvalds     2005-04-16=
  140  {
9872dae6102eb4d drivers/s390/char/tape_3490.c Jan H=C3=B6ppner        2026-=
02-02  141  	struct tape_3490_work *p;
^1da177e4c3f415 drivers/s390/char/tape_34xx.c Linus Torvalds     2005-04-16=
  142 =20
dd00cc486ab1c17 drivers/s390/char/tape_34xx.c Yoann Padioleau    2007-07-19=
 @143  	if ((p =3D kzalloc(sizeof(*p), GFP_ATOMIC)) =3D=3D NULL)
^1da177e4c3f415 drivers/s390/char/tape_34xx.c Linus Torvalds     2005-04-16=
  144  		return -ENOMEM;
^1da177e4c3f415 drivers/s390/char/tape_34xx.c Linus Torvalds     2005-04-16=
  145 =20
9872dae6102eb4d drivers/s390/char/tape_3490.c Jan H=C3=B6ppner        2026-=
02-02  146  	INIT_WORK(&p->work, tape_3490_work_handler);
^1da177e4c3f415 drivers/s390/char/tape_34xx.c Linus Torvalds     2005-04-16=
  147 =20
8fd138c366a8a30 drivers/s390/char/tape_34xx.c Martin Schwidefsky 2009-12-07=
  148  	p->device =3D tape_get_device(device);
^1da177e4c3f415 drivers/s390/char/tape_34xx.c Linus Torvalds     2005-04-16=
  149  	p->op     =3D op;
^1da177e4c3f415 drivers/s390/char/tape_34xx.c Linus Torvalds     2005-04-16=
  150 =20
^1da177e4c3f415 drivers/s390/char/tape_34xx.c Linus Torvalds     2005-04-16=
  151  	schedule_work(&p->work);
^1da177e4c3f415 drivers/s390/char/tape_34xx.c Linus Torvalds     2005-04-16=
  152  	return 0;
^1da177e4c3f415 drivers/s390/char/tape_34xx.c Linus Torvalds     2005-04-16=
  153  }
^1da177e4c3f415 drivers/s390/char/tape_34xx.c Linus Torvalds     2005-04-16=
  154 =20

:::::: The code at line 143 was first introduced by commit
:::::: dd00cc486ab1c17049a535413d1751ef3482141c some kmalloc/memset ->kzall=
oc (tree wide)

:::::: TO: Yoann Padioleau <padator@wanadoo.fr>
:::::: CC: Linus Torvalds <torvalds@woody.linux-foundation.org>

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

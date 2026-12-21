Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797836765;
	b=2gEaPsISR6dz08D039lGO/pfGxkmhHv2c+/fY7znGaBRPhi+8NO74IlcMXkF3TPuBU6q
	 FNdnkcUNiCQ/Cy+vN0aEOzrc5ElEMhheT7psjPkHlIiUoSxE9NLIi6sAh/eBrt8J6qXbn
	 QddzDTguXllB/3NFDvOaW0DAb51xzKk0CDLh1dPkYrYKKzs6RBEtimcQb/p9DKdQ5CKzg
	 3G2CrbcFwxMDaSJyNMC7/NhqG7K9RB1zcbe7zGxUliEUKQUCmqAbuoIb+Eom49J4TFNtq
	 cWzpqB16cUa31Cmtj1IuwV5y+oABvV3tcyqJuEkWLVc7cunAOikdV/Kz7+KV7rvaaHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797836765;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=dKa6eHifWuCKbSGfkLOW/8hgcxKRjZ7AWw7Um4oE8PQ=;
	b=HqyFg9dtBHoUJaOF4EkCNF91kqoeowYqqmiDrm/vWD0FhEx43fsar2gcSvYmWzo5KdW0
	 ZYLrBmGBcQ/NBydaXWL+QyyHM1kYt5CUMI/zQVIhov9AwMQDOKkVlhgs5lxB02j5yL+IQ
	 r3zOm2yOL/M+l19Vu4T8fEeJdzIH16QG5U90wpIie5N512GB9dC6ZbHCXln2E6YUMrrJt
	 7Jhfm7/Zp28hXX4Fx8lb69Vv/3lZ2+opYZx6fkrVUk+t5UqBplC21r5iDrr7P7m1KvofH
	 ISCT3RO05gawLINlPMxumcI0CZ7E8mqMP/kmbe6SI8MUW/cWPROEGTggI8+pBFAeqUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZDkca5SH;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4D3D606A33F
	for <oe-kbuild@lists.linux.dev>; Mon, 21 Dec 2026 07:06:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4D3D606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZDkca5SH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797836764; x=1829372764;
  h=date:from:to:cc:subject:message-id;
  bh=VFOIPXkdYd9S5h7MiZ2UIYQQqC2pTcoNxz7Y4hCLawE=;
  b=ZDkca5SHrdkR0Bd2M8HxPFf+5FalnflV00oGeBuN5MA+Ru09T+pS+lHL
   im/edLW3UUwN0AAPMG2POAxnD5rl4x9DAK2Cq3raWV3jG+SSkCF8B1Un7
   knnLmdWEZFarFeYQ5XarDC2AXbBS38+jEw/17s7EiEVQvChK8V1lsEUV7
   hCfOe4EXWTZjy1XUUG1XlzFdenZECB31/+0k1DMxV0uMZ4kpse/NdirrV
   dU0SQSrI6WNYd9NGrBd/ZThB3A47JjDbcH8xuu0IkMhk3LQiAU2vGoawP
   JfzFecBWm6kwxoLTXf6PTGiDTXKobIgFFIw8vfryfkFuIVqoYDC5V4eAq
   Q==;
X-CSE-ConnectionGUID: EMDUlLhpRHaRITmSlMuXxg==
X-CSE-MsgGUID: LU+7EHSFSbG2ZQX1FHvelw==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="1672436"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="1672436"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 23:06:04 -0800
X-CSE-ConnectionGUID: PpD3DBFgRqyrfEUnAg6f5A==
X-CSE-MsgGUID: wJMwC0DnTPOHTqpyw7F+Mg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="20605188"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa013.fm.intel.com with ESMTP; 20 Dec 2026 23:06:03 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfXT7-000000000LH-0pYr;
	Mon, 21 Dec 2026 07:06:01 +0000
Date: Mon, 21 Dec 2026 08:05:55 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: ../../../lib/interval_tree_test.c:7:10: fatal error:
 linux/printk.h: No such file or directory
Message-ID: <20261221080506.xwArrpIK-lkp@intel.com>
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
TO: Samuel Moelius <sam.moelius@trailofbits.com>
CC: Andrew Morton <akpm@linux-foundation.org>
CC: Linux Memory Management List <linux-mm@kvack.org>

Hi Samuel,

FYI, the error/warning still remains.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   1e61db4fe7c354e8414e0ea90424301678ab0d41
commit: c1fff9794a165b6b64ae4ad9b54c00bc94e7daed lib: interval_tree_test: validate benchmark parameters
date:   6 months ago
:::::: branch date: 29 hours ago
:::::: commit date: 6 months ago
config: x86_64-allnoconfig-bpf (https://download.01.org/0day-ci/archive/20261221/20261221080506.xwArrpIK-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261221/20261221080506.xwArrpIK-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: c1fff9794a16 ("lib: interval_tree_test: validate benchmark parameters")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261221080506.xwArrpIK-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from interval_tree_test.c:11:
>> ../../../lib/interval_tree_test.c:7:10: fatal error: linux/printk.h: No such file or directory
       7 | #include <linux/printk.h>
         |          ^~~~~~~~~~~~~~~~
   compilation terminated.

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

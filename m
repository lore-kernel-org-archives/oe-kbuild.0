Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797661942;
	b=SFPDPQEFpnsHn0pEXrwk0aq1m8NufQePhqhiefu7ha+PDMclS5MNkCNEuszsQiVBMUPW
	 OMpZ3jejPTVttkI7wmOcN4aRcMdfkc5qcO7vzXXjjEbfog4+MRsy+9Lki2QV+7s/s7ucJ
	 K9mAFtqdkIyhOPmcaYIWOHTvnBnmR+4NG6L6zRks4YvoCwU/9yfcK1n1o6gP1IaFRHuX2
	 WJeV66lWX7gV0mXzwcOWOTUROuztZEZYu0ZIRVZljCuE3kkKFDKcThGfbtsKMXwY7gImq
	 tBAFdXXYJP9SpRk5GDSbddOPtuuhbqYNPLcHtouc9cLQb0giZORPjXAvP7ooBc3+eqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797661942;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=VgiWXh9W8Dv5DNi/VitE/J8OCwOuqsCRI8pVWYaFSBY=;
	b=PureDbgbrgqDxYukua9g/NSmEulEtWvkyHlzPiATvc3Q0JNkz33R/pJSok2ziyMeoSPJ
	 UpkGnBQmjSAsDrctOXlqvoUZrC+/CqDayBCjD9ifywzTD5gtpDBNMOUMYZguR1ZkL5GSF
	 fZPSpmzf6Esu0PreeGCFIdEi++Qbp8VMNMcXKCAjp1VovyaPwufWDShnmnAQM4GfijkSH
	 03YMw8S6WaTkucwNxg+Pxa4vg8mCBJTpe7s0r73p0SRkyhcjV4tYrlZhYORz2yqrahkLV
	 /B+/TIJlcA8sxgnUvgey8umKfLCxM9eSOGXlAqMA0RvlZuHFobBHuV42kJ969jVVL2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fmvyMzlG;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24DDA606A32D
	for <oe-kbuild@lists.linux.dev>; Sat, 19 Dec 2026 06:32:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24DDA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fmvyMzlG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797661940; x=1829197940;
  h=date:from:to:cc:subject:message-id;
  bh=VgiWXh9W8Dv5DNi/VitE/J8OCwOuqsCRI8pVWYaFSBY=;
  b=fmvyMzlGTI5zJN5BRoQL9c461r/+KR9XzL56MYAidKp/JzLjv+X7f9ZC
   0aclOY1DBnaNM4gk5W5vwI3bdXSsCkiiRLrzCLCfyhjkrHITlZOOYqvnI
   ohFcVRVZLFmXzQQJi+XRLj1GzHu6eitJDpJyx+9hNq0Opk+a69tnFVgX0
   +A+6LV1YHg6JHX3m5rOJd7dzdq0MsedeYiA4gT6PWbS5RjuP0+DN3Rd4N
   EbwPqeMuazE+TZ9Rvpi5/1WnYlTY9XR9p/whHuZVPq4qCJDcy94DqHrEV
   852YbdVfpD8RnLHx52/PVKgNDrKGo2zr0HAncXdpED8G33UzayA0XsDP+
   Q==;
X-CSE-ConnectionGUID: N36NVXVpTZSGSTgH1wbeHw==
X-CSE-MsgGUID: A2iTG+aoSYOQmqpLz1NnjA==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6830467"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6830467"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 22:32:20 -0800
X-CSE-ConnectionGUID: Q6a3H7WkSS+6OL9Dcvelgw==
X-CSE-MsgGUID: 5cznHaElTQ+AU3MsWdPb6w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="18724275"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 18 Dec 2026 22:32:19 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xenzM-000000004sH-2qcs;
	Sat, 19 Dec 2026 06:32:16 +0000
Date: Sat, 19 Dec 2026 07:32:08 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: [brauner-github:vfs.all 2547/2577]
 fs/iomap/buffered-io.c:561 iomap_read_submit() warn: bitwise AND condition is
 false here
Message-ID: <20261219072507.CGFyc0rh-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list

Unfiltered warning: this smatch report is sent as-is and has not been
reviewed for false positives, so please treat it with due skepticism.

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: Christian Brauner <christianvanbrauner@gmail.com>
TO: Christoph Hellwig <hch@lst.de>
CC: Christian Brauner <brauner@kernel.org>
CC: Brian Foster <bfoster@redhat.com>

tree:   https://github.com/brauner/linux.git vfs.all
head:   66b5b31c09ea1810da2b587e542bbc679879d03b
commit: 726cf0ed8574b9953832301f863ceef18c03d93a [2547/2577] iomap: move optional ioend initialization to the core
:::::: branch date: 15 hours ago
:::::: commit date: 16 hours ago
config: parisc-randconfig-2200-20261219 (https://download.01.org/0day-ci/archive/20261219/20261219072507.CGFyc0rh-lkp@intel.com/config)
compiler: hppa-linux-gcc (GCC) 15.3.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261219072507.CGFyc0rh-lkp@intel.com/

New smatch warnings:
fs/iomap/buffered-io.c:561 iomap_read_submit() warn: bitwise AND condition is false here

Old smatch warnings:
include/linux/iomap.h:525 iomap_ioend_flags() warn: bitwise AND condition is false here

vim +561 fs/iomap/buffered-io.c

d43558ae672992 Joanne Koong      2025-09-25  556  
5e1aea63edd02f Christoph Hellwig 2026-12-16  557  void iomap_read_submit(const struct iomap_iter *iter,
5e1aea63edd02f Christoph Hellwig 2026-12-16  558  		struct iomap_read_folio_ctx *ctx)
5e1aea63edd02f Christoph Hellwig 2026-12-16  559  {
726cf0ed8574b9 Christoph Hellwig 2026-12-16  560  	if (ctx->read_ctx && ctx->ops->submit_read) {
726cf0ed8574b9 Christoph Hellwig 2026-12-16 @561  		if (ctx->ops->submit_flags & IOMAP_SUBMIT_F_IOEND) {
726cf0ed8574b9 Christoph Hellwig 2026-12-16  562  			iomap_init_ioend(iter->inode, ctx->read_ctx,
726cf0ed8574b9 Christoph Hellwig 2026-12-16  563  					ctx->read_ctx_file_offset,
726cf0ed8574b9 Christoph Hellwig 2026-12-16  564  					iomap_ioend_flags(&iter->iomap));
726cf0ed8574b9 Christoph Hellwig 2026-12-16  565  		}
5e1aea63edd02f Christoph Hellwig 2026-12-16  566  		ctx->ops->submit_read(iter, ctx);
5e1aea63edd02f Christoph Hellwig 2026-12-16  567  	}
726cf0ed8574b9 Christoph Hellwig 2026-12-16  568  }
5e1aea63edd02f Christoph Hellwig 2026-12-16  569  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

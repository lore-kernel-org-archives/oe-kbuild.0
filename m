Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796337035;
	b=PMAVt3HiVTc8GUZwHRuwPrIv44/g6pOULz5PrfjdBjUCHDQ+OhrvW91xnHsgo6R+laYc
	 Yms6m4KurcNSCEZjvVuBptqRaWA5C4OhWvaMYGk3CWoJbBAYl2vtaErCUuqZPH15Vp8UH
	 i16lbqM5RYaPzfSMp3SzaL9gQezdSck/ClAlECfRKm0c9X+tJzIXehtPRnNCfg1HtcSoy
	 WMu/JcrYPSu1MDZ1nDok9/CsjW+VKcLhZ2JLnitAGJaPv7qAPN5Gx72veGKyDu1H/D4ng
	 wIH7zyC76slOxBuAZXQQsxLV1nJWhSxW3fxUEzo9fyBIyxoOlS64W4s/G4kLeIcEgyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796337035;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=u41natpIhjm/+aEcqiTcrXe0/SmRvVzQSuqQSBlpyoQ=;
	b=vhpMKPCwPEduMCow2/tM8XyOI3nV//RVOv7it+yId95v7mnHT0JXUnQvSNZwFnM7fJqD
	 3jVNxQdXGC+EiZJEz35FufL2j3O/DZTj51f1ERfQqwdGwIVmReqkm+0sbWRRCQ7x40NRd
	 XbDGwH4hC1EeJIo57j1Oe77xt+PLXOeco0tnbrQrddWWfHlOXu6KKCA7rekTMHsjUzXBC
	 EKmwhccjCAfU+3PJrGiIbdzrMWcvBfVSTcjY+3l1YaNjQlL/ibSG6Slshejp8Z/XOA8eg
	 nGqpoFIin4yVCNd2Q1ejxMTPcnD//Kpd3Hw1QTAsESMlQaR5twDwqgCe/RHY/0XKYWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=i0+2U6bk;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E42B606A32D
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 22:30:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E42B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=i0+2U6bk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796337035; x=1827873035;
  h=date:from:to:cc:subject:message-id;
  bh=u41natpIhjm/+aEcqiTcrXe0/SmRvVzQSuqQSBlpyoQ=;
  b=i0+2U6bkmy0rIxoVQDUJmceYVP39HOmDTe9H3FFojaSNMOvv+B6vyZIk
   XarIjBu4RtSXk379KPMiy/OoS2gD/ncZrZ/uiwS1pWDwN2GlV0iRyL6vq
   PrGUP3uh7em847xXB4zAtBx7l7CxeZrX3YDn8ZpEg0qAMzxRt1eHmajIZ
   2/zv6JED+AxdqEw/E5G8VSKdMVLLk3LFhkPJTEKKMGNqCcTLWyA9Z+XYq
   n9gkH1W3pc+8VEO8Fyfr79rSNREaQanmZ+LqUuOqj3KCfQ72fvE2xTJva
   d5pQ2eAgJCwULo2SG2EP0TD8BcE0VnAcoh0EoAxBtvce+p4kCYgA0LSBR
   w==;
X-CSE-ConnectionGUID: ZkGw7XjbSYKADkf9kkJtSw==
X-CSE-MsgGUID: ujUhpk81T+OTa3i8f3aozQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5329797"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5329797"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 14:30:27 -0800
X-CSE-ConnectionGUID: HEWZlwhoSPmVkjvRAW/csw==
X-CSE-MsgGUID: 92KcoVLjSridV9hZYMdbiQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14208819"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 03 Dec 2026 14:30:28 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZFJp-000000003ze-0iXW;
	Thu, 03 Dec 2026 22:30:25 +0000
Date: Thu, 03 Dec 2026 23:29:51 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: fs/isofs/namei.c:19:41: sparse: sparse: Initializer entry
 defined twice
Message-ID: <20261203231956.qnJ7WJQO-lkp@intel.com>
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
:::::: Manual check reason: "sparse: Initializer entry defined twice"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Thorsten Blum <thorsten.blum@linux.dev>
CC: Jan Kara <jack@suse.cz>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   007722b8211f7b34fdf21b1e6a9c32497633ea29
commit: cc85e337278001c325afecfbc9a739a3b1b205f2 isofs: use QSTR_LEN() in isofs_cmp
date:   8 months ago
:::::: branch date: 5 hours ago
:::::: commit date: 8 months ago
config: i386-randconfig-2301-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203231956.qnJ7WJQO-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203231956.qnJ7WJQO-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: cc85e3372780 ("isofs: use QSTR_LEN() in isofs_cmp")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203231956.qnJ7WJQO-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> fs/isofs/namei.c:19:41: sparse: sparse: Initializer entry defined twice
   fs/isofs/namei.c:19:41: sparse:   also defined here

vim +19 fs/isofs/namei.c

^1da177e4c3f41 Linus Torvalds 2005-04-16  12  
^1da177e4c3f41 Linus Torvalds 2005-04-16  13  static int
^1da177e4c3f41 Linus Torvalds 2005-04-16  14  isofs_cmp(struct dentry *dentry, const char *compare, int dlen)
^1da177e4c3f41 Linus Torvalds 2005-04-16  15  {
b0afd8e5db7b11 Al Viro        2014-10-28  16  	if (likely(!dentry->d_op))
b0afd8e5db7b11 Al Viro        2014-10-28  17  		return dentry->d_name.len != dlen || memcmp(dentry->d_name.name, compare, dlen);
cc85e337278001 Thorsten Blum  2026-04-20  18  	return dentry->d_op->d_compare(NULL, dentry->d_name.len, dentry->d_name.name,
cc85e337278001 Thorsten Blum  2026-04-20 @19  				       &QSTR_LEN(compare, dlen));
^1da177e4c3f41 Linus Torvalds 2005-04-16  20  }
^1da177e4c3f41 Linus Torvalds 2005-04-16  21  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

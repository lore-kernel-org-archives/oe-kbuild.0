Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556475;
	b=I72+JgdzaHtl3KpcQks9W0JqWI3JLmsNaWEI4uYrt8miP7yhZ9ThUlIQgu+v8S3h3zYU
	 HJVwkQGAd4ik923S0BhvHERCDeCNq4FLGYoPlOb372rznA4m+qcWJ94hjxP3GqFE+3dBc
	 VaiUq3UkZ/16QujYRk4W3XoElIRkjb/zB8jgtG83rz2qxRne3k+9f+KggD/OjwBtWWu9l
	 f5bp5qg10/xjOVcOfhWKrmfmmP+lP4hmmgGbqgq3iktRwhCGZ1cVTl62glhBdJzJEPuhr
	 Y9VuwzISYsuS+XVvpH9GmBEVqoK8u0eJTvp9/iG+6qFFnlDMZl/Ctdkrw4vnZrn2f2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556475;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=bHlXU4SqDwaxTNQyF0/BHt0eyn7OBJF79TGcSu9m1FA=;
	b=ZIncONFHX5kUmqB98q0fTGKr8yC2kBPQZKNEykeQeHkEoIADITs+oUV4MJW5F5LX0WL4
	 P4rWUkXNsSmJKPIexU1gQK8aiksVR2ODz79YQOz7kl/f/If4JDLy70fsBRDqLP6oPVOgz
	 B10aYgZOGKDCLCWd3zsAO0RHHbhrhFBpQrmhrqoezw8KAm34B2jK7J35FFFpL7hhhV96u
	 wMiuFefHXkPvz73NGrqqKbpWDwxHAq1I7JUAQ4azm1P4wQckc5eJL9M3lIM1KAlb3unLZ
	 wQAGF+Twof1VKRB8NN2NiMGEt26EBEuzl2aeCM2oOqVFneqNdm4Zz/lvnkiPGjxDjYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AE6g08Eu;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7677606A322
	for <oe-kbuild@lists.linux.dev>; Sun,  6 Dec 2026 11:27:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7677606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AE6g08Eu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556474; x=1828092474;
  h=date:from:to:cc:subject:message-id;
  bh=bHlXU4SqDwaxTNQyF0/BHt0eyn7OBJF79TGcSu9m1FA=;
  b=AE6g08EuzEl2Y6Mg/EeocM1K3VtpHoNwRfT5pmZ5FyY23Gv65GQn9zCE
   iiKLgANJbNELClPRGsOQVthDdAwqWoNOcH+YO2KUx79TDynUHstj/8dGc
   G0cvYviJRxL1XRxRhrc4BWNMRPcoHDd8fG1sC4pMXV/Ro8HNA0j4cc/bL
   sim8Ekaqo0NjeupNvKURlNqU7/guBM7xX0Ji8v3mAUgR1SpsOqsusMftS
   aXUUjVipkAFY1weDgsIyBy5h8POEg48t3jT97suOR1v7k0ev3gUrh5AoM
   k8ujs2tWUR8pLy/QdMxk+9a+L8WbNIYffVKtbkttGJjEeDceERYzL0iQf
   A==;
X-CSE-ConnectionGUID: tsWKkBWhR4ynALND/sgofA==
X-CSE-MsgGUID: 9xBnatzhS4aE+9DcNjfAdA==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5498623"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5498623"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:27:53 -0800
X-CSE-ConnectionGUID: 7WB04MFNQXCVkY9CZ1sMqQ==
X-CSE-MsgGUID: 2+9a1agcTXO+J6miy//NIg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14803981"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 06 Dec 2026 03:27:52 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaAPG-000000004sv-1Zd6;
	Sun, 06 Dec 2026 11:27:50 +0000
Date: Sun, 06 Dec 2026 12:27:27 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: [android-common:android18-7.3 10/10] fs/fuse/file.c:1104
 fuse_readpages_end() warn: variable dereferenced before check 'mapping' (see
 line 1088)
Message-ID: <20261204105804.IlagTkbS-lkp@intel.com>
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
TO: cros-kernel-buildreports@googlegroups.com

tree:   https://android.googlesource.com/kernel/common android18-7.3
head:   61d02782b82c7c4c976ef9ee933389832feadcd7
commit: 9dfbf6c7bc425b019ef9b2fba2e47c8f20d9a2cc [10/10] ANDROID: fuse-bpf: Add open, release, flush and fsync
:::::: branch date: 11 hours ago
:::::: commit date: 3 weeks ago
config: x86_64-randconfig-2200-20261203 (https://download.01.org/0day-ci/archive/20261204/20261204105804.IlagTkbS-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261204105804.IlagTkbS-lkp@intel.com/

smatch warnings:
fs/fuse/file.c:1104 fuse_readpages_end() warn: variable dereferenced before check 'mapping' (see line 1088)

vim +/mapping +1104 fs/fuse/file.c

a4c9ab1d4975746 Joanne Koong     2025-07-15  1075  
a697d95fcdbb3bb Miklos Szeredi   2026-03-26  1076  static void fuse_readpages_end(struct fuse_args *args, int err)
db50b96c0f28a21 Miklos Szeredi   2005-09-09  1077  {
c1aa96a52e9594f Miklos Szeredi   2006-01-16  1078  	int i;
134831e36bbdd6c Miklos Szeredi   2019-09-10  1079  	struct fuse_io_args *ia = container_of(args, typeof(*ia), ap.args);
134831e36bbdd6c Miklos Szeredi   2019-09-10  1080  	struct fuse_args_pages *ap = &ia->ap;
134831e36bbdd6c Miklos Szeredi   2019-09-10  1081  	size_t count = ia->read.in.size;
134831e36bbdd6c Miklos Szeredi   2019-09-10  1082  	size_t num_read = args->out_args[0].size;
02d47e213dce6e2 Joanne Koong     2025-08-29  1083  	struct address_space *mapping;
02d47e213dce6e2 Joanne Koong     2025-08-29  1084  	struct inode *inode;
ce534fb052928ce Miklos Szeredi   2010-05-25  1085  
02d47e213dce6e2 Joanne Koong     2025-08-29  1086  	WARN_ON_ONCE(!ap->num_folios);
02d47e213dce6e2 Joanne Koong     2025-08-29  1087  	mapping = ap->folios[0]->mapping;
02d47e213dce6e2 Joanne Koong     2025-08-29 @1088  	inode = mapping->host;
c1aa96a52e9594f Miklos Szeredi   2006-01-16  1089  
5c5c5e51b26413d Miklos Szeredi   2008-04-30  1090  	/*
5c5c5e51b26413d Miklos Szeredi   2008-04-30  1091  	 * Short read means EOF. If file size is larger, truncate it
5c5c5e51b26413d Miklos Szeredi   2008-04-30  1092  	 */
134831e36bbdd6c Miklos Szeredi   2019-09-10  1093  	if (!err && num_read < count)
134831e36bbdd6c Miklos Szeredi   2019-09-10  1094  		fuse_short_read(inode, ia->read.attr_ver, num_read, ap);
5c5c5e51b26413d Miklos Szeredi   2008-04-30  1095  
451418fc928b5ec Andrew Gallagher 2013-11-05  1096  	fuse_invalidate_atime(inode);
c1aa96a52e9594f Miklos Szeredi   2006-01-16  1097  
0c67c37e1710b2a Joanne Koong     2025-02-11  1098  	for (i = 0; i < ap->num_folios; i++) {
4ea907108a5ca80 Joanne Koong     2025-09-25  1099  		iomap_finish_folio_read(ap->folios[i], ap->descs[i].offset,
4ea907108a5ca80 Joanne Koong     2025-09-25  1100  					ap->descs[i].length, err);
0c67c37e1710b2a Joanne Koong     2025-02-11  1101  		folio_put(ap->folios[i]);
0c67c37e1710b2a Joanne Koong     2025-02-11  1102  	}
134831e36bbdd6c Miklos Szeredi   2019-09-10  1103  	if (ia->ff)
9dfbf6c7bc425b0 Paul Lawrence    2021-12-02 @1104  		fuse_file_put(mapping ? mapping->host : NULL, ia->ff, false);
134831e36bbdd6c Miklos Szeredi   2019-09-10  1105  
134831e36bbdd6c Miklos Szeredi   2019-09-10  1106  	fuse_io_free(ia);
c1aa96a52e9594f Miklos Szeredi   2006-01-16  1107  }
c1aa96a52e9594f Miklos Szeredi   2006-01-16  1108  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

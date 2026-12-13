Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797179741;
	b=PmtZbbKMjGe5mRaQ3Ghg8v8126ZJWBVqqrG6cGFhZxWplJiEeIW20rwiCfL4/VIZ7fX6
	 TDdaXkNYQ0NpgKD1X1jF8WW911ria3mkHPRov6ChUaVqECDriUasYgRMZQoXoAySbUFCE
	 VATw/PEQqgvaPvqhmY1x7Ilz0nwxlPBssulDSgVcNfvY3znLmyUZ+AK/H1gsIfZzuc7z8
	 hhU2qbkhIq3HweuOQry3wpD86GlT6SrrWMaFI5Y5BEzffrns/jA+l75hpqrGxgPW1YsRG
	 OVM0RCLSrZkCA7Mvc9odDBvqurOtkpX5lx30TgMCh9UYq/1T2e4ayeWGee0xEqOudEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797179741;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=ZyYPq4OsXc4LwJt6Wfiw6Wom27OxHXCzJH7bR4isdN8=;
	b=E8d/sDYTgKQjrZV61cZtbMDahERPhQDS/vBUqbN7rfb/ZKh6dBZTaIzcFjJ84pdfb0s0
	 /6Z6ueWiiPvPq1FjzWXmw9YsWJUwSAfN0tlNGooVfQw6sgeA+EwrMEoHAoJp9iqYt6b/6
	 oQ1cBPWrarIcDwsOEJk7EbIlT3FzIsfW+EhrKu+4b1HiKHYlYj1x9+2SfUJvKGH+ZVTph
	 9Zod6esXpz6o/7pVr02yi8I6p+rj6/jQgu+x5Yuc+9WPvywD/maZYT/r+/+03DvJhlS3m
	 72Kz8y+rqjifqi6AZYggCjGMquHOXFRHI3PidBfu2CBVs8+dy7zm2EXt07p5wSKESqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Qx8MXgeF;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FC55606A31D
	for <oe-kbuild@lists.linux.dev>; Sun, 13 Dec 2026 16:35:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FC55606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Qx8MXgeF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797179740; x=1828715740;
  h=date:from:to:cc:subject:message-id;
  bh=ZyYPq4OsXc4LwJt6Wfiw6Wom27OxHXCzJH7bR4isdN8=;
  b=Qx8MXgeFcT/lt7wUe+tgDW8v/tVvFng57Hbd5HHMFdFr34/U/jZ5ves5
   AGhFmuy8tHFXwxJ64kYUUxIVPDES55F+tGXjjiShzIkLgDDh1JblmKHmT
   WWHHfQoeAQXL6mvsYCs163XVHi8YfsvBdZY86/204vohaBfPAA1a1uvnk
   9fis/Y5uBMJsLzIjnk6VLil88XyY7vj/kqjc5JIiwiGloIzBtEQ0D+/IV
   fWsAPmXoL3lDrToSPej6rACZFoFp9whcnKtjkX/sTKRU+6X33xvlFqHib
   k6sju/1dIwNCkd4KZkOV0XaFADkeqqU6tmvxEbltWqcsWy121pH6T4YDV
   g==;
X-CSE-ConnectionGUID: gjUhP2YESJuLGiwOylE84g==
X-CSE-MsgGUID: DvdQ5bpJRRqC61TBRGZNyA==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6109540"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6109540"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 08:35:39 -0800
X-CSE-ConnectionGUID: jONoc6U2R7uXK5YD44khlQ==
X-CSE-MsgGUID: YCuHLU2TQQi+KUzwMWcaOQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="18056627"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 13 Dec 2026 08:35:39 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcmXw-000000002a5-29hF;
	Sun, 13 Dec 2026 16:35:36 +0000
Date: Sun, 13 Dec 2026 17:34:39 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: fs/nfs/blocklayout/blocklayout.c:110:3-22: opportunity for
 str_read_write(bio_op ( bio ) == READ)
Message-ID: <20261213172523.H0nNU8xA-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Anna Schumaker <anna.schumaker@oracle.com>

Hi Anna,

First bad commit (maybe != root cause):

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   09a36f3815fa2b8b490d085bd52abe1817fe9b25
commit: 7537db24806fdc3d3ec4fef53babdc22c9219e75 NFS: Merge CONFIG_NFS_V4_1 with CONFIG_NFS_V4
date:   11 months ago
:::::: branch date: 14 hours ago
:::::: commit date: 11 months ago
config: i386-randconfig-2101-20261213 (https://download.01.org/0day-ci/archive/20261213/20261213172523.H0nNU8xA-lkp@intel.com/config)
compiler: clang version 23.1.7 (https://github.com/llvm/llvm-project 6532c21545b74e8dbc62183785d397da73e2442e)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 7537db24806f ("NFS: Merge CONFIG_NFS_V4_1 with CONFIG_NFS_V4")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261213172523.H0nNU8xA-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> fs/nfs/blocklayout/blocklayout.c:110:3-22: opportunity for str_read_write(bio_op ( bio ) == READ)

vim +110 fs/nfs/blocklayout/blocklayout.c

9549ec01b0dcf1 Fred Isaman     2011-07-30  103  
9549ec01b0dcf1 Fred Isaman     2011-07-30  104  static struct bio *
4e49ea4a3d2763 Mike Christie   2016-06-05  105  bl_submit_bio(struct bio *bio)
9549ec01b0dcf1 Fred Isaman     2011-07-30  106  {
9549ec01b0dcf1 Fred Isaman     2011-07-30  107  	if (bio) {
9549ec01b0dcf1 Fred Isaman     2011-07-30  108  		get_parallel(bio->bi_private);
9549ec01b0dcf1 Fred Isaman     2011-07-30  109  		dprintk("%s submitting %s bio %u@%llu\n", __func__,
95fe6c1a209ef8 Mike Christie   2016-06-05 @110  			bio_op(bio) == READ ? "read" : "write",
4e49ea4a3d2763 Mike Christie   2016-06-05  111  			bio->bi_iter.bi_size,
4f024f3797c43c Kent Overstreet 2013-10-11  112  			(unsigned long long)bio->bi_iter.bi_sector);
4e49ea4a3d2763 Mike Christie   2016-06-05  113  		submit_bio(bio);
9549ec01b0dcf1 Fred Isaman     2011-07-30  114  	}
9549ec01b0dcf1 Fred Isaman     2011-07-30  115  	return NULL;
9549ec01b0dcf1 Fred Isaman     2011-07-30  116  }
9549ec01b0dcf1 Fred Isaman     2011-07-30  117  

:::::: The code at line 110 was first introduced by commit
:::::: 95fe6c1a209ef89d9f94dd04a0ad72be1487d5d5 block, fs, mm, drivers: use bio set/get op accessors

:::::: TO: Mike Christie <mchristi@redhat.com>
:::::: CC: Jens Axboe <axboe@fb.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796134451;
	b=Jm/LLmpdsI2VupL0gL6vaEPOUkpRNVSLBu54NG6AB0QAncTatZ1hLE342L4NNlzofWx+
	 xpZfktKSbYFTNosCe3BGR0kPBQpaZICAUf/t8fjI2TzQ0Pj0+2ZGKQZe1LCppXdApsJxN
	 SwEzD10lvo/fFU3gP8OyKMFLYS67IuyAhXg90+3Txgww/cZ3kOIzMQlbPO6v9/RuPrAt4
	 jWMQLtoPGJyLu/pHNOXlhG9gRoOyTuU/0v4b2drsjVBRn+AD+3nwxihCAUFtWTxi6sRWo
	 1p7/INEgXEuzJTdLklDk/nqLZe7C3oBXaaILGCR8k7ObeCQ4WRtjCS+R6brCx7XBfPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796134451;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=+Mb3nXgOpRh5ml00sdHCby2buiUiRQFqVh266kw7EN4=;
	b=s4ZEub3m0HM9ubcQGMKpxQA8dr3mg+8V3Jf426+52hHxxy8eE4w4HmzfUwp2R2uciwNZ
	 v9FTyNwRX/tXPR0El5ZCidYD4UANUwxslxPROp7thEAjGmcx2PHwCK5c9D7moiQIthHcD
	 rjGuMl622H3Uesot6DoU/BJTZMX6xyxbRDMH8EtioixD57N2mqkPrxlpZnpQj9aQgPvMc
	 Ow4o2bVGfZTYp2PHTJz5NRhvnelDulSOy8P9dmefQ6CylT25H55ifFkfD1G00E7Grn3Dy
	 6LA9RkRaRCHIpNckejaQM6TBIbVGPjUUVzOnxD6lFH86r7/xCsl0guebr2vdz+g9xKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="Jofhe/wh";
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6E08606A31A
	for <oe-kbuild@lists.linux.dev>; Tue,  1 Dec 2026 14:14:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6E08606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Jofhe/wh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796134450; x=1827670450;
  h=date:from:to:cc:subject:message-id;
  bh=+Mb3nXgOpRh5ml00sdHCby2buiUiRQFqVh266kw7EN4=;
  b=Jofhe/whiKj8CDyNC7YbpXU1LXJUBl7RRD/HOFdIuSJLVQy5zIHju6HE
   W91J4TdAOR3p4FWvz928qPaAQj4dXn3Fy2auX1LjV6pnhRy+q/stcrqQG
   asT2SMPNr9kGilp69SpHb6G8P1xovYAVeHxyq6Bp7R2Q6K0toIHX/5Mj8
   0SuEbPcH35t050S6bX7MqQC5dxe2816jWpqqq3/8y8v0LSqn5yj5X5Bkq
   j2BWgFzwj99cIXnvu0Iv7HdqB1ocpIhFjyYoITznlFfwhsMMxp0fXDbVX
   DPFtKsZRagHa8VT0i1TjLjoUKICbiegDFQhfBvMKQtOsfWToZqQHNcyMa
   Q==;
X-CSE-ConnectionGUID: P+3Gg8ziS1y1D0XAlOI9ng==
X-CSE-MsgGUID: sLJI2xPNRVuTLqEF2FnQGA==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4905594"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4905594"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 06:14:10 -0800
X-CSE-ConnectionGUID: SMYSOJBTT3qWF9cFTQ+bcA==
X-CSE-MsgGUID: OP6BeAcfQG661Bw5bcygPQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="13609293"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa009.jf.intel.com with ESMTP; 01 Dec 2026 06:14:10 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYOcR-000000001oY-1UvI;
	Tue, 01 Dec 2026 14:14:07 +0000
Date: Tue, 01 Dec 2026 15:13:53 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [android-common:android15-6.6 2/2] fs/f2fs/data.c:1211:13:
 sparse: error: symbol 'f2fs_get_read_data_page' redeclared with different
 type (incompatible argument 3 (different base types)):
Message-ID: <20261201150551.9lFccm8Z-lkp@intel.com>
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
:::::: Manual check reason: "low confidence static check warning: fs/f2fs/data.c:1211:13: sparse: error: symbol 'f2fs_get_read_data_page' redeclared with different type (incompatible argument 3 (different base types)):"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: cros-kernel-buildreports@googlegroups.com

tree:   https://android.googlesource.com/kernel/common android15-6.6
head:   373fb9f1fde0edfbe47d53bd35c048c9721a1199
commit: d2a7ba068de10173fffaa2a7288991429d44d031 [2/2] ANDROID: vendor_hooks: add vendor hooks for readahead bio
:::::: branch date: 14 hours ago
:::::: commit date: 2 years, 5 months ago
config: x86_64-randconfig-2300-20261130 (https://download.01.org/0day-ci/archive/20261201/20261201150551.9lFccm8Z-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261201/20261201150551.9lFccm8Z-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261201150551.9lFccm8Z-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   fs/f2fs/data.c: note: in included file:
   include/trace/hooks/blk.h:31:25: sparse: error: symbol 'blk_opf_t' redeclared with different type (different base types):
   include/trace/hooks/blk.h:31:25: sparse:    restricted blk_opf_t [usertype] blk_opf_t
   fs/f2fs/data.c: note: in included file (through include/linux/buffer_head.h):
   include/linux/blk_types.h:258:25: sparse: note: previously declared as:
   include/linux/blk_types.h:258:25: sparse:    restricted blk_opf_t [usertype] blk_opf_t
>> fs/f2fs/data.c:1211:13: sparse: error: symbol 'f2fs_get_read_data_page' redeclared with different type (incompatible argument 3 (different base types)):
   fs/f2fs/data.c:1211:13: sparse:    struct page *extern [addressable] [toplevel] f2fs_get_read_data_page( ... )
   fs/f2fs/data.c: note: in included file:
   fs/f2fs/f2fs.h:3850:13: sparse: note: previously declared as:
   fs/f2fs/f2fs.h:3850:13: sparse:    struct page *extern [addressable] [toplevel] f2fs_get_read_data_page( ... )

vim +/f2fs_get_read_data_page +1211 fs/f2fs/data.c

b600965c43f969 Huajun Li          2013-11-10  1210  
4d57b86dd86404 Chao Yu            2018-05-30 @1211  struct page *f2fs_get_read_data_page(struct inode *inode, pgoff_t index,
59237a21776f70 Chao Yu            2022-11-08  1212  				     blk_opf_t op_flags, bool for_write,
59237a21776f70 Chao Yu            2022-11-08  1213  				     pgoff_t *next_pgofs)
eb47b8009dc969 Jaegeuk Kim        2012-11-02  1214  {
eb47b8009dc969 Jaegeuk Kim        2012-11-02  1215  	struct address_space *mapping = inode->i_mapping;
eb47b8009dc969 Jaegeuk Kim        2012-11-02  1216  	struct dnode_of_data dn;
eb47b8009dc969 Jaegeuk Kim        2012-11-02  1217  	struct page *page;
eb47b8009dc969 Jaegeuk Kim        2012-11-02  1218  	int err;
4375a33664de17 Jaegeuk Kim        2015-04-23  1219  
a56c7c6fb3c608 Jaegeuk Kim        2015-10-09  1220  	page = f2fs_grab_cache_page(mapping, index, for_write);
43f3eae1d3b1de Jaegeuk Kim        2015-04-30  1221  	if (!page)
43f3eae1d3b1de Jaegeuk Kim        2015-04-30  1222  		return ERR_PTR(-ENOMEM);
b7f204cca4b715 Jaegeuk Kim        2015-02-25  1223  
04a91ab0168474 Christoph Hellwig  2022-11-28  1224  	if (f2fs_lookup_read_extent_cache_block(inode, index,
04a91ab0168474 Christoph Hellwig  2022-11-28  1225  						&dn.data_blkaddr)) {
93770ab7a6e963 Chao Yu            2019-04-15  1226  		if (!f2fs_is_valid_blkaddr(F2FS_I_SB(inode), dn.data_blkaddr,
93770ab7a6e963 Chao Yu            2019-04-15  1227  						DATA_GENERIC_ENHANCE_READ)) {
10f966bbf521bb Chao Yu            2019-06-20  1228  			err = -EFSCORRUPTED;
93770ab7a6e963 Chao Yu            2019-04-15  1229  			goto put_err;
93770ab7a6e963 Chao Yu            2019-04-15  1230  		}
cb3bc9ee06f708 Chao Yu            2015-02-05  1231  		goto got_it;
cb3bc9ee06f708 Chao Yu            2015-02-05  1232  	}
eb47b8009dc969 Jaegeuk Kim        2012-11-02  1233  
eb47b8009dc969 Jaegeuk Kim        2012-11-02  1234  	set_new_dnode(&dn, inode, NULL, NULL, 0);
4d57b86dd86404 Chao Yu            2018-05-30  1235  	err = f2fs_get_dnode_of_data(&dn, index, LOOKUP_NODE);
59237a21776f70 Chao Yu            2022-11-08  1236  	if (err) {
59237a21776f70 Chao Yu            2022-11-08  1237  		if (err == -ENOENT && next_pgofs)
59237a21776f70 Chao Yu            2022-11-08  1238  			*next_pgofs = f2fs_get_next_page_offset(&dn, index);
86531d6b84bc09 Jaegeuk Kim        2015-07-15  1239  		goto put_err;
59237a21776f70 Chao Yu            2022-11-08  1240  	}
eb47b8009dc969 Jaegeuk Kim        2012-11-02  1241  	f2fs_put_dnode(&dn);
eb47b8009dc969 Jaegeuk Kim        2012-11-02  1242  
43f3eae1d3b1de Jaegeuk Kim        2015-04-30  1243  	if (unlikely(dn.data_blkaddr == NULL_ADDR)) {
86531d6b84bc09 Jaegeuk Kim        2015-07-15  1244  		err = -ENOENT;
59237a21776f70 Chao Yu            2022-11-08  1245  		if (next_pgofs)
59237a21776f70 Chao Yu            2022-11-08  1246  			*next_pgofs = index + 1;
86531d6b84bc09 Jaegeuk Kim        2015-07-15  1247  		goto put_err;
43f3eae1d3b1de Jaegeuk Kim        2015-04-30  1248  	}
93770ab7a6e963 Chao Yu            2019-04-15  1249  	if (dn.data_blkaddr != NEW_ADDR &&
93770ab7a6e963 Chao Yu            2019-04-15  1250  			!f2fs_is_valid_blkaddr(F2FS_I_SB(inode),
93770ab7a6e963 Chao Yu            2019-04-15  1251  						dn.data_blkaddr,
93770ab7a6e963 Chao Yu            2019-04-15  1252  						DATA_GENERIC_ENHANCE)) {
10f966bbf521bb Chao Yu            2019-06-20  1253  		err = -EFSCORRUPTED;
93770ab7a6e963 Chao Yu            2019-04-15  1254  		goto put_err;
93770ab7a6e963 Chao Yu            2019-04-15  1255  	}
cb3bc9ee06f708 Chao Yu            2015-02-05  1256  got_it:
393ff91f57c87d Jaegeuk Kim        2013-03-08  1257  	if (PageUptodate(page)) {
eb47b8009dc969 Jaegeuk Kim        2012-11-02  1258  		unlock_page(page);
eb47b8009dc969 Jaegeuk Kim        2012-11-02  1259  		return page;
eb47b8009dc969 Jaegeuk Kim        2012-11-02  1260  	}
eb47b8009dc969 Jaegeuk Kim        2012-11-02  1261  
43f3eae1d3b1de Jaegeuk Kim        2015-04-30  1262  	/*
43f3eae1d3b1de Jaegeuk Kim        2015-04-30  1263  	 * A new dentry page is allocated but not able to be written, since its
43f3eae1d3b1de Jaegeuk Kim        2015-04-30  1264  	 * new inode page couldn't be allocated due to -ENOSPC.
43f3eae1d3b1de Jaegeuk Kim        2015-04-30  1265  	 * In such the case, its blkaddr can be remained as NEW_ADDR.
4d57b86dd86404 Chao Yu            2018-05-30  1266  	 * see, f2fs_add_link -> f2fs_get_new_data_page ->
4d57b86dd86404 Chao Yu            2018-05-30  1267  	 * f2fs_init_inode_metadata.
43f3eae1d3b1de Jaegeuk Kim        2015-04-30  1268  	 */
43f3eae1d3b1de Jaegeuk Kim        2015-04-30  1269  	if (dn.data_blkaddr == NEW_ADDR) {
09cbfeaf1a5a67 Kirill A. Shutemov 2016-04-01  1270  		zero_user_segment(page, 0, PAGE_SIZE);
237c0790e54020 Jaegeuk Kim        2016-06-30  1271  		if (!PageUptodate(page))
43f3eae1d3b1de Jaegeuk Kim        2015-04-30  1272  			SetPageUptodate(page);
43f3eae1d3b1de Jaegeuk Kim        2015-04-30  1273  		unlock_page(page);
43f3eae1d3b1de Jaegeuk Kim        2015-04-30  1274  		return page;
43f3eae1d3b1de Jaegeuk Kim        2015-04-30  1275  	}
43f3eae1d3b1de Jaegeuk Kim        2015-04-30  1276  
b7973091f0b205 Jia Yang           2020-07-01  1277  	err = f2fs_submit_page_read(inode, page, dn.data_blkaddr,
b7973091f0b205 Jia Yang           2020-07-01  1278  						op_flags, for_write);
1069bbf7b963d3 Chao Yu            2013-11-28  1279  	if (err)
86531d6b84bc09 Jaegeuk Kim        2015-07-15  1280  		goto put_err;
43f3eae1d3b1de Jaegeuk Kim        2015-04-30  1281  	return page;
86531d6b84bc09 Jaegeuk Kim        2015-07-15  1282  
86531d6b84bc09 Jaegeuk Kim        2015-07-15  1283  put_err:
86531d6b84bc09 Jaegeuk Kim        2015-07-15  1284  	f2fs_put_page(page, 1);
86531d6b84bc09 Jaegeuk Kim        2015-07-15  1285  	return ERR_PTR(err);
43f3eae1d3b1de Jaegeuk Kim        2015-04-30  1286  }
43f3eae1d3b1de Jaegeuk Kim        2015-04-30  1287  

:::::: The code at line 1211 was first introduced by commit
:::::: 4d57b86dd86404fd8bb4f87d277d5a86a7fe537e f2fs: clean up symbol namespace

:::::: TO: Chao Yu <yuchao0@huawei.com>
:::::: CC: Jaegeuk Kim <jaegeuk@kernel.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

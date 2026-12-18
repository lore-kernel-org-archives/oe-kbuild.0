Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797573832;
	b=p+mN/HZSFeBqmGqpUUtPIydobYJGQeLbYd0JwIuWBpJEebKKb3GQtvDShrY66lTJgs0s
	 v1CvPyOWjUkBogWsCDI+B1mp7iLwp97nWmCBS4tWWicU/l7OuhNU4x1KE9WL0M+Rg9x9h
	 Q+aqmcXrGpg/UIKWulrPdWiZGmjc5Fw1WVarQ/a5i0A3u7HJrfQn2U3NqwhiQfXqg6zyO
	 3nloT9D9ClEj723weHPd4FUKBXQG8C7nNOn4q6yKSV9oyaxNg2SVZm2jOU0XhBL1+5DLW
	 KnbnMTX04g0tjkJf1s/lSwHZYL7UfpCAISdCIB5es8BgJgz5J/uAl6B+vQv18gt9EdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797573832;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=x8FoDLCGxF31bS4/EnEqQgQUtmXZD42/utg5af4OwsQ=;
	b=D6KPeABcHWQGN8FQiE5WW5SF0eYrSntHib7lJ831UkQa/sG4SoXbCHJmUxhEPsTGj6WU
	 qV57RRl8QB9Md53IP0vj+NXCdeYoF85g6ztBacF3Z8DxxxOjN+rQTXQL+aHtMIkm8DLH+
	 91IDjvJjdvtCSzdS8DJT1qOY4bC4pc8l42CDezGL2lFbJKuQx6WnXAcLGXkAs6SHBA6hC
	 f7d6SV72NNfiR9W09eOgWuzqrZooo52Tv1mqqwh7twltVVS3TTRRreSPOcKiwS2Ss9Yi1
	 G+HbSBwW8FRli9WM6d4BgWIRrxhSyHShs9ovnI3VK0lZ/8MZuIfr2QdjDmvlRuVj+vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dtPKUhKj;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74FE4606A32D
	for <oe-kbuild@lists.linux.dev>; Fri, 18 Dec 2026 06:03:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74FE4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dtPKUhKj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797573833; x=1829109833;
  h=date:from:to:cc:subject:message-id;
  bh=x8FoDLCGxF31bS4/EnEqQgQUtmXZD42/utg5af4OwsQ=;
  b=dtPKUhKj+lLqOeNWOj70mgj7s8eXtu7Va32ZHLOkIaL+OABfoS9OcdE0
   8qDLenZt3dDGXdgN3a5aOszjescA5I/itBnrnNGGlUrP1oj/VcLzQwM5C
   /78IJXzRawI2fnuoX2N9VS4+sROwxZVGltJBzyD6arSKVH2+4luc+jGw5
   M3/o3ZmuEFHAnPOAHdXuXhVCkdIdIMv+kUZPG2d7Tj0cwYTxfNEkKXJE8
   A56JiNBxyE0kVI97YVbzNe/I+cKTQAh7t//HwlsZpI0w+ipRL7ppxKNfS
   uH9TJm7VQ1aUPt3PEOG/C+GTRoPT6bZqDOuC5fjAQfyzgeKL1AWFp/Ipv
   Q==;
X-CSE-ConnectionGUID: nDndDwpiTpunChFZy/Zvrw==
X-CSE-MsgGUID: bkWyNwnnSmCRDx1BAT+ywA==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6627416"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6627416"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 22:03:50 -0800
X-CSE-ConnectionGUID: hPt8H3JkR6GCY9Hpe9N4fQ==
X-CSE-MsgGUID: p0uH142qQMGhFT9nkS8u2g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18062550"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa001.jf.intel.com with ESMTP; 17 Dec 2026 22:03:48 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xeR4E-000000004St-1m4J;
	Fri, 18 Dec 2026 06:03:46 +0000
Date: Fri, 18 Dec 2026 07:03:42 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: fs/ntfs/iomap.c:145:2-8: preceding lock on line 98
Message-ID: <20261218065724.PJorf7WU-lkp@intel.com>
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
TO: Hyeontae Lee <wonju345@naver.com>
CC: Namjae Jeon <linkinjeon@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   93204efc930bd7e1d6c4ac323e77b7d1bd856023
commit: d9e00c457d4ab8ab59c6e4b8554c921260e4e16c ntfs: serialize resident iomap reads with mrec_lock
date:   4 months ago
:::::: branch date: 87 minutes ago
:::::: commit date: 4 months ago
config: sparc64-randconfig-r2111-20261217 (https://download.01.org/0day-ci/archive/20261218/20261218065724.PJorf7WU-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 038a67bd2ec183fbab25d528267965ae7f74ce5c)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: d9e00c457d4a ("ntfs: serialize resident iomap reads with mrec_lock")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261218065724.PJorf7WU-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> fs/ntfs/iomap.c:145:2-8: preceding lock on line 98

vim +145 fs/ntfs/iomap.c

b041ca562526b3 Namjae Jeon  2026-02-13   82  
b041ca562526b3 Namjae Jeon  2026-02-13   83  static int ntfs_read_iomap_begin_resident(struct inode *inode, loff_t offset, loff_t length,
d9e00c457d4ab8 Hyeontae Lee 2026-08-19   84  		unsigned int flags, struct iomap *iomap, bool keep_mrec_lock)
b041ca562526b3 Namjae Jeon  2026-02-13   85  {
b041ca562526b3 Namjae Jeon  2026-02-13   86  	struct ntfs_inode *base_ni, *ni = NTFS_I(inode);
b041ca562526b3 Namjae Jeon  2026-02-13   87  	struct ntfs_attr_search_ctx *ctx;
b041ca562526b3 Namjae Jeon  2026-02-13   88  	loff_t i_size;
b041ca562526b3 Namjae Jeon  2026-02-13   89  	u32 attr_len;
b041ca562526b3 Namjae Jeon  2026-02-13   90  	int err = 0;
b041ca562526b3 Namjae Jeon  2026-02-13   91  	char *kattr;
b041ca562526b3 Namjae Jeon  2026-02-13   92  
b041ca562526b3 Namjae Jeon  2026-02-13   93  	if (NInoAttr(ni))
b041ca562526b3 Namjae Jeon  2026-02-13   94  		base_ni = ni->ext.base_ntfs_ino;
b041ca562526b3 Namjae Jeon  2026-02-13   95  	else
b041ca562526b3 Namjae Jeon  2026-02-13   96  		base_ni = ni;
b041ca562526b3 Namjae Jeon  2026-02-13   97  
d9e00c457d4ab8 Hyeontae Lee 2026-08-19  @98  	mutex_lock(&base_ni->mrec_lock);
d9e00c457d4ab8 Hyeontae Lee 2026-08-19   99  
b041ca562526b3 Namjae Jeon  2026-02-13  100  	ctx = ntfs_attr_get_search_ctx(base_ni, NULL);
b041ca562526b3 Namjae Jeon  2026-02-13  101  	if (!ctx) {
b041ca562526b3 Namjae Jeon  2026-02-13  102  		err = -ENOMEM;
b041ca562526b3 Namjae Jeon  2026-02-13  103  		goto out;
b041ca562526b3 Namjae Jeon  2026-02-13  104  	}
b041ca562526b3 Namjae Jeon  2026-02-13  105  
b041ca562526b3 Namjae Jeon  2026-02-13  106  	err = ntfs_attr_lookup(ni->type, ni->name, ni->name_len,
b041ca562526b3 Namjae Jeon  2026-02-13  107  			CASE_SENSITIVE, 0, NULL, 0, ctx);
b041ca562526b3 Namjae Jeon  2026-02-13  108  	if (unlikely(err))
b041ca562526b3 Namjae Jeon  2026-02-13  109  		goto out;
b041ca562526b3 Namjae Jeon  2026-02-13  110  
b041ca562526b3 Namjae Jeon  2026-02-13  111  	attr_len = le32_to_cpu(ctx->attr->data.resident.value_length);
b041ca562526b3 Namjae Jeon  2026-02-13  112  	if (unlikely(attr_len > ni->initialized_size))
b041ca562526b3 Namjae Jeon  2026-02-13  113  		attr_len = ni->initialized_size;
b041ca562526b3 Namjae Jeon  2026-02-13  114  	i_size = i_size_read(inode);
b041ca562526b3 Namjae Jeon  2026-02-13  115  
b041ca562526b3 Namjae Jeon  2026-02-13  116  	if (unlikely(attr_len > i_size)) {
b041ca562526b3 Namjae Jeon  2026-02-13  117  		/* Race with shrinking truncate. */
b041ca562526b3 Namjae Jeon  2026-02-13  118  		attr_len = i_size;
b041ca562526b3 Namjae Jeon  2026-02-13  119  	}
b041ca562526b3 Namjae Jeon  2026-02-13  120  
b041ca562526b3 Namjae Jeon  2026-02-13  121  	if (offset >= attr_len) {
b041ca562526b3 Namjae Jeon  2026-02-13  122  		if (flags & IOMAP_REPORT)
b041ca562526b3 Namjae Jeon  2026-02-13  123  			err = -ENOENT;
b041ca562526b3 Namjae Jeon  2026-02-13  124  		else {
b041ca562526b3 Namjae Jeon  2026-02-13  125  			iomap->type = IOMAP_HOLE;
b041ca562526b3 Namjae Jeon  2026-02-13  126  			iomap->offset = offset;
b041ca562526b3 Namjae Jeon  2026-02-13  127  			iomap->length = length;
b041ca562526b3 Namjae Jeon  2026-02-13  128  		}
b041ca562526b3 Namjae Jeon  2026-02-13  129  		goto out;
b041ca562526b3 Namjae Jeon  2026-02-13  130  	}
b041ca562526b3 Namjae Jeon  2026-02-13  131  
b041ca562526b3 Namjae Jeon  2026-02-13  132  	kattr = (u8 *)ctx->attr + le16_to_cpu(ctx->attr->data.resident.value_offset);
b041ca562526b3 Namjae Jeon  2026-02-13  133  
b041ca562526b3 Namjae Jeon  2026-02-13  134  	iomap->type = IOMAP_INLINE;
5aec1efb11ab2a Namjae Jeon  2026-06-09  135  	iomap->inline_data = kattr;
b041ca562526b3 Namjae Jeon  2026-02-13  136  	iomap->offset = 0;
b041ca562526b3 Namjae Jeon  2026-02-13  137  	iomap->length = attr_len;
b041ca562526b3 Namjae Jeon  2026-02-13  138  
b041ca562526b3 Namjae Jeon  2026-02-13  139  out:
b041ca562526b3 Namjae Jeon  2026-02-13  140  	if (ctx)
b041ca562526b3 Namjae Jeon  2026-02-13  141  		ntfs_attr_put_search_ctx(ctx);
b041ca562526b3 Namjae Jeon  2026-02-13  142  
d9e00c457d4ab8 Hyeontae Lee 2026-08-19  143  	if (!err && keep_mrec_lock && iomap->type == IOMAP_INLINE) {
d9e00c457d4ab8 Hyeontae Lee 2026-08-19  144  		iomap->private = base_ni;
d9e00c457d4ab8 Hyeontae Lee 2026-08-19 @145  		return 0;
d9e00c457d4ab8 Hyeontae Lee 2026-08-19  146  	}
d9e00c457d4ab8 Hyeontae Lee 2026-08-19  147  
d9e00c457d4ab8 Hyeontae Lee 2026-08-19  148  	mutex_unlock(&base_ni->mrec_lock);
d9e00c457d4ab8 Hyeontae Lee 2026-08-19  149  
b041ca562526b3 Namjae Jeon  2026-02-13  150  	return err;
b041ca562526b3 Namjae Jeon  2026-02-13  151  }
b041ca562526b3 Namjae Jeon  2026-02-13  152  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

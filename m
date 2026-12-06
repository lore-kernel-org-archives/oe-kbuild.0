Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556598;
	b=5UsKRxWiOiN9G7a5F7IrjBdq+02Qi7gGiFuwAHyvuq6MVZa0lx2unZn350wUIusIj2xh
	 W9KDZ78VTQ4T/L37QHrr6ZbwYtbU9+LRwbNmbzEkjTsEZTNLEEij/Gc50WwYn2a5ynEkc
	 WlDKIQzUFVYBl9brC8hTVJsItVr9i9mAUSwEC2c1KzKLFsf92QbBc8zOscqePsCVYsmX7
	 OKYFRC0pUbZm35NBhU3tIGnZpL21zBAUyEiwhl/BJjD0xPy6s1XP7ED+AoEYBfYjDHLa5
	 wl4tFxX89A85rHp7eXIqBA0mv+JI6vy6mnES1CP8rZeOO7pXJNI804lWi6V9g0N6p4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556598;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=e6/JRXPIHgykF2In7i/BAxLvaIWfsgLj7AM5CL2ibcc=;
	b=P3XLjUdMDCZ9oMQ2886oHMiLy3WH6ojZ9kbE5LZwBXjWM6Lex4k2y4jSlSUBl8UWS18G
	 6JLwCqRtVAxLaJQzTob09VLzC/AC76SvJdi3TCd46MaFSpGZWvytoONhyIXUO07JdUw75
	 KS51UNIGFVNW7nEahMhpjqOHfj0SqiDcSBPsDqy10VWeRpsFfYA1UheEevEmFQ4O9Y7bO
	 GdKhtZ9caS2S4PPJEoB23WdBYMFEIHbJUvCT5Bpo3FqaikOQLvw7sQanNdDBlhPCXV2nx
	 HyzPCG+HGyVg1HOazxFPr7bp6CMui02S1G+zSWt1IjC1mDG4++Mnipfj3ulHPe9gXqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eyjNErgN;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EF8E606A335
	for <oe-kbuild@lists.linux.dev>; Sun,  6 Dec 2026 11:29:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EF8E606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eyjNErgN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556598; x=1828092598;
  h=date:from:to:cc:subject:message-id;
  bh=e6/JRXPIHgykF2In7i/BAxLvaIWfsgLj7AM5CL2ibcc=;
  b=eyjNErgNmMmfGIrN+Y7TEo/dj0eSsTbU4GL183nAVOaPjV1S/9DwmY1z
   r2GjNNkjPzojpA8gWoiDMTUGmjJcU9wXpfXxisUrGpSflMZTRBBmI6hEF
   Qhc4GqgoE0LC9wFKFUcB2Z8ezb7lC+jibtuWVLYd1lgRS0rdn38OBYs3V
   oWXhouyZrPrQO8tnQFdGmS35UTnWAvSq6a2aVOPEVXHkbdN3s2BxeSq6k
   NlDR4oWh76C6EAWiu8wR7Kw5avuQAD8h4s/D2QQaJPjbRQqP25D8gGY2u
   r0CCL3qas62QWyfNcvv2gRU9ptJ4aIt7QlZ7Slpm6uYiuHq0RN3jvlRaO
   g==;
X-CSE-ConnectionGUID: c5kND5qgRx2SS6yM1NzPiQ==
X-CSE-MsgGUID: 3IYlLb1zTpio1sqh62uVmg==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5498751"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5498751"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:29:57 -0800
X-CSE-ConnectionGUID: u7+XHxZKSduwVAgUxQbWhA==
X-CSE-MsgGUID: m8nz8rHjQVy0vSsrhcdruQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14968461"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa001.fm.intel.com with ESMTP; 06 Dec 2026 03:29:56 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaARF-000000004y8-3ax7;
	Sun, 06 Dec 2026 11:29:53 +0000
Date: Sun, 06 Dec 2026 12:28:55 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: [android-common:android17-6.18-p3s 53/53]
 fs/xfs/xfs_rtalloc.c:1268 xfs_growfs_check_rtgeom() warn: missing unwind
 goto?
Message-ID: <20261205125507.TJTdoWD3-lkp@intel.com>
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

tree:   https://android.googlesource.com/kernel/common android17-6.18-p3s
head:   aba8e8350b8c86e5c055ccaf7822aa262797a94b
commit: 92f6a7b6cfda18b3da0862e402d849efd79c80a3 [53/53] xfs: fix the zoned RT growfs check for zone alignment
:::::: branch date: 2 days ago
:::::: commit date: 11 months ago
config: x86_64-randconfig-2200-20261203 (https://download.01.org/0day-ci/archive/20261205/20261205125507.TJTdoWD3-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261205125507.TJTdoWD3-lkp@intel.com/

New smatch warnings:
fs/xfs/xfs_rtalloc.c:1268 xfs_growfs_check_rtgeom() warn: missing unwind goto?

Old smatch warnings:
fs/xfs/xfs_rtalloc.c:1301 xfs_growfs_rt_prep_groups() warn: impossible condition '(*new_rgcount > ((-1))) => (0-u32max > u32max)'

vim +1268 fs/xfs/xfs_rtalloc.c

e3088ae2dcae3c Christoph Hellwig 2024-11-03  1230  
59a57acbce282d Darrick J. Wong   2024-11-20  1231  int
bde86b42d2825d Christoph Hellwig 2024-11-03  1232  xfs_growfs_check_rtgeom(
bde86b42d2825d Christoph Hellwig 2024-11-03  1233  	const struct xfs_mount	*mp,
59a57acbce282d Darrick J. Wong   2024-11-20  1234  	xfs_rfsblock_t		dblocks,
bde86b42d2825d Christoph Hellwig 2024-11-03  1235  	xfs_rfsblock_t		rblocks,
bde86b42d2825d Christoph Hellwig 2024-11-03  1236  	xfs_extlen_t		rextsize)
bde86b42d2825d Christoph Hellwig 2024-11-03  1237  {
59a57acbce282d Darrick J. Wong   2024-11-20  1238  	xfs_extlen_t		min_logfsbs;
bde86b42d2825d Christoph Hellwig 2024-11-03  1239  	struct xfs_mount	*nmp;
bde86b42d2825d Christoph Hellwig 2024-11-03  1240  
bde86b42d2825d Christoph Hellwig 2024-11-03  1241  	nmp = xfs_growfs_rt_alloc_fake_mount(mp, rblocks, rextsize);
bde86b42d2825d Christoph Hellwig 2024-11-03  1242  	if (!nmp)
bde86b42d2825d Christoph Hellwig 2024-11-03  1243  		return -ENOMEM;
59a57acbce282d Darrick J. Wong   2024-11-20  1244  	nmp->m_sb.sb_dblocks = dblocks;
59a57acbce282d Darrick J. Wong   2024-11-20  1245  
59a57acbce282d Darrick J. Wong   2024-11-20  1246  	xfs_rtrmapbt_compute_maxlevels(nmp);
88a70768df138b Darrick J. Wong   2024-11-20  1247  	xfs_rtrefcountbt_compute_maxlevels(nmp);
59a57acbce282d Darrick J. Wong   2024-11-20  1248  	xfs_trans_resv_calc(nmp, M_RES(nmp));
bde86b42d2825d Christoph Hellwig 2024-11-03  1249  
bde86b42d2825d Christoph Hellwig 2024-11-03  1250  	/*
bde86b42d2825d Christoph Hellwig 2024-11-03  1251  	 * New summary size can't be more than half the size of the log.  This
bde86b42d2825d Christoph Hellwig 2024-11-03  1252  	 * prevents us from getting a log overflow, since we'll log basically
bde86b42d2825d Christoph Hellwig 2024-11-03  1253  	 * the whole summary file at once.
bde86b42d2825d Christoph Hellwig 2024-11-03  1254  	 */
59a57acbce282d Darrick J. Wong   2024-11-20  1255  	min_logfsbs = min_t(xfs_extlen_t, xfs_log_calc_minimum_size(nmp),
59a57acbce282d Darrick J. Wong   2024-11-20  1256  			nmp->m_rsumblocks * 2);
bde86b42d2825d Christoph Hellwig 2024-11-03  1257  
db44d088a5ab03 Darrick J. Wong   2025-06-12  1258  	trace_xfs_growfs_check_rtgeom(mp, min_logfsbs);
db44d088a5ab03 Darrick J. Wong   2025-06-12  1259  
59a57acbce282d Darrick J. Wong   2024-11-20  1260  	if (min_logfsbs > mp->m_sb.sb_logblocks)
92f6a7b6cfda18 Christoph Hellwig 2025-12-16  1261  		goto out_inval;
01b71e64bb875b Christoph Hellwig 2024-11-17  1262  
01b71e64bb875b Christoph Hellwig 2024-11-17  1263  	if (xfs_has_zoned(mp)) {
01b71e64bb875b Christoph Hellwig 2024-11-17  1264  		uint32_t	gblocks = mp->m_groups[XG_TYPE_RTG].blocks;
01b71e64bb875b Christoph Hellwig 2024-11-17  1265  		uint32_t	rem;
01b71e64bb875b Christoph Hellwig 2024-11-17  1266  
01b71e64bb875b Christoph Hellwig 2024-11-17  1267  		if (rextsize != 1)
01b71e64bb875b Christoph Hellwig 2024-11-17 @1268  			return -EINVAL;
92f6a7b6cfda18 Christoph Hellwig 2025-12-16  1269  		div_u64_rem(nmp->m_sb.sb_rblocks, gblocks, &rem);
01b71e64bb875b Christoph Hellwig 2024-11-17  1270  		if (rem) {
01b71e64bb875b Christoph Hellwig 2024-11-17  1271  			xfs_warn(mp,
01b71e64bb875b Christoph Hellwig 2024-11-17  1272  "new RT volume size (%lld) not aligned to RT group size (%d)",
92f6a7b6cfda18 Christoph Hellwig 2025-12-16  1273  				nmp->m_sb.sb_rblocks, gblocks);
92f6a7b6cfda18 Christoph Hellwig 2025-12-16  1274  			goto out_inval;
01b71e64bb875b Christoph Hellwig 2024-11-17  1275  		}
01b71e64bb875b Christoph Hellwig 2024-11-17  1276  	}
01b71e64bb875b Christoph Hellwig 2024-11-17  1277  
92f6a7b6cfda18 Christoph Hellwig 2025-12-16  1278  	kfree(nmp);
59a57acbce282d Darrick J. Wong   2024-11-20  1279  	return 0;
92f6a7b6cfda18 Christoph Hellwig 2025-12-16  1280  out_inval:
92f6a7b6cfda18 Christoph Hellwig 2025-12-16  1281  	kfree(nmp);
92f6a7b6cfda18 Christoph Hellwig 2025-12-16  1282  	return -EINVAL;
bde86b42d2825d Christoph Hellwig 2024-11-03  1283  }
bde86b42d2825d Christoph Hellwig 2024-11-03  1284  

:::::: The code at line 1268 was first introduced by commit
:::::: 01b71e64bb875b329e5b04715d96a477b86ba5de xfs: support growfs on zoned file systems

:::::: TO: Christoph Hellwig <hch@lst.de>
:::::: CC: Christoph Hellwig <hch@lst.de>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

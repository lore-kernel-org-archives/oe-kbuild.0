Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798233420;
	b=ifkPZZq8q/dwNLZVwzZf3k2x50nY5A9lzesYKXEpoClfh6jTCxAAq1UzwUwXbOLRmgKO
	 b7rXG6E1+9q3VQ7dK9vxKKztLBqdx4Sy72xsw37n4x4bBIB7R2uq8ChXjphUoVb/u7cNc
	 /88PQ7wxziEe3Eqi2Sjbky3b9kOh2t2KW7CFa5HBrwImBNoPNrSebN3IEsOueK3M3/pMG
	 JZmsuglM3kxlkrXuH+efxt0ITXpDzBqJCVOqwWj4G4Q/KkszMa8hKFumi+nIYfyZeaVxw
	 o0Fawf7zd1OwxCQlMCKdkMBrOuPU0fOmBKce6XW7ATyUxVmbStPvRi3l4TIJggTIZlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798233420;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=GAwIcZ5JO14zxX69Qs48ysOoFK6hSITZB0C1HdfKw/4=;
	b=cnBvIkyWjO8O2/NWXdYmJsd7g/9rTzukxBxM5nV6e9ol864oEydxv5EWcaAnjS69IJr+
	 y0DVpU5h4ol78Y3Ha4YG4WDXINWHnQq03i5N3xNhI7X1TbLJRI7fRe2bB1lQdAnKTT/ez
	 zrjdsYetQ5/KF/GX2xlb2runFjZDf3q+U+mJoitg5vhLA+HVoUi85QyuwWaEEnMpUIsaC
	 H6CYBp1rUZHsCzCOGFLNyWO4RuCviIgSdn12TtH0T2eenQEchEPzm9UXGn3UfAypotFk+
	 hVNJP+0SAmJPuqCg1Oj26UAOf3gQyAYTpDYuPxoUzp6VRRJ9BBXwzgH96SOZrUzATzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XOc0AAdR;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED8D0606A31A
	for <oe-kbuild@lists.linux.dev>; Fri, 25 Dec 2026 21:16:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED8D0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XOc0AAdR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798233420; x=1829769420;
  h=date:from:to:cc:subject:message-id;
  bh=GAwIcZ5JO14zxX69Qs48ysOoFK6hSITZB0C1HdfKw/4=;
  b=XOc0AAdRbiSInWM4cQV+pIbDMNiJKN5L7IomIdxJBJH99ufvIVggNOEc
   OOXom7/UU+rI7SCMgk8dwMfyx8hvYxaVFAp2Yo2sem2F7a8pArsebWaCR
   XHD9JXR4T+rEah+63hoO9seT5caFwbPfkJZU95eDun/OCRmvGv2fmNciL
   0sbq7/PjW8kUdglacOcvLBzm41wWw646lULtvZYGQ3SoDO5X1YIvfueFv
   5I89hVnydb1cyitJKvEdBjvUShfzRx+/3kXRzA9TQtuPWUiTlzeH9sdDX
   0Cx4YT5KAfUiBk2O0TTq0hX3tBGHz+5xxYtgHbQuNfm4wpgIqSD4yPL25
   A==;
X-CSE-ConnectionGUID: B/JE7LKXQEiCqth9XgREzw==
X-CSE-MsgGUID: 9m+kE5lEQyqQL1836AHhyA==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7181079"
X-IronPort-AV: E=Sophos;i="6.29,127,1794902400"; 
   d="scan'208";a="7181079"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 25 Dec 2026 13:17:00 -0800
X-CSE-ConnectionGUID: jkoRwBjSSK+siqrwAl8avg==
X-CSE-MsgGUID: 4N1sdd58TL2vKoLCe17OUw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,127,1794902400"; 
   d="scan'208";a="20311030"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 25 Dec 2026 13:16:58 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xhCel-000000002bn-45YL;
	Fri, 25 Dec 2026 21:16:55 +0000
Date: Fri, 25 Dec 2026 22:16:27 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: [paragon-software-group-ntfs3:master 40/43]
 fs/ntfs3/file.c:1401:29-30: WARNING opportunity for max()
Message-ID: <20261225220620.yBRg3STV-lkp@intel.com>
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
CC: ntfs3@lists.linux.dev
TO: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>

tree:   https://github.com/Paragon-Software-Group/linux-ntfs3.git master
head:   3399c2334823973959d41809a8a1b1d467f75ff9
commit: 4d25a9e1d30faf38287cbb5a1c065285b46416b9 [40/43] fs/ntfs3: restore valid size after a failed direct write
:::::: branch date: 35 hours ago
:::::: commit date: 35 hours ago
config: x86_64-randconfig-2100-20261225 (https://download.01.org/0day-ci/archive/20261225/20261225220620.yBRg3STV-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261225220620.yBRg3STV-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> fs/ntfs3/file.c:1401:29-30: WARNING opportunity for max()

vim +1401 fs/ntfs3/file.c

e4a7d60a891b849 Konstantin Komarov 2024-07-15  1263  
e4a7d60a891b849 Konstantin Komarov 2024-07-15  1264  /*
e4a7d60a891b849 Konstantin Komarov 2024-07-15  1265   * ntfs_file_write_iter - file_operations::write_iter
e4a7d60a891b849 Konstantin Komarov 2024-07-15  1266   */
e4a7d60a891b849 Konstantin Komarov 2024-07-15  1267  static ssize_t ntfs_file_write_iter(struct kiocb *iocb, struct iov_iter *from)
e4a7d60a891b849 Konstantin Komarov 2024-07-15  1268  {
e4a7d60a891b849 Konstantin Komarov 2024-07-15  1269  	struct file *file = iocb->ki_filp;
e4a7d60a891b849 Konstantin Komarov 2024-07-15  1270  	struct inode *inode = file_inode(file);
e4a7d60a891b849 Konstantin Komarov 2024-07-15  1271  	struct ntfs_inode *ni = ntfs_i(inode);
4d25a9e1d30faf3 Konstantin Komarov 2026-11-19  1272  	loff_t vbo, endbyte, i_valid;
099ef9ab9203dff Konstantin Komarov 2025-12-26  1273  	ssize_t ret, err;
e4a7d60a891b849 Konstantin Komarov 2024-07-15  1274  
ee1cb3443cff5a8 Baolin Liu         2026-08-20  1275  	trace_ntfs3_file_write_iter(iocb, from);
ee1cb3443cff5a8 Baolin Liu         2026-08-20  1276  
4342306f0f0d5ff Konstantin Komarov 2021-08-13  1277  	if (!inode_trylock(inode)) {
4342306f0f0d5ff Konstantin Komarov 2021-08-13  1278  		if (iocb->ki_flags & IOCB_NOWAIT)
4342306f0f0d5ff Konstantin Komarov 2021-08-13  1279  			return -EAGAIN;
4342306f0f0d5ff Konstantin Komarov 2021-08-13  1280  		inode_lock(inode);
4342306f0f0d5ff Konstantin Komarov 2021-08-13  1281  	}
4d25a9e1d30faf3 Konstantin Komarov 2026-11-19  1282  	i_valid = ni->i_valid;
4342306f0f0d5ff Konstantin Komarov 2021-08-13  1283  
285cec318bf5a7a Lizhi Xu           2024-12-30  1284  	ret = check_write_restriction(inode);
285cec318bf5a7a Lizhi Xu           2024-12-30  1285  	if (ret)
285cec318bf5a7a Lizhi Xu           2024-12-30  1286  		goto out;
285cec318bf5a7a Lizhi Xu           2024-12-30  1287  
285cec318bf5a7a Lizhi Xu           2024-12-30  1288  	if (is_compressed(ni) && (iocb->ki_flags & IOCB_DIRECT)) {
285cec318bf5a7a Lizhi Xu           2024-12-30  1289  		ntfs_inode_warn(inode, "direct i/o + compressed not supported");
285cec318bf5a7a Lizhi Xu           2024-12-30  1290  		ret = -EOPNOTSUPP;
285cec318bf5a7a Lizhi Xu           2024-12-30  1291  		goto out;
285cec318bf5a7a Lizhi Xu           2024-12-30  1292  	}
285cec318bf5a7a Lizhi Xu           2024-12-30  1293  
4342306f0f0d5ff Konstantin Komarov 2021-08-13  1294  	ret = generic_write_checks(iocb, from);
4342306f0f0d5ff Konstantin Komarov 2021-08-13  1295  	if (ret <= 0)
4342306f0f0d5ff Konstantin Komarov 2021-08-13  1296  		goto out;
4342306f0f0d5ff Konstantin Komarov 2021-08-13  1297  
4dea9cd522424d3 Konstantin Komarov 2023-11-24  1298  	err = file_modified(iocb->ki_filp);
4dea9cd522424d3 Konstantin Komarov 2023-11-24  1299  	if (err) {
4dea9cd522424d3 Konstantin Komarov 2023-11-24  1300  		ret = err;
4dea9cd522424d3 Konstantin Komarov 2023-11-24  1301  		goto out;
4dea9cd522424d3 Konstantin Komarov 2023-11-24  1302  	}
4dea9cd522424d3 Konstantin Komarov 2023-11-24  1303  
4342306f0f0d5ff Konstantin Komarov 2021-08-13  1304  	if (WARN_ON(ni->ni_flags & NI_FLAG_COMPRESSED_MASK)) {
d3624466b56dd5b Konstantin Komarov 2021-08-31  1305  		/* Should never be here, see ntfs_file_open(). */
4342306f0f0d5ff Konstantin Komarov 2021-08-13  1306  		ret = -EOPNOTSUPP;
4342306f0f0d5ff Konstantin Komarov 2021-08-13  1307  		goto out;
4342306f0f0d5ff Konstantin Komarov 2021-08-13  1308  	}
4342306f0f0d5ff Konstantin Komarov 2021-08-13  1309  
ecbb433f9a8e329 Konstantin Komarov 2026-05-22  1310  	vbo = iocb->ki_pos;
ecbb433f9a8e329 Konstantin Komarov 2026-05-22  1311  	endbyte = vbo + ret;
ecbb433f9a8e329 Konstantin Komarov 2026-05-22  1312  
ecbb433f9a8e329 Konstantin Komarov 2026-05-22  1313  	if (endbyte > inode->i_size) {
ecbb433f9a8e329 Konstantin Komarov 2026-05-22  1314  		/*
ecbb433f9a8e329 Konstantin Komarov 2026-05-22  1315  		 * Normal files: increase file size, allocate space.
ecbb433f9a8e329 Konstantin Komarov 2026-05-22  1316  		 * Sparse/Compressed: increase file size. No space allocated.
ecbb433f9a8e329 Konstantin Komarov 2026-05-22  1317  		 */
ecbb433f9a8e329 Konstantin Komarov 2026-05-22  1318  		ret = ntfs_set_size(inode, endbyte);
4342306f0f0d5ff Konstantin Komarov 2021-08-13  1319  		if (ret)
4342306f0f0d5ff Konstantin Komarov 2021-08-13  1320  			goto out;
ecbb433f9a8e329 Konstantin Komarov 2026-05-22  1321  	}
4342306f0f0d5ff Konstantin Komarov 2021-08-13  1322  
099ef9ab9203dff Konstantin Komarov 2025-12-26  1323  	if (is_compressed(ni)) {
099ef9ab9203dff Konstantin Komarov 2025-12-26  1324  		ret = ntfs_compress_write(iocb, from);
099ef9ab9203dff Konstantin Komarov 2025-12-26  1325  		goto out;
099ef9ab9203dff Konstantin Komarov 2025-12-26  1326  	}
4342306f0f0d5ff Konstantin Komarov 2021-08-13  1327  
ecbb433f9a8e329 Konstantin Komarov 2026-05-22  1328  	if (vbo > ni->i_valid) {
ecbb433f9a8e329 Konstantin Komarov 2026-05-22  1329  		ret = ntfs_extend_initialized_size(file, ni, vbo);
ecbb433f9a8e329 Konstantin Komarov 2026-05-22  1330  		if (ret)
ecbb433f9a8e329 Konstantin Komarov 2026-05-22  1331  			goto out;
ecbb433f9a8e329 Konstantin Komarov 2026-05-22  1332  	}
ecbb433f9a8e329 Konstantin Komarov 2026-05-22  1333  
10d7c95af043b45 Konstantin Komarov 2026-02-16  1334  	/* Fallback to buffered I/O if the inode does not support direct I/O. */
10d7c95af043b45 Konstantin Komarov 2026-02-16  1335  	if (!(iocb->ki_flags & IOCB_DIRECT) ||
10d7c95af043b45 Konstantin Komarov 2026-02-16  1336  	    !ntfs_should_use_dio(iocb, from)) {
099ef9ab9203dff Konstantin Komarov 2025-12-26  1337  		iocb->ki_flags &= ~IOCB_DIRECT;
099ef9ab9203dff Konstantin Komarov 2025-12-26  1338  
099ef9ab9203dff Konstantin Komarov 2025-12-26  1339  		ret = iomap_file_buffered_write(iocb, from, &ntfs_iomap_ops,
099ef9ab9203dff Konstantin Komarov 2025-12-26  1340  						&ntfs_iomap_folio_ops, NULL);
4342306f0f0d5ff Konstantin Komarov 2021-08-13  1341  		inode_unlock(inode);
4342306f0f0d5ff Konstantin Komarov 2021-08-13  1342  
099ef9ab9203dff Konstantin Komarov 2025-12-26  1343  		if (likely(ret > 0))
4342306f0f0d5ff Konstantin Komarov 2021-08-13  1344  			ret = generic_write_sync(iocb, ret);
4342306f0f0d5ff Konstantin Komarov 2021-08-13  1345  
4342306f0f0d5ff Konstantin Komarov 2021-08-13  1346  		return ret;
4342306f0f0d5ff Konstantin Komarov 2021-08-13  1347  	}
4342306f0f0d5ff Konstantin Komarov 2021-08-13  1348  
10d7c95af043b45 Konstantin Komarov 2026-02-16  1349  	if (ni->file.run_da.count) {
10d7c95af043b45 Konstantin Komarov 2026-02-16  1350  		/* Direct I/O is not compatible with delalloc. */
10d7c95af043b45 Konstantin Komarov 2026-02-16  1351  		ret = ni_allocate_da_blocks(ni);
10d7c95af043b45 Konstantin Komarov 2026-02-16  1352  		if (ret)
10d7c95af043b45 Konstantin Komarov 2026-02-16  1353  			goto out;
10d7c95af043b45 Konstantin Komarov 2026-02-16  1354  	}
10d7c95af043b45 Konstantin Komarov 2026-02-16  1355  
9245b4adb124258 Konstantin Komarov 2026-05-22  1356  	ret = iomap_dio_rw(iocb, from, &ntfs_iomap_ops, NULL,
9245b4adb124258 Konstantin Komarov 2026-05-22  1357  			   IOMAP_DIO_FORCE_WAIT, NULL, 0);
099ef9ab9203dff Konstantin Komarov 2025-12-26  1358  
099ef9ab9203dff Konstantin Komarov 2025-12-26  1359  	if (ret == -ENOTBLK) {
099ef9ab9203dff Konstantin Komarov 2025-12-26  1360  		/* Returns -ENOTBLK in case of a page invalidation failure for writes.*/
099ef9ab9203dff Konstantin Komarov 2025-12-26  1361  		/* The callers needs to fall back to buffered I/O in this case. */
099ef9ab9203dff Konstantin Komarov 2025-12-26  1362  		ret = 0;
099ef9ab9203dff Konstantin Komarov 2025-12-26  1363  	}
099ef9ab9203dff Konstantin Komarov 2025-12-26  1364  
099ef9ab9203dff Konstantin Komarov 2025-12-26  1365  	if (ret >= 0 && iov_iter_count(from)) {
ecbb433f9a8e329 Konstantin Komarov 2026-05-22  1366  		vbo = iocb->ki_pos;
099ef9ab9203dff Konstantin Komarov 2025-12-26  1367  
099ef9ab9203dff Konstantin Komarov 2025-12-26  1368  		iocb->ki_flags &= ~IOCB_DIRECT;
099ef9ab9203dff Konstantin Komarov 2025-12-26  1369  		err = iomap_file_buffered_write(iocb, from, &ntfs_iomap_ops,
099ef9ab9203dff Konstantin Komarov 2025-12-26  1370  						&ntfs_iomap_folio_ops, NULL);
099ef9ab9203dff Konstantin Komarov 2025-12-26  1371  		if (err < 0) {
099ef9ab9203dff Konstantin Komarov 2025-12-26  1372  			ret = err;
4d25a9e1d30faf3 Konstantin Komarov 2026-11-19  1373  			goto undo_di;
099ef9ab9203dff Konstantin Komarov 2025-12-26  1374  		}
099ef9ab9203dff Konstantin Komarov 2025-12-26  1375  
099ef9ab9203dff Konstantin Komarov 2025-12-26  1376  		/*
099ef9ab9203dff Konstantin Komarov 2025-12-26  1377  		* We need to ensure that the pages within the page cache for
099ef9ab9203dff Konstantin Komarov 2025-12-26  1378  		* the range covered by this I/O are written to disk and
099ef9ab9203dff Konstantin Komarov 2025-12-26  1379  		* invalidated. This is in attempt to preserve the expected
099ef9ab9203dff Konstantin Komarov 2025-12-26  1380  		* direct I/O semantics in the case we fallback to buffered I/O
099ef9ab9203dff Konstantin Komarov 2025-12-26  1381  		* to complete off the I/O request.
099ef9ab9203dff Konstantin Komarov 2025-12-26  1382  		*/
099ef9ab9203dff Konstantin Komarov 2025-12-26  1383  		ret += err;
ecbb433f9a8e329 Konstantin Komarov 2026-05-22  1384  		endbyte = vbo + err - 1;
ecbb433f9a8e329 Konstantin Komarov 2026-05-22  1385  		err = filemap_write_and_wait_range(inode->i_mapping, vbo,
099ef9ab9203dff Konstantin Komarov 2025-12-26  1386  						   endbyte);
099ef9ab9203dff Konstantin Komarov 2025-12-26  1387  		if (err) {
099ef9ab9203dff Konstantin Komarov 2025-12-26  1388  			ret = err;
4d25a9e1d30faf3 Konstantin Komarov 2026-11-19  1389  			goto undo_di;
099ef9ab9203dff Konstantin Komarov 2025-12-26  1390  		}
099ef9ab9203dff Konstantin Komarov 2025-12-26  1391  
ecbb433f9a8e329 Konstantin Komarov 2026-05-22  1392  		invalidate_mapping_pages(inode->i_mapping, vbo >> PAGE_SHIFT,
099ef9ab9203dff Konstantin Komarov 2025-12-26  1393  					 endbyte >> PAGE_SHIFT);
099ef9ab9203dff Konstantin Komarov 2025-12-26  1394  	}
099ef9ab9203dff Konstantin Komarov 2025-12-26  1395  
4d25a9e1d30faf3 Konstantin Komarov 2026-11-19  1396  undo_di:
4d25a9e1d30faf3 Konstantin Komarov 2026-11-19  1397  	if (ret < 0) {
4d25a9e1d30faf3 Konstantin Komarov 2026-11-19  1398  		/*
4d25a9e1d30faf3 Konstantin Komarov 2026-11-19  1399  		 * Undo valid size growing (xfstest 252).
4d25a9e1d30faf3 Konstantin Komarov 2026-11-19  1400  		 */
4d25a9e1d30faf3 Konstantin Komarov 2026-11-19 @1401  		ni->i_valid = iocb->ki_pos > i_valid ? iocb->ki_pos : i_valid;
4d25a9e1d30faf3 Konstantin Komarov 2026-11-19  1402  	}
099ef9ab9203dff Konstantin Komarov 2025-12-26  1403  out:
099ef9ab9203dff Konstantin Komarov 2025-12-26  1404  	inode_unlock(inode);
099ef9ab9203dff Konstantin Komarov 2025-12-26  1405  
099ef9ab9203dff Konstantin Komarov 2025-12-26  1406  	return ret;
099ef9ab9203dff Konstantin Komarov 2025-12-26  1407  }
099ef9ab9203dff Konstantin Komarov 2025-12-26  1408  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798169184;
	b=tuv2R5vkaTRXjqv3PJQbXAciCvVPJr3jwKTHKxtB2ee2cWjrTP5mzgOvp/yZSYFSNvqt
	 0hGKhGlPpjsGfp+FLpmry8MfEuMIf7yBMfBT6vVpjCdb/BU237hn4VRTKef1r5RVrVR+p
	 Eg4aQhDM9++fNQ5vIjrrRFG1+Vsq8Ejyzs+y3O4V4pxdwWt4WNPMnndsiMu1kAdycUcJk
	 3x8CNlSMtHtdNWDaaOZRm/O+6wEJUedbMM+XzPzeLbJx8cvVTZ9RJSUSO8T730cMNjYB7
	 5FgFPDgZLf1fOZ4sZGjh6V6njVGwYkDUhTNnMJn4zpWUqOR/hejplhhn6IgD65sNAdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798169184;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=6PWDh2kaEHbzQW1KYkjIO/3eixbkNoxMfYh7tvcKO8U=;
	b=l7vo1kctANw4YdXPp44LED3MMROdyXaU1on1q2ZcFlkWurx0tJzjm2aR21WB1rRiN8JU
	 qsJgB9rSESX2Kvql5//BBwC/8DEgR1Ep+5T8CqM/esPoo2SFurf2pQuem9nuiIjTACBgK
	 5vHQAsML/Zbl9S5cUEmXx8hRRqiGplQc+i6twCiAVsoaTHcjy1WZe4vw1NnVv4dXC6KIV
	 m2WV63ewEMVa3F8CunKZRtfju4xXGUuHwRoS80RvR9S5SkQAS18MuyZAKo5cvehDWi1iB
	 ORPIZ91cIYa6JIc5sFAw2HUpLs6OZNvVdHN44KRcO20ZuUNgR35aErk7Os4b+wDSlfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FnvKfv+v;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58CED606A31A
	for <oe-kbuild@lists.linux.dev>; Fri, 25 Dec 2026 03:26:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58CED606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FnvKfv+v
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798169183; x=1829705183;
  h=date:from:to:cc:subject:message-id;
  bh=6PWDh2kaEHbzQW1KYkjIO/3eixbkNoxMfYh7tvcKO8U=;
  b=FnvKfv+v9Ic453BbS+WWLZG+XYXHHyh3nfOAEj+rNGibqbT3y7pATiwo
   TJApzmqapAF1SZNtRbQyfMdqCJRsQ+0EkaSpNFlvNQ2vUVElqFcGVgqBe
   XGSapmsvMf9G8TLgyfOuZT1IKsusKFsJBErKWOvtDPYmBlzjEeJlIiyMf
   5j4vhDYERWRruOOkwIqUZlLr+9ksgTiACANkdSMLzAr13TpsOxCMfL3lJ
   6PrAb9Hz3fIph4+k3vjWW4Z0NEOeUnTOmlhrKsQPmfSiP9k7upihkBceJ
   u99IaEZ7DeDk1N+cHoHmj9dKrJ85YTjA7y8jVX2hz6MgQzltxMCE2oEJj
   w==;
X-CSE-ConnectionGUID: pxF7ZgJOQnWzKRIy0KEo1w==
X-CSE-MsgGUID: aJ/tcQ4RRW27tXPRyy0uxg==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7267635"
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="7267635"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 19:26:23 -0800
X-CSE-ConnectionGUID: D1sBmZWvTZOJ83PFcHZ1Sw==
X-CSE-MsgGUID: 8sGy+YxnQs+50NwqfA1PpA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="19736473"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa005.fm.intel.com with ESMTP; 24 Dec 2026 19:26:22 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgvwh-0000000029r-3tWE;
	Fri, 25 Dec 2026 03:26:19 +0000
Date: Fri, 25 Dec 2026 04:25:47 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [paragon-software-group-ntfs3:master 37/43]
 fs/ntfs3/file.c:1505:42: warning: 'fe_flags' may be used uninitialized in
 this function
Message-ID: <20261225042413.kh5Si9uK-lkp@intel.com>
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
:::::: Manual check reason: "likely FALSE maybe-used-uninitialized warning on old compiler"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: ntfs3@lists.linux.dev
TO: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>

tree:   https://github.com/Paragon-Software-Group/linux-ntfs3.git master
head:   3399c2334823973959d41809a8a1b1d467f75ff9
commit: bc059fdd8e3bc5fc5439cbc30ee95c5969ef1631 [37/43] fs/ntfs3: support fiemap for compressed files
:::::: branch date: 17 hours ago
:::::: commit date: 17 hours ago
config: nios2-randconfig-2200-20261225 (https://download.01.org/0day-ci/archive/20261225/20261225042413.kh5Si9uK-lkp@intel.com/config)
compiler: nios2-linux-gcc (GCC) 11.5.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261225/20261225042413.kh5Si9uK-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261225042413.kh5Si9uK-lkp@intel.com/

Note: it may well be a FALSE warning. FWIW you are at least aware of it now.
http://gcc.gnu.org/wiki/Better_Uninitialized_Warnings

All warnings (new ones prefixed by >>):

   fs/ntfs3/file.c: In function 'ntfs_fiemap':
>> fs/ntfs3/file.c:1505:42: warning: 'fe_flags' may be used uninitialized in this function [-Wmaybe-uninitialized]
    1505 |                                 fe_flags |= FIEMAP_EXTENT_ENCODED;
>> fs/ntfs3/file.c:1503:28: warning: 'lbo' may be used uninitialized in this function [-Wmaybe-uninitialized]
    1503 |                         if (lbo == COMPRESSED_LBO) {
         |                            ^


vim +/fe_flags +1505 fs/ntfs3/file.c

4342306f0f0d5f Konstantin Komarov 2021-08-13  1460  
e8b8e97f91b80f Kari Argillander   2021-08-03  1461  /*
911daf695a740d Konstantin Komarov 2024-06-26  1462   * ntfs_fiemap - inode_operations::fiemap
e8b8e97f91b80f Kari Argillander   2021-08-03  1463   */
4342306f0f0d5f Konstantin Komarov 2021-08-13  1464  int ntfs_fiemap(struct inode *inode, struct fiemap_extent_info *fieinfo,
4342306f0f0d5f Konstantin Komarov 2021-08-13  1465  		__u64 start, __u64 len)
4342306f0f0d5f Konstantin Komarov 2021-08-13  1466  {
4342306f0f0d5f Konstantin Komarov 2021-08-13  1467  	int err;
4342306f0f0d5f Konstantin Komarov 2021-08-13  1468  	struct ntfs_inode *ni = ntfs_i(inode);
4342306f0f0d5f Konstantin Komarov 2021-08-13  1469  
519b078998ce6e Konstantin Komarov 2025-06-24  1470  	/* Avoid any operation if inode is bad. */
519b078998ce6e Konstantin Komarov 2025-06-24  1471  	if (unlikely(is_bad_ni(ni)))
519b078998ce6e Konstantin Komarov 2025-06-24  1472  		return -EINVAL;
519b078998ce6e Konstantin Komarov 2025-06-24  1473  
099ef9ab9203df Konstantin Komarov 2025-12-26  1474  	if (S_ISDIR(inode->i_mode)) {
099ef9ab9203df Konstantin Komarov 2025-12-26  1475  		/* TODO: add support for dirs (ATTR_ALLOC). */
099ef9ab9203df Konstantin Komarov 2025-12-26  1476  		ntfs_inode_warn(inode,
099ef9ab9203df Konstantin Komarov 2025-12-26  1477  				"fiemap is not supported for directories");
099ef9ab9203df Konstantin Komarov 2025-12-26  1478  		return -EOPNOTSUPP;
099ef9ab9203df Konstantin Komarov 2025-12-26  1479  	}
4342306f0f0d5f Konstantin Komarov 2021-08-13  1480  
099ef9ab9203df Konstantin Komarov 2025-12-26  1481  	if (fieinfo->fi_flags & FIEMAP_FLAG_XATTR) {
099ef9ab9203df Konstantin Komarov 2025-12-26  1482  		ntfs_inode_warn(inode, "fiemap(xattr) is not supported");
099ef9ab9203df Konstantin Komarov 2025-12-26  1483  		return -EOPNOTSUPP;
099ef9ab9203df Konstantin Komarov 2025-12-26  1484  	}
4342306f0f0d5f Konstantin Komarov 2021-08-13  1485  
099ef9ab9203df Konstantin Komarov 2025-12-26  1486  	inode_lock_shared(inode);
4342306f0f0d5f Konstantin Komarov 2021-08-13  1487  
099ef9ab9203df Konstantin Komarov 2025-12-26  1488  	err = iomap_fiemap(inode, fieinfo, start, len, &ntfs_iomap_ops);
099ef9ab9203df Konstantin Komarov 2025-12-26  1489  
099ef9ab9203df Konstantin Komarov 2025-12-26  1490  	inode_unlock_shared(inode);
bc059fdd8e3bc5 Konstantin Komarov 2026-11-19  1491  
bc059fdd8e3bc5 Konstantin Komarov 2026-11-19  1492  	/*
bc059fdd8e3bc5 Konstantin Komarov 2026-11-19  1493  	 * iomap_fiemap does not process FIEMAP_EXTENT_ENCODED.
bc059fdd8e3bc5 Konstantin Komarov 2026-11-19  1494  	 * Correct extents for compressed files after iomap_fiemap.
bc059fdd8e3bc5 Konstantin Komarov 2026-11-19  1495  	 */
bc059fdd8e3bc5 Konstantin Komarov 2026-11-19  1496  	if (!err && fieinfo->fi_extents_mapped && is_compressed(ni)) {
bc059fdd8e3bc5 Konstantin Komarov 2026-11-19  1497  		u64 lbo;
bc059fdd8e3bc5 Konstantin Komarov 2026-11-19  1498  		u32 k, fe_flags;
bc059fdd8e3bc5 Konstantin Komarov 2026-11-19  1499  		struct fiemap_extent __user *fe = fieinfo->fi_extents_start;
bc059fdd8e3bc5 Konstantin Komarov 2026-11-19  1500  
bc059fdd8e3bc5 Konstantin Komarov 2026-11-19  1501  		for (k = 0; k < fieinfo->fi_extents_mapped; k++, fe++) {
bc059fdd8e3bc5 Konstantin Komarov 2026-11-19  1502  			get_user(lbo, &fe->fe_physical);
bc059fdd8e3bc5 Konstantin Komarov 2026-11-19 @1503  			if (lbo == COMPRESSED_LBO) {
bc059fdd8e3bc5 Konstantin Komarov 2026-11-19  1504  				get_user(fe_flags, &fe->fe_flags);
bc059fdd8e3bc5 Konstantin Komarov 2026-11-19 @1505  				fe_flags |= FIEMAP_EXTENT_ENCODED;
bc059fdd8e3bc5 Konstantin Komarov 2026-11-19  1506  				put_user(fe_flags, &fe->fe_flags);
bc059fdd8e3bc5 Konstantin Komarov 2026-11-19  1507  			}
bc059fdd8e3bc5 Konstantin Komarov 2026-11-19  1508  		}
bc059fdd8e3bc5 Konstantin Komarov 2026-11-19  1509  	}
bc059fdd8e3bc5 Konstantin Komarov 2026-11-19  1510  
4342306f0f0d5f Konstantin Komarov 2021-08-13  1511  	return err;
4342306f0f0d5f Konstantin Komarov 2021-08-13  1512  }
4342306f0f0d5f Konstantin Komarov 2021-08-13  1513  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

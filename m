Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798224238;
	b=GU4i8ceJ1BmHxP9T+kbV0pq8la4TGU66eCxL0tZo/HGYZfXVbM7vY4pV8snVVIQ2D4Ie
	 ySzr58hNmjhRe5Eraorc7kYl3U1JOMwFNGRyMoQL5u2PaqtBP7SGZb9XnxBPjACuzK7VW
	 46rJlaLU3OfgaMATmJXe+M6KqFn78HPKdqd12r4Pc9WaXaKl/OchBSYH4fLqhy5Nn8+iL
	 dS3lsUV/J33lUHhsL8OzhIYPICsNU+Nhw8+79SIy0tj/t/vTEOEvti5LlMmsY7GK0RMsg
	 K+AUweXJXZ4qwja/BHW2Mp+hy6QVEIgVtY5Z0i7+k6XZjpAm7O143SHOXIJe5WL9Y6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798224238;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=3k4VBUpnH4CoZK9h2I+Yvp/YceVKSwSp0nIzAUHE0l4=;
	b=r4xrwdST2xMdW7msLPM5/3Yf7PvsCmcHG3MGgWbx/uveWGxqUkD/FADrO2908buqSTfZ
	 Dcc6vYTFHqXDP+CsSle7qQ7M7YjO95B7lQ604C1NFwsSrDkY4nPdMpHkaaN776eq6RtJ0
	 d95nNZSG18M0Nd2O5eZdWBQWukT5APXvY9EjDar6D3i6kg/dxwEWnx1z4f2EBXFkh24Bg
	 TOYfecT9JYXIbEsCwHW+0YY1i1PDSklHlJV2Lik6j24rGDNEHOytoduwlu0b707e9xb5U
	 D1Qiqbxdnjb/9htLhd03tGRssQuaed78VKYejWJPYoxssBpp5ILwP7IGOi1QNjO2AGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kf4mx09+;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55349606A339
	for <oe-kbuild@lists.linux.dev>; Fri, 25 Dec 2026 18:43:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55349606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kf4mx09+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798224237; x=1829760237;
  h=date:from:to:cc:subject:message-id;
  bh=3k4VBUpnH4CoZK9h2I+Yvp/YceVKSwSp0nIzAUHE0l4=;
  b=kf4mx09+cWTw689SWZMyxZ7RREbfCZsDpQxYbTO24RAL3uEzltmdAOui
   389hveQzsZdpSQY4zzNvSjpHh8Zr5w8aEhZzujeV0WtaqvR9qYsZt+7mB
   a7NzVJO6N0kB92CQu47Y61DZMjxjznU4Z6LrU8C7JrVjJx1zwnPyblsx1
   p39MEWRmIzo0+o/2TL3kTVvPSbk+YVwFVRaZKzmgFiMD+jSFWmSxZSSDI
   EBkAFo5eEf+NnihJdSaInvE2cYQ7BkWVVosLmuCxcqgPyEbOUqqKdTmjx
   PyVBznpqHaAcnvsVue8j8emZfchdyhQVcKgA/sGBcrRTiOjBV+YjO/t63
   w==;
X-CSE-ConnectionGUID: ASC8c3f5QneNfe2UVO40/A==
X-CSE-MsgGUID: 6u44leIDRV+Wx9pmORQZVg==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7259263"
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="7259263"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 25 Dec 2026 10:43:57 -0800
X-CSE-ConnectionGUID: YirIrO+rRzatBmmNQJ/k+w==
X-CSE-MsgGUID: oDdviEzvS16wSQVWVo73+A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="19840270"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa002.jf.intel.com with ESMTP; 25 Dec 2026 10:43:55 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xhAGe-000000002YV-2ZuQ;
	Fri, 25 Dec 2026 18:43:52 +0000
Date: Fri, 25 Dec 2026 19:43:44 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: [paragon-software-group-ntfs3:master 37/43]
 fs/ntfs3/attrib.c:1212 attr_data_get_block_locked() error: we previously
 assumed 'new' could be null (see line 982)
Message-ID: <20261225193655.6jf32c37-lkp@intel.com>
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
CC: ntfs3@lists.linux.dev
TO: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>

tree:   https://github.com/Paragon-Software-Group/linux-ntfs3.git master
head:   3399c2334823973959d41809a8a1b1d467f75ff9
commit: bc059fdd8e3bc5fc5439cbc30ee95c5969ef1631 [37/43] fs/ntfs3: support fiemap for compressed files
:::::: branch date: 32 hours ago
:::::: commit date: 32 hours ago
config: m68k-randconfig-2200-20261225 (https://download.01.org/0day-ci/archive/20261225/20261225193655.6jf32c37-lkp@intel.com/config)
compiler: m68k-linux-gcc (GCC) 8.5.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261225193655.6jf32c37-lkp@intel.com/

smatch warnings:
fs/ntfs3/attrib.c:1212 attr_data_get_block_locked() error: we previously assumed 'new' could be null (see line 982)

vim +/new +1212 fs/ntfs3/attrib.c

10d7c95af043b45 Konstantin Komarov 2026-02-16   954  
10d7c95af043b45 Konstantin Komarov 2026-02-16   955  /*
10d7c95af043b45 Konstantin Komarov 2026-02-16   956   * attr_data_get_block_locked - Helper for attr_data_get_block.
10d7c95af043b45 Konstantin Komarov 2026-02-16   957   */
10d7c95af043b45 Konstantin Komarov 2026-02-16   958  int attr_data_get_block_locked(struct ntfs_inode *ni, CLST vcn, CLST clen,
10d7c95af043b45 Konstantin Komarov 2026-02-16   959  			       CLST *lcn, CLST *len, bool *new, bool zero,
10d7c95af043b45 Konstantin Komarov 2026-02-16   960  			       void **res, bool no_da)
10d7c95af043b45 Konstantin Komarov 2026-02-16   961  {
10d7c95af043b45 Konstantin Komarov 2026-02-16   962  	int err = 0;
10d7c95af043b45 Konstantin Komarov 2026-02-16   963  	struct ntfs_sb_info *sbi = ni->mi.sbi;
10d7c95af043b45 Konstantin Komarov 2026-02-16   964  	struct runs_tree *run = &ni->file.run;
10d7c95af043b45 Konstantin Komarov 2026-02-16   965  	struct runs_tree *run_da = &ni->file.run_da;
10d7c95af043b45 Konstantin Komarov 2026-02-16   966  	bool da = sbi->options->delalloc && !no_da;
10d7c95af043b45 Konstantin Komarov 2026-02-16   967  	u8 cluster_bits;
10d7c95af043b45 Konstantin Komarov 2026-02-16   968  	struct ATTRIB *attr, *attr_b;
10d7c95af043b45 Konstantin Komarov 2026-02-16   969  	struct ATTR_LIST_ENTRY *le, *le_b;
10d7c95af043b45 Konstantin Komarov 2026-02-16   970  	struct mft_inode *mi, *mi_b;
10d7c95af043b45 Konstantin Komarov 2026-02-16   971  	CLST hint, svcn, to_alloc, evcn1, next_svcn, asize, end, vcn0;
10d7c95af043b45 Konstantin Komarov 2026-02-16   972  	CLST alloc, evcn;
10d7c95af043b45 Konstantin Komarov 2026-02-16   973  	unsigned fr;
10d7c95af043b45 Konstantin Komarov 2026-02-16   974  	u64 total_size, total_size0;
10d7c95af043b45 Konstantin Komarov 2026-02-16   975  	int step;
10d7c95af043b45 Konstantin Komarov 2026-02-16   976  
10d7c95af043b45 Konstantin Komarov 2026-02-16   977  again:
ea25564bf05743d Konstantin Komarov 2026-10-08   978  	if (!run_lookup_entry_da(run, da ? run_da : NULL, vcn, lcn, len))
a8b0c9fc3a2dba0 Konstantin Komarov 2023-11-24   979  		*len = 0;
a8b0c9fc3a2dba0 Konstantin Komarov 2023-11-24   980  
a8b0c9fc3a2dba0 Konstantin Komarov 2023-11-24   981  	if (*len) {
bc059fdd8e3bc5f Konstantin Komarov 2026-11-19   982  		if (*lcn != SPARSE_LCN || !new) {
bc059fdd8e3bc5f Konstantin Komarov 2026-11-19   983  			if (!is_compressed(ni) ||
bc059fdd8e3bc5f Konstantin Komarov 2026-11-19   984  			    (run_lookup_entry_cmpr(&ni->file.run, vcn, lcn,
bc059fdd8e3bc5f Konstantin Komarov 2026-11-19   985  						   len) &&
bc059fdd8e3bc5f Konstantin Komarov 2026-11-19   986  			     *len && (*lcn != SPARSE_LCN || !new))) {
a8b0c9fc3a2dba0 Konstantin Komarov 2023-11-24   987  				goto out; /* normal way without allocation. */
bc059fdd8e3bc5f Konstantin Komarov 2026-11-19   988  			}
bc059fdd8e3bc5f Konstantin Komarov 2026-11-19   989  		}
a8b0c9fc3a2dba0 Konstantin Komarov 2023-11-24   990  		if (clen > *len)
a8b0c9fc3a2dba0 Konstantin Komarov 2023-11-24   991  			clen = *len;
a8b0c9fc3a2dba0 Konstantin Komarov 2023-11-24   992  	}
a8b0c9fc3a2dba0 Konstantin Komarov 2023-11-24   993  
10d7c95af043b45 Konstantin Komarov 2026-02-16   994  	cluster_bits = sbi->cluster_bits;
10d7c95af043b45 Konstantin Komarov 2026-02-16   995  	step = 0;
10d7c95af043b45 Konstantin Komarov 2026-02-16   996  
be71b5cba2e6485 Konstantin Komarov 2021-08-13   997  	le_b = NULL;
be310476e8868eb Konstantin Komarov 2026-07-30   998  	attr_b = ni_find_attr(ni, NULL, &le_b, ATTR_DATA, ni->file.ads.name,
be310476e8868eb Konstantin Komarov 2026-07-30   999  			      ni->file.ads.len, NULL, &mi_b);
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1000  	if (!attr_b) {
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1001  		err = -ENOENT;
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1002  		goto out;
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1003  	}
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1004  
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1005  	if (!attr_b->non_res) {
099ef9ab9203dff Konstantin Komarov 2025-12-26  1006  		u32 data_size = le32_to_cpu(attr_b->res.data_size);
456189f9c714dee Michael Bommarito  2026-07-11  1007  
456189f9c714dee Michael Bommarito  2026-07-11  1008  		/*
456189f9c714dee Michael Bommarito  2026-07-11  1009  		 * A resident attribute is copied into a single page below
456189f9c714dee Michael Bommarito  2026-07-11  1010  		 * (alloc_page() + memcpy()) and mapped as a one-page
456189f9c714dee Michael Bommarito  2026-07-11  1011  		 * IOMAP_INLINE extent by ntfs_iomap_begin().  mi_enum_attr()
456189f9c714dee Michael Bommarito  2026-07-11  1012  		 * only bounds the resident value length against the MFT record
456189f9c714dee Michael Bommarito  2026-07-11  1013  		 * size, so a corrupted volume whose records are larger than a
456189f9c714dee Michael Bommarito  2026-07-11  1014  		 * page can report data_size > PAGE_SIZE; copying that many bytes
456189f9c714dee Michael Bommarito  2026-07-11  1015  		 * would overflow the single destination page.  Reject it.
456189f9c714dee Michael Bommarito  2026-07-11  1016  		 */
456189f9c714dee Michael Bommarito  2026-07-11  1017  		if (data_size > PAGE_SIZE) {
456189f9c714dee Michael Bommarito  2026-07-11  1018  			err = -EINVAL;
456189f9c714dee Michael Bommarito  2026-07-11  1019  			goto out;
456189f9c714dee Michael Bommarito  2026-07-11  1020  		}
456189f9c714dee Michael Bommarito  2026-07-11  1021  
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1022  		*lcn = RESIDENT_LCN;
099ef9ab9203dff Konstantin Komarov 2025-12-26  1023  		*len = data_size;
be310476e8868eb Konstantin Komarov 2026-07-30  1024  		if (res) {
be310476e8868eb Konstantin Komarov 2026-07-30  1025  			*res = NULL;
be310476e8868eb Konstantin Komarov 2026-07-30  1026  			if (data_size) {
be310476e8868eb Konstantin Komarov 2026-07-30  1027  				struct page *page = alloc_page(GFP_KERNEL);
70d3855594cf6e8 Mihai Brodschi     2026-05-11  1028  				if (!page) {
099ef9ab9203dff Konstantin Komarov 2025-12-26  1029  					err = -ENOMEM;
be310476e8868eb Konstantin Komarov 2026-07-30  1030  					goto out;
be310476e8868eb Konstantin Komarov 2026-07-30  1031  				}
be310476e8868eb Konstantin Komarov 2026-07-30  1032  
70d3855594cf6e8 Mihai Brodschi     2026-05-11  1033  				*res = page_address(page);
70d3855594cf6e8 Mihai Brodschi     2026-05-11  1034  				memcpy(*res, resident_data(attr_b), data_size);
70d3855594cf6e8 Mihai Brodschi     2026-05-11  1035  			}
099ef9ab9203dff Konstantin Komarov 2025-12-26  1036  		}
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1037  		goto out;
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1038  	}
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1039  
c1e0ab3789215a3 Konstantin Komarov 2022-05-13  1040  	asize = le64_to_cpu(attr_b->nres.alloc_size) >> cluster_bits;
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1041  	if (vcn >= asize) {
910013f7c7ba9fb Konstantin Komarov 2022-10-07  1042  		if (new) {
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1043  			err = -EINVAL;
910013f7c7ba9fb Konstantin Komarov 2022-10-07  1044  		} else {
910013f7c7ba9fb Konstantin Komarov 2022-10-07  1045  			*len = 1;
c61326967728392 Konstantin Komarov 2025-12-26  1046  			*lcn = EOF_LCN;
910013f7c7ba9fb Konstantin Komarov 2022-10-07  1047  		}
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1048  		goto out;
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1049  	}
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1050  
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1051  	svcn = le64_to_cpu(attr_b->nres.svcn);
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1052  	evcn1 = le64_to_cpu(attr_b->nres.evcn) + 1;
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1053  
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1054  	attr = attr_b;
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1055  	le = le_b;
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1056  	mi = mi_b;
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1057  
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1058  	if (le_b && (vcn < svcn || evcn1 <= vcn)) {
be310476e8868eb Konstantin Komarov 2026-07-30  1059  		attr = ni_find_attr(ni, attr_b, &le, ATTR_DATA,
be310476e8868eb Konstantin Komarov 2026-07-30  1060  				    ni->file.ads.name, ni->file.ads.len, &vcn,
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1061  				    &mi);
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1062  		if (!attr) {
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1063  			err = -EINVAL;
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1064  			goto out;
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1065  		}
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1066  		svcn = le64_to_cpu(attr->nres.svcn);
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1067  		evcn1 = le64_to_cpu(attr->nres.evcn) + 1;
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1068  	}
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1069  
c380b52f6c5702c Konstantin Komarov 2022-10-07  1070  	/* Load in cache actual information. */
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1071  	err = attr_load_runs(attr, ni, run, NULL);
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1072  	if (err)
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1073  		goto out;
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1074  
69943484b95267c Konstantin Komarov 2024-06-03  1075  	/* Check for compressed frame. */
9a2d6a40b8a1a6f Konstantin Komarov 2024-07-18  1076  	err = attr_is_frame_compressed(ni, attr_b, vcn >> NTFS_LZNT_CUNIT,
e2705dd3d16d100 Konstantin Komarov 2024-10-08  1077  				       &hint, run);
69943484b95267c Konstantin Komarov 2024-06-03  1078  	if (err)
69943484b95267c Konstantin Komarov 2024-06-03  1079  		goto out;
69943484b95267c Konstantin Komarov 2024-06-03  1080  
69943484b95267c Konstantin Komarov 2024-06-03  1081  	if (hint) {
69943484b95267c Konstantin Komarov 2024-06-03  1082  		/* if frame is compressed - don't touch it. */
69943484b95267c Konstantin Komarov 2024-06-03  1083  		*lcn = COMPRESSED_LCN;
9a2d6a40b8a1a6f Konstantin Komarov 2024-07-18  1084  		/* length to the end of frame. */
9a2d6a40b8a1a6f Konstantin Komarov 2024-07-18  1085  		*len = NTFS_LZNT_CLUSTERS - (vcn & (NTFS_LZNT_CLUSTERS - 1));
9a2d6a40b8a1a6f Konstantin Komarov 2024-07-18  1086  		err = 0;
69943484b95267c Konstantin Komarov 2024-06-03  1087  		goto out;
69943484b95267c Konstantin Komarov 2024-06-03  1088  	}
69943484b95267c Konstantin Komarov 2024-06-03  1089  
c380b52f6c5702c Konstantin Komarov 2022-10-07  1090  	if (!*len) {
5569b3c5259b26e Konstantin Komarov 2026-05-22  1091  		if (run_lookup_entry_da(run, da ? run_da : NULL, vcn, lcn,
5569b3c5259b26e Konstantin Komarov 2026-05-22  1092  					len)) {
c380b52f6c5702c Konstantin Komarov 2022-10-07  1093  			if (*lcn != SPARSE_LCN || !new)
c380b52f6c5702c Konstantin Komarov 2022-10-07  1094  				goto ok; /* Slow normal way without allocation. */
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1095  
c380b52f6c5702c Konstantin Komarov 2022-10-07  1096  			if (clen > *len)
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1097  				clen = *len;
c380b52f6c5702c Konstantin Komarov 2022-10-07  1098  		} else if (!new) {
c380b52f6c5702c Konstantin Komarov 2022-10-07  1099  			/* Here we may return -ENOENT.
c380b52f6c5702c Konstantin Komarov 2022-10-07  1100  			 * In any case caller gets zero length. */
c380b52f6c5702c Konstantin Komarov 2022-10-07  1101  			goto ok;
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1102  		}
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1103  	}
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1104  
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1105  	if (!is_attr_ext(attr_b)) {
c380b52f6c5702c Konstantin Komarov 2022-10-07  1106  		/* The code below only for sparsed or compressed attributes. */
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1107  		err = -EINVAL;
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1108  		goto out;
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1109  	}
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1110  
c380b52f6c5702c Konstantin Komarov 2022-10-07  1111  	vcn0 = vcn;
c380b52f6c5702c Konstantin Komarov 2022-10-07  1112  	to_alloc = clen;
c380b52f6c5702c Konstantin Komarov 2022-10-07  1113  	fr = (sbi->record_size - le32_to_cpu(mi->mrec->used) + 8) / 3 + 1;
c380b52f6c5702c Konstantin Komarov 2022-10-07  1114  	/* Allocate frame aligned clusters.
c380b52f6c5702c Konstantin Komarov 2022-10-07  1115  	 * ntfs.sys usually uses 16 clusters per frame for sparsed or compressed.
c380b52f6c5702c Konstantin Komarov 2022-10-07  1116  	 * ntfs3 uses 1 cluster per frame for new created sparsed files. */
c380b52f6c5702c Konstantin Komarov 2022-10-07  1117  	if (attr_b->nres.c_unit) {
c380b52f6c5702c Konstantin Komarov 2022-10-07  1118  		CLST clst_per_frame = 1u << attr_b->nres.c_unit;
c380b52f6c5702c Konstantin Komarov 2022-10-07  1119  		CLST cmask = ~(clst_per_frame - 1);
c380b52f6c5702c Konstantin Komarov 2022-10-07  1120  
c380b52f6c5702c Konstantin Komarov 2022-10-07  1121  		/* Get frame aligned vcn and to_alloc. */
c380b52f6c5702c Konstantin Komarov 2022-10-07  1122  		vcn = vcn0 & cmask;
c380b52f6c5702c Konstantin Komarov 2022-10-07  1123  		to_alloc = ((vcn0 + clen + clst_per_frame - 1) & cmask) - vcn;
c380b52f6c5702c Konstantin Komarov 2022-10-07  1124  		if (fr < clst_per_frame)
c380b52f6c5702c Konstantin Komarov 2022-10-07  1125  			fr = clst_per_frame;
4ef75fe998262d1 Konstantin Komarov 2026-10-07  1126  		if (vcn != vcn0 || clen < to_alloc)
c380b52f6c5702c Konstantin Komarov 2022-10-07  1127  			zero = true;
c380b52f6c5702c Konstantin Komarov 2022-10-07  1128  
c380b52f6c5702c Konstantin Komarov 2022-10-07  1129  		/* Check if 'vcn' and 'vcn0' in different attribute segments. */
c380b52f6c5702c Konstantin Komarov 2022-10-07  1130  		if (vcn < svcn || evcn1 <= vcn) {
9a2d6a40b8a1a6f Konstantin Komarov 2024-07-18  1131  			struct ATTRIB *attr2;
9a2d6a40b8a1a6f Konstantin Komarov 2024-07-18  1132  			/* Load runs for truncated vcn. */
be310476e8868eb Konstantin Komarov 2026-07-30  1133  			attr2 = ni_find_attr(ni, attr_b, &le_b, ATTR_DATA,
be310476e8868eb Konstantin Komarov 2026-07-30  1134  					     ni->file.ads.name,
be310476e8868eb Konstantin Komarov 2026-07-30  1135  					     ni->file.ads.len, &vcn, &mi);
9a2d6a40b8a1a6f Konstantin Komarov 2024-07-18  1136  			if (!attr2) {
c380b52f6c5702c Konstantin Komarov 2022-10-07  1137  				err = -EINVAL;
c380b52f6c5702c Konstantin Komarov 2022-10-07  1138  				goto out;
c380b52f6c5702c Konstantin Komarov 2022-10-07  1139  			}
9a2d6a40b8a1a6f Konstantin Komarov 2024-07-18  1140  			evcn1 = le64_to_cpu(attr2->nres.evcn) + 1;
9a2d6a40b8a1a6f Konstantin Komarov 2024-07-18  1141  			err = attr_load_runs(attr2, ni, run, NULL);
c380b52f6c5702c Konstantin Komarov 2022-10-07  1142  			if (err)
c380b52f6c5702c Konstantin Komarov 2022-10-07  1143  				goto out;
c380b52f6c5702c Konstantin Komarov 2022-10-07  1144  		}
d7ea8495fd307b5 Deepanshu Kartikey 2026-03-19  1145  
d7ea8495fd307b5 Deepanshu Kartikey 2026-03-19  1146  		if (vcn0 < svcn || evcn1 <= vcn0) {
d7ea8495fd307b5 Deepanshu Kartikey 2026-03-19  1147  			struct ATTRIB *attr2;
d7ea8495fd307b5 Deepanshu Kartikey 2026-03-19  1148  
be310476e8868eb Konstantin Komarov 2026-07-30  1149  			attr2 = ni_find_attr(ni, attr_b, &le_b, ATTR_DATA,
be310476e8868eb Konstantin Komarov 2026-07-30  1150  					     ni->file.ads.name,
be310476e8868eb Konstantin Komarov 2026-07-30  1151  					     ni->file.ads.len, &vcn0, &mi);
d7ea8495fd307b5 Deepanshu Kartikey 2026-03-19  1152  			if (!attr2) {
d7ea8495fd307b5 Deepanshu Kartikey 2026-03-19  1153  				err = -EINVAL;
d7ea8495fd307b5 Deepanshu Kartikey 2026-03-19  1154  				goto out;
d7ea8495fd307b5 Deepanshu Kartikey 2026-03-19  1155  			}
d7ea8495fd307b5 Deepanshu Kartikey 2026-03-19  1156  			err = attr_load_runs(attr2, ni, run, NULL);
d7ea8495fd307b5 Deepanshu Kartikey 2026-03-19  1157  			if (err)
d7ea8495fd307b5 Deepanshu Kartikey 2026-03-19  1158  				goto out;
d7ea8495fd307b5 Deepanshu Kartikey 2026-03-19  1159  		}
d7ea8495fd307b5 Deepanshu Kartikey 2026-03-19  1160  
10d7c95af043b45 Konstantin Komarov 2026-02-16  1161  		da = false; /* no delalloc for compressed file. */
c380b52f6c5702c Konstantin Komarov 2022-10-07  1162  	}
c380b52f6c5702c Konstantin Komarov 2022-10-07  1163  
c380b52f6c5702c Konstantin Komarov 2022-10-07  1164  	if (vcn + to_alloc > asize)
c380b52f6c5702c Konstantin Komarov 2022-10-07  1165  		to_alloc = asize - vcn;
c380b52f6c5702c Konstantin Komarov 2022-10-07  1166  
10d7c95af043b45 Konstantin Komarov 2026-02-16  1167  	if (da) {
10d7c95af043b45 Konstantin Komarov 2026-02-16  1168  		CLST rlen1, rlen2;
10d7c95af043b45 Konstantin Komarov 2026-02-16  1169  		if (!ntfs_check_free_space(sbi, to_alloc, 0, true)) {
10d7c95af043b45 Konstantin Komarov 2026-02-16  1170  			err = ni_allocate_da_blocks_locked(ni);
10d7c95af043b45 Konstantin Komarov 2026-02-16  1171  			if (err)
10d7c95af043b45 Konstantin Komarov 2026-02-16  1172  				goto out;
10d7c95af043b45 Konstantin Komarov 2026-02-16  1173  			/* Layout of records may be changed. Start again without 'da'. */
10d7c95af043b45 Konstantin Komarov 2026-02-16  1174  			da = false;
10d7c95af043b45 Konstantin Komarov 2026-02-16  1175  			goto again;
10d7c95af043b45 Konstantin Komarov 2026-02-16  1176  		}
10d7c95af043b45 Konstantin Komarov 2026-02-16  1177  
10d7c95af043b45 Konstantin Komarov 2026-02-16  1178  		/* run_add_entry consolidates existed ranges. */
10d7c95af043b45 Konstantin Komarov 2026-02-16  1179  		rlen1 = run_len(run_da);
10d7c95af043b45 Konstantin Komarov 2026-02-16  1180  		if (!run_add_entry(run_da, vcn, SPARSE_LCN, to_alloc, false)) {
10d7c95af043b45 Konstantin Komarov 2026-02-16  1181  			err = -ENOMEM;
10d7c95af043b45 Konstantin Komarov 2026-02-16  1182  			goto out;
10d7c95af043b45 Konstantin Komarov 2026-02-16  1183  		}
10d7c95af043b45 Konstantin Komarov 2026-02-16  1184  		rlen2 = run_len(run_da);
10d7c95af043b45 Konstantin Komarov 2026-02-16  1185  
10d7c95af043b45 Konstantin Komarov 2026-02-16  1186  		/* new added delay clusters = rlen2 - rlen1. */
10d7c95af043b45 Konstantin Komarov 2026-02-16  1187  		ntfs_add_da(sbi, rlen2 - rlen1);
10d7c95af043b45 Konstantin Komarov 2026-02-16  1188  		*len = to_alloc;
10d7c95af043b45 Konstantin Komarov 2026-02-16  1189  		*lcn = DELALLOC_LCN;
10d7c95af043b45 Konstantin Komarov 2026-02-16  1190  		goto ok;
10d7c95af043b45 Konstantin Komarov 2026-02-16  1191  	}
10d7c95af043b45 Konstantin Komarov 2026-02-16  1192  
e8b8e97f91b80f0 Kari Argillander   2021-08-03  1193  	/* Get the last LCN to allocate from. */
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1194  	hint = 0;
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1195  
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1196  	if (vcn > evcn1) {
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1197  		if (!run_add_entry(run, evcn1, SPARSE_LCN, vcn - evcn1,
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1198  				   false)) {
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1199  			err = -ENOMEM;
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1200  			goto out;
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1201  		}
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1202  	} else if (vcn && !run_lookup_entry(run, vcn - 1, &hint, NULL, NULL)) {
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1203  		hint = -1;
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1204  	}
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1205  
c380b52f6c5702c Konstantin Komarov 2022-10-07  1206  	/* Allocate and zeroout new clusters. */
10d7c95af043b45 Konstantin Komarov 2026-02-16  1207  	err = attr_allocate_clusters(sbi, run, run_da, vcn, hint + 1, to_alloc,
10d7c95af043b45 Konstantin Komarov 2026-02-16  1208  				     zero ? ALLOCATE_ZERO : ALLOCATE_ONE_FR,
10d7c95af043b45 Konstantin Komarov 2026-02-16  1209  				     len, fr, lcn, len);
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1210  	if (err)
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1211  		goto out;
be71b5cba2e6485 Konstantin Komarov 2021-08-13 @1212  	*new = true;
910013f7c7ba9fb Konstantin Komarov 2022-10-07  1213  	step = 1;
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1214  
10d7c95af043b45 Konstantin Komarov 2026-02-16  1215  	end = vcn + *len;
910013f7c7ba9fb Konstantin Komarov 2022-10-07  1216  	/* Save 'total_size0' to restore if error. */
910013f7c7ba9fb Konstantin Komarov 2022-10-07  1217  	total_size0 = le64_to_cpu(attr_b->nres.total_size);
10d7c95af043b45 Konstantin Komarov 2026-02-16  1218  	total_size = total_size0 + ((u64)*len << cluster_bits);
c380b52f6c5702c Konstantin Komarov 2022-10-07  1219  
c380b52f6c5702c Konstantin Komarov 2022-10-07  1220  	if (vcn != vcn0) {
ec67e8d61eb40a4 Slawomir Stepien   2026-07-15  1221  		if (vcn0 >= end) {
ec67e8d61eb40a4 Slawomir Stepien   2026-07-15  1222  			err = -ENOSPC;
ec67e8d61eb40a4 Slawomir Stepien   2026-07-15  1223  			goto undo1;
ec67e8d61eb40a4 Slawomir Stepien   2026-07-15  1224  		}
c380b52f6c5702c Konstantin Komarov 2022-10-07  1225  		if (!run_lookup_entry(run, vcn0, lcn, len, NULL)) {
c380b52f6c5702c Konstantin Komarov 2022-10-07  1226  			err = -EINVAL;
c380b52f6c5702c Konstantin Komarov 2022-10-07  1227  			goto out;
c380b52f6c5702c Konstantin Komarov 2022-10-07  1228  		}
c380b52f6c5702c Konstantin Komarov 2022-10-07  1229  		if (*lcn == SPARSE_LCN) {
c380b52f6c5702c Konstantin Komarov 2022-10-07  1230  			/* Internal error. Should not happened. */
c380b52f6c5702c Konstantin Komarov 2022-10-07  1231  			WARN_ON(1);
c380b52f6c5702c Konstantin Komarov 2022-10-07  1232  			err = -EINVAL;
c380b52f6c5702c Konstantin Komarov 2022-10-07  1233  			goto out;
c380b52f6c5702c Konstantin Komarov 2022-10-07  1234  		}
c380b52f6c5702c Konstantin Komarov 2022-10-07  1235  		/* Check case when vcn0 + len overlaps new allocated clusters. */
c380b52f6c5702c Konstantin Komarov 2022-10-07  1236  		if (vcn0 + *len > end)
c380b52f6c5702c Konstantin Komarov 2022-10-07  1237  			*len = end - vcn0;
c380b52f6c5702c Konstantin Komarov 2022-10-07  1238  	}
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1239  
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1240  repack:
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1241  	err = mi_pack_runs(mi, attr, run, max(end, evcn1) - svcn);
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1242  	if (err)
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1243  		goto out;
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1244  
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1245  	attr_b->nres.total_size = cpu_to_le64(total_size);
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1246  	inode_set_bytes(&ni->vfs_inode, total_size);
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1247  	ni->ni_flags |= NI_FLAG_UPDATE_PARENT;
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1248  
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1249  	mi_b->dirty = true;
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1250  	mark_inode_dirty(&ni->vfs_inode);
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1251  
e8b8e97f91b80f0 Kari Argillander   2021-08-03  1252  	/* Stored [vcn : next_svcn) from [vcn : end). */
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1253  	next_svcn = le64_to_cpu(attr->nres.evcn) + 1;
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1254  
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1255  	if (end <= evcn1) {
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1256  		if (next_svcn == evcn1) {
e8b8e97f91b80f0 Kari Argillander   2021-08-03  1257  			/* Normal way. Update attribute and exit. */
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1258  			goto ok;
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1259  		}
e8b8e97f91b80f0 Kari Argillander   2021-08-03  1260  		/* Add new segment [next_svcn : evcn1 - next_svcn). */
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1261  		if (!ni->attr_list.size) {
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1262  			err = ni_create_attr_list(ni);
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1263  			if (err)
910013f7c7ba9fb Konstantin Komarov 2022-10-07  1264  				goto undo1;
e8b8e97f91b80f0 Kari Argillander   2021-08-03  1265  			/* Layout of records is changed. */
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1266  			le_b = NULL;
be310476e8868eb Konstantin Komarov 2026-07-30  1267  			attr_b = ni_find_attr(ni, NULL, &le_b, ATTR_DATA,
be310476e8868eb Konstantin Komarov 2026-07-30  1268  					      ni->file.ads.name,
be310476e8868eb Konstantin Komarov 2026-07-30  1269  					      ni->file.ads.len, NULL, &mi_b);
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1270  			if (!attr_b) {
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1271  				err = -ENOENT;
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1272  				goto out;
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1273  			}
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1274  
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1275  			attr = attr_b;
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1276  			le = le_b;
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1277  			mi = mi_b;
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1278  			goto repack;
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1279  		}
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1280  	}
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1281  
910013f7c7ba9fb Konstantin Komarov 2022-10-07  1282  	/*
910013f7c7ba9fb Konstantin Komarov 2022-10-07  1283  	 * The code below may require additional cluster (to extend attribute list)
910013f7c7ba9fb Konstantin Komarov 2022-10-07  1284  	 * and / or one MFT record
910013f7c7ba9fb Konstantin Komarov 2022-10-07  1285  	 * It is too complex to undo operations if -ENOSPC occurs deep inside
910013f7c7ba9fb Konstantin Komarov 2022-10-07  1286  	 * in 'ni_insert_nonresident'.
910013f7c7ba9fb Konstantin Komarov 2022-10-07  1287  	 * Return in advance -ENOSPC here if there are no free cluster and no free MFT.
910013f7c7ba9fb Konstantin Komarov 2022-10-07  1288  	 */
10d7c95af043b45 Konstantin Komarov 2026-02-16  1289  	if (!ntfs_check_free_space(sbi, 1, 1, false)) {
910013f7c7ba9fb Konstantin Komarov 2022-10-07  1290  		/* Undo step 1. */
910013f7c7ba9fb Konstantin Komarov 2022-10-07  1291  		err = -ENOSPC;
910013f7c7ba9fb Konstantin Komarov 2022-10-07  1292  		goto undo1;
910013f7c7ba9fb Konstantin Komarov 2022-10-07  1293  	}
910013f7c7ba9fb Konstantin Komarov 2022-10-07  1294  
910013f7c7ba9fb Konstantin Komarov 2022-10-07  1295  	step = 2;
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1296  	svcn = evcn1;
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1297  
e8b8e97f91b80f0 Kari Argillander   2021-08-03  1298  	/* Estimate next attribute. */
be310476e8868eb Konstantin Komarov 2026-07-30  1299  	attr = ni_find_attr(ni, attr, &le, ATTR_DATA, ni->file.ads.name,
be310476e8868eb Konstantin Komarov 2026-07-30  1300  			    ni->file.ads.len, &svcn, &mi);
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1301  
910013f7c7ba9fb Konstantin Komarov 2022-10-07  1302  	if (!attr) {
910013f7c7ba9fb Konstantin Komarov 2022-10-07  1303  		/* Insert new attribute segment. */
910013f7c7ba9fb Konstantin Komarov 2022-10-07  1304  		goto ins_ext;
910013f7c7ba9fb Konstantin Komarov 2022-10-07  1305  	}
910013f7c7ba9fb Konstantin Komarov 2022-10-07  1306  
910013f7c7ba9fb Konstantin Komarov 2022-10-07  1307  	/* Try to update existed attribute segment. */
910013f7c7ba9fb Konstantin Komarov 2022-10-07  1308  	alloc = bytes_to_cluster(sbi, le64_to_cpu(attr_b->nres.alloc_size));
910013f7c7ba9fb Konstantin Komarov 2022-10-07  1309  	evcn = le64_to_cpu(attr->nres.evcn);
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1310  
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1311  	if (end < next_svcn)
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1312  		end = next_svcn;
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1313  	while (end > evcn) {
e8b8e97f91b80f0 Kari Argillander   2021-08-03  1314  		/* Remove segment [svcn : evcn). */
78ab59fee07f224 Konstantin Komarov 2021-08-31  1315  		mi_remove_attr(NULL, mi, attr);
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1316  
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1317  		if (!al_remove_le(ni, le)) {
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1318  			err = -EINVAL;
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1319  			goto out;
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1320  		}
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1321  
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1322  		if (evcn + 1 >= alloc) {
e8b8e97f91b80f0 Kari Argillander   2021-08-03  1323  			/* Last attribute segment. */
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1324  			evcn1 = evcn + 1;
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1325  			goto ins_ext;
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1326  		}
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1327  
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1328  		if (ni_load_mi(ni, le, &mi)) {
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1329  			attr = NULL;
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1330  			goto out;
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1331  		}
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1332  
be310476e8868eb Konstantin Komarov 2026-07-30  1333  		attr = mi_find_attr(ni, mi, NULL, ATTR_DATA, ni->file.ads.name,
be310476e8868eb Konstantin Komarov 2026-07-30  1334  				    ni->file.ads.len, &le->id);
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1335  		if (!attr) {
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1336  			err = -EINVAL;
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1337  			goto out;
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1338  		}
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1339  		svcn = le64_to_cpu(attr->nres.svcn);
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1340  		evcn = le64_to_cpu(attr->nres.evcn);
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1341  	}
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1342  
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1343  	if (end < svcn)
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1344  		end = svcn;
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1345  
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1346  	err = attr_load_runs(attr, ni, run, &end);
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1347  	if (err)
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1348  		goto out;
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1349  
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1350  	evcn1 = evcn + 1;
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1351  	attr->nres.svcn = cpu_to_le64(next_svcn);
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1352  	err = mi_pack_runs(mi, attr, run, evcn1 - next_svcn);
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1353  	if (err)
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1354  		goto out;
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1355  
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1356  	le->vcn = cpu_to_le64(next_svcn);
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1357  	ni->attr_list.dirty = true;
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1358  	mi->dirty = true;
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1359  	next_svcn = le64_to_cpu(attr->nres.evcn) + 1;
910013f7c7ba9fb Konstantin Komarov 2022-10-07  1360  
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1361  ins_ext:
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1362  	if (evcn1 > next_svcn) {
be310476e8868eb Konstantin Komarov 2026-07-30  1363  		err = ni_insert_nonresident(ni, ATTR_DATA, ni->file.ads.name,
be310476e8868eb Konstantin Komarov 2026-07-30  1364  					    ni->file.ads.len, run, next_svcn,
be310476e8868eb Konstantin Komarov 2026-07-30  1365  					    evcn1 - next_svcn, attr_b->flags,
be310476e8868eb Konstantin Komarov 2026-07-30  1366  					    &attr, &mi, NULL);
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1367  		if (err)
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1368  			goto out;
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1369  	}
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1370  ok:
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1371  	run_truncate_around(run, vcn);
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1372  out:
910013f7c7ba9fb Konstantin Komarov 2022-10-07  1373  	if (err && step > 1) {
910013f7c7ba9fb Konstantin Komarov 2022-10-07  1374  		/* Too complex to restore. */
910013f7c7ba9fb Konstantin Komarov 2022-10-07  1375  		_ntfs_bad_inode(&ni->vfs_inode);
910013f7c7ba9fb Konstantin Komarov 2022-10-07  1376  	}
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1377  
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1378  	return err;
910013f7c7ba9fb Konstantin Komarov 2022-10-07  1379  
910013f7c7ba9fb Konstantin Komarov 2022-10-07  1380  undo1:
910013f7c7ba9fb Konstantin Komarov 2022-10-07  1381  	/* Undo step1. */
910013f7c7ba9fb Konstantin Komarov 2022-10-07  1382  	attr_b->nres.total_size = cpu_to_le64(total_size0);
910013f7c7ba9fb Konstantin Komarov 2022-10-07  1383  	inode_set_bytes(&ni->vfs_inode, total_size0);
910013f7c7ba9fb Konstantin Komarov 2022-10-07  1384  
10d7c95af043b45 Konstantin Komarov 2026-02-16  1385  	if (run_deallocate_ex(sbi, run, vcn, *len, NULL, false, run_da) ||
10d7c95af043b45 Konstantin Komarov 2026-02-16  1386  	    !run_add_entry(run, vcn, SPARSE_LCN, *len, false) ||
910013f7c7ba9fb Konstantin Komarov 2022-10-07  1387  	    mi_pack_runs(mi, attr, run, max(end, evcn1) - svcn)) {
910013f7c7ba9fb Konstantin Komarov 2022-10-07  1388  		_ntfs_bad_inode(&ni->vfs_inode);
910013f7c7ba9fb Konstantin Komarov 2022-10-07  1389  	}
910013f7c7ba9fb Konstantin Komarov 2022-10-07  1390  	goto out;
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1391  }
be71b5cba2e6485 Konstantin Komarov 2021-08-13  1392  

:::::: The code at line 1212 was first introduced by commit
:::::: be71b5cba2e6485e8959da7a9f9a44461a1bb074 fs/ntfs3: Add attrib operations

:::::: TO: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
:::::: CC: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

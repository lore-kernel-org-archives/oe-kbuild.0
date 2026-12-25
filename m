Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798221177;
	b=0SUKTrsw9Bpho/hW4/BoKgS1oGxCPwSP9hk8empvvUHXRGVw8qvqgqj8EXMQv+Biurwt
	 fbG3HRHanjBHIMgRqKxXD4I+GyjKkZAGXiMrfubXMfZ6c8e/dDaF1ek/OSZe35tygXg0H
	 cCG9yy+sPtwP748/EkwxaaYCzzYsRCFwfwPZVF7tepEp3mDbmkPAE5wkhOG0gOpyLDvxy
	 oAqdfBOurxhjU/kizypUFLd7sFpB9Zu9gIzFjgGVMbog6ZycPFkm+LgFrIfQvH+BBQ6bF
	 Al1gio0SGFLMzS5KJmxNC35+6wqAj/iwrx3XmE9e8aPRedk7FjRXvfZzoX9HHphCNzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798221177;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=9uumBIqMAervUkRHeK66XNgSPE3ER+5wBke73k4Agw0=;
	b=nrCh+W6uI7G2rzW+XAl2y24X+96KXpCgNlwwRFNgGgLfgHEmLGScnPv+yvHrvECXDlAM
	 35D83kQPnhMzg//HyiQFSxp0g199lUCy6X/cazeYuhwJmKi9zob1WGXhC+h/VZfTIII5o
	 umZk0Sq0uvdt7wSmQTjY8MRaucJBZ6kZyGjmv6+2JjODUytnUKa6s1oAx83qtL1QrqYEV
	 7P8ZdEXUWPVkvMnCbfI5XjcydDaOfZH3qkDdXcrsF8WWKTrVm607wBSPhXNajbuIkyYoj
	 dX2eQdxW+rLu2h82snmRpK3sSPO5zY54nDbfbkWI3bzpe4gb4+jLZ0i1tomks/8mUCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="mh+k/kPg";
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 041FC606A31A
	for <oe-kbuild@lists.linux.dev>; Fri, 25 Dec 2026 17:52:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 041FC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mh+k/kPg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798221176; x=1829757176;
  h=date:from:to:cc:subject:message-id;
  bh=9uumBIqMAervUkRHeK66XNgSPE3ER+5wBke73k4Agw0=;
  b=mh+k/kPgCgzwkLQMFRuVDZaWemRvs6eWaag9XLLihSKB/l8CRqKFB4oj
   zHnNPzBzS8ht79oYTXrIyc8HevnHCDI+zMXDt0mfZSonyYIyHxL5WJXEC
   a6kkkMT9G9e7suGNwmjXCPbKMzhmJxAft7DrKpVIaYYrPk85iZesoT5xq
   VP2XrZT2JjL2NmdGiHDB1NoWno85F853/+19DkM9lUmrONnlYfz14pk68
   Nt7piV9Fq9jQ9c+qGQeL88m0YDEV5FU6hiB5QvCJeI+CTxFUcjqAjQKya
   Q/KulH+Kg4MxaHPazA1h15N1nYvUaX2E13GeZNQx1Z0N8auSj8saIM6xM
   Q==;
X-CSE-ConnectionGUID: 2iz2yt78Sjewpuvex+thBQ==
X-CSE-MsgGUID: uTv4EatKSpWriP/Ca/FYHw==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7352438"
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="7352438"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 25 Dec 2026 09:52:55 -0800
X-CSE-ConnectionGUID: RARrWwceTe+ikJ3EDU4M2Q==
X-CSE-MsgGUID: 3RiPAEsURjiuFmLXKaqQxg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="21409502"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 25 Dec 2026 09:52:53 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xh9TH-000000002XL-2PPC;
	Fri, 25 Dec 2026 17:52:51 +0000
Date: Fri, 25 Dec 2026 18:51:56 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: [linkinjeon-ntfs:ntfs-next 10/11] fs/ntfs/index.c:1065
 ntfs_index_lookup() warn: variable dereferenced before check 'icx->actx' (see
 line 939)
Message-ID: <20261225184937.Y5xPK9Ai-lkp@intel.com>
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
TO: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
CC: Namjae Jeon <linkinjeon@kernel.org>
CC: Baolin Liu <liubaolin@kylinos.cn>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/linkinjeon/ntfs.git ntfs-next
head:   2e776dbff0f60554ee49924e7b1937578d0b31a9
commit: d1245691d9dbf6e3c596f67a4c47f1800d0af0af [10/11] ntfs: validate collation rule of view indexes
:::::: branch date: 13 hours ago
:::::: commit date: 16 hours ago
config: sparc64-randconfig-2200-20261225 (https://download.01.org/0day-ci/archive/20261225/20261225184937.Y5xPK9Ai-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 68037a5bb333d0ecb0f62b846df2a4e34bf10160)
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261225184937.Y5xPK9Ai-lkp@intel.com/

smatch warnings:
fs/ntfs/index.c:1065 ntfs_index_lookup() warn: variable dereferenced before check 'icx->actx' (see line 939)

vim +1065 fs/ntfs/index.c

0a8ac0c1fa0b99 Namjae Jeon  2026-02-13   884  
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13   885  /*
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13   886   * ntfs_index_lookup - find a key in an index and return its index entry
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13   887   * @key:	key for which to search in the index
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13   888   * @key_len:	length of @key in bytes
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13   889   * @icx:	context describing the index and the returned entry
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13   890   *
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13   891   * Before calling ntfs_index_lookup(), @icx must have been obtained from a
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13   892   * call to ntfs_index_ctx_get().
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13   893   *
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13   894   * Look for the @key in the index specified by the index lookup context @icx.
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13   895   * ntfs_index_lookup() walks the contents of the index looking for the @key.
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13   896   *
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13   897   * If the @key is found in the index, 0 is returned and @icx is setup to
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13   898   * describe the index entry containing the matching @key.  @icx->entry is the
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13   899   * index entry and @icx->data and @icx->data_len are the index entry data and
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13   900   * its length in bytes, respectively.
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13   901   *
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13   902   * If the @key is not found in the index, -ENOENT is returned and
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13   903   * @icx is setup to describe the index entry whose key collates immediately
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13   904   * after the search @key, i.e. this is the position in the index at which
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13   905   * an index entry with a key of @key would need to be inserted.
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13   906   *
9365c4a1357e2a Namjae Jeon  2026-10-13   907   * If the index cannot be searched, a negative error code other than -ENOENT
9365c4a1357e2a Namjae Jeon  2026-10-13   908   * is returned and @icx does not describe a valid index entry.
9365c4a1357e2a Namjae Jeon  2026-10-13   909   *
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13   910   * When finished with the entry and its data, call ntfs_index_ctx_put() to free
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13   911   * the context and other associated resources.
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13   912   *
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13   913   * If the index entry was modified, call ntfs_index_entry_mark_dirty() before
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13   914   * the call to ntfs_index_ctx_put() to ensure that the changes are written
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13   915   * to disk.
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13   916   */
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13   917  int ntfs_index_lookup(const void *key, const u32 key_len, struct ntfs_index_context *icx)
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13   918  {
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13   919  	s64 old_vcn, vcn;
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13   920  	struct ntfs_inode *ni = icx->idx_ni;
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13   921  	struct super_block *sb = ni->vol->sb;
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13   922  	struct index_root *ir;
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13   923  	struct index_entry *ie;
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13   924  	struct index_block *ib = NULL;
d1245691d9dbf6 Ruofan Zhu   2026-12-24   925  	struct attr_record *a;
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13   926  	int err = 0;
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13   927  
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13   928  	ntfs_debug("Entering\n");
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13   929  
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13   930  	if (!key) {
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13   931  		ntfs_error(sb, "key: %p  key_len: %d", key, key_len);
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13   932  		return -EINVAL;
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13   933  	}
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13   934  
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13   935  	ir = ntfs_ir_lookup(ni, icx->name, icx->name_len, &icx->actx);
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13   936  	if (!ir)
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13   937  		return -EIO;
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13   938  
d1245691d9dbf6 Ruofan Zhu   2026-12-24  @939  	a = icx->actx->attr;
d1245691d9dbf6 Ruofan Zhu   2026-12-24   940  	if (ntfs_index_root_inconsistent(ni->vol, a, ir, ni->mft_no)) {
d1245691d9dbf6 Ruofan Zhu   2026-12-24   941  		err = -EIO;
d1245691d9dbf6 Ruofan Zhu   2026-12-24   942  		ntfs_error(sb, "Index root in inode %llu is corrupt.",
d1245691d9dbf6 Ruofan Zhu   2026-12-24   943  			   (unsigned long long)ni->mft_no);
d1245691d9dbf6 Ruofan Zhu   2026-12-24   944  		goto err_out;
d1245691d9dbf6 Ruofan Zhu   2026-12-24   945  	}
d1245691d9dbf6 Ruofan Zhu   2026-12-24   946  
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13   947  	icx->block_size = le32_to_cpu(ir->index_block_size);
d1245691d9dbf6 Ruofan Zhu   2026-12-24   948  	if (!is_power_of_2(icx->block_size) ||
d1245691d9dbf6 Ruofan Zhu   2026-12-24   949  	    icx->block_size > PAGE_SIZE) {
d1245691d9dbf6 Ruofan Zhu   2026-12-24   950  		err = -EOPNOTSUPP;
d1245691d9dbf6 Ruofan Zhu   2026-12-24   951  		ntfs_error(sb, "Invalid index block size (%u) in inode %llu.",
d1245691d9dbf6 Ruofan Zhu   2026-12-24   952  			   icx->block_size,
d1245691d9dbf6 Ruofan Zhu   2026-12-24   953  			   (unsigned long long)ni->mft_no);
d1245691d9dbf6 Ruofan Zhu   2026-12-24   954  		goto err_out;
d1245691d9dbf6 Ruofan Zhu   2026-12-24   955  	}
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13   956  	if (icx->block_size < NTFS_BLOCK_SIZE) {
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13   957  		err = -EINVAL;
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13   958  		ntfs_error(sb,
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13   959  			"Index block size (%d) is smaller than the sector size (%d)",
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13   960  			icx->block_size, NTFS_BLOCK_SIZE);
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13   961  		goto err_out;
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13   962  	}
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13   963  
d1245691d9dbf6 Ruofan Zhu   2026-12-24   964  	if (icx->name_len == 4 &&
d1245691d9dbf6 Ruofan Zhu   2026-12-24   965  	    !memcmp(icx->name, I30, 4 * sizeof(__le16)) &&
d1245691d9dbf6 Ruofan Zhu   2026-12-24   966  	    (ir->type != AT_FILE_NAME ||
d1245691d9dbf6 Ruofan Zhu   2026-12-24   967  	     ir->collation_rule != COLLATION_FILE_NAME)) {
d1245691d9dbf6 Ruofan Zhu   2026-12-24   968  		err = -EIO;
d1245691d9dbf6 Ruofan Zhu   2026-12-24   969  		ntfs_error(sb, "Invalid $I30 index root in inode %llu.",
d1245691d9dbf6 Ruofan Zhu   2026-12-24   970  			   (unsigned long long)ni->mft_no);
d1245691d9dbf6 Ruofan Zhu   2026-12-24   971  		goto err_out;
d1245691d9dbf6 Ruofan Zhu   2026-12-24   972  	}
d1245691d9dbf6 Ruofan Zhu   2026-12-24   973  	if (icx->name_len == 2 &&
d1245691d9dbf6 Ruofan Zhu   2026-12-24   974  	    (!memcmp(icx->name, reparse_index_name, 2 * sizeof(__le16)) ||
d1245691d9dbf6 Ruofan Zhu   2026-12-24   975  	     !memcmp(icx->name, objid_index_name, 2 * sizeof(__le16))) &&
d1245691d9dbf6 Ruofan Zhu   2026-12-24   976  	    (ir->type || ir->collation_rule != COLLATION_NTOFS_ULONGS)) {
d1245691d9dbf6 Ruofan Zhu   2026-12-24   977  		err = -EIO;
d1245691d9dbf6 Ruofan Zhu   2026-12-24   978  		ntfs_error(sb, "Invalid view index root in inode %llu.",
d1245691d9dbf6 Ruofan Zhu   2026-12-24   979  			   (unsigned long long)ni->mft_no);
d1245691d9dbf6 Ruofan Zhu   2026-12-24   980  		goto err_out;
d1245691d9dbf6 Ruofan Zhu   2026-12-24   981  	}
d1245691d9dbf6 Ruofan Zhu   2026-12-24   982  
d1245691d9dbf6 Ruofan Zhu   2026-12-24   983  	if (ntfs_index_entries_inconsistent(ni->vol, &ir->index,
d1245691d9dbf6 Ruofan Zhu   2026-12-24   984  					    icx->block_size,
d1245691d9dbf6 Ruofan Zhu   2026-12-24   985  					    ir->collation_rule,
d1245691d9dbf6 Ruofan Zhu   2026-12-24   986  					    ni->mft_no)) {
d1245691d9dbf6 Ruofan Zhu   2026-12-24   987  		err = -EIO;
d1245691d9dbf6 Ruofan Zhu   2026-12-24   988  		ntfs_error(sb, "Index entries in inode %llu are corrupt.",
d1245691d9dbf6 Ruofan Zhu   2026-12-24   989  			   (unsigned long long)ni->mft_no);
d1245691d9dbf6 Ruofan Zhu   2026-12-24   990  		goto err_out;
d1245691d9dbf6 Ruofan Zhu   2026-12-24   991  	}
d1245691d9dbf6 Ruofan Zhu   2026-12-24   992  
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13   993  	if (ni->vol->cluster_size <= icx->block_size)
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13   994  		icx->vcn_size_bits = ni->vol->cluster_size_bits;
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13   995  	else
15b7bc4067bf07 Hyunchul Lee 2026-09-18   996  		icx->vcn_size_bits = NTFS_BLOCK_SIZE_BITS;
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13   997  
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13   998  	icx->cr = ir->collation_rule;
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13   999  	if (!ntfs_is_collation_rule_supported(icx->cr)) {
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13  1000  		err = -EOPNOTSUPP;
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13  1001  		ntfs_error(sb, "Unknown collation rule 0x%x",
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13  1002  				(unsigned int)le32_to_cpu(icx->cr));
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13  1003  		goto err_out;
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13  1004  	}
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13  1005  
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13  1006  	old_vcn = VCN_INDEX_ROOT_PARENT;
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13  1007  	err = ntfs_ie_lookup(key, key_len, icx, &ir->index, &vcn, &ie);
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13  1008  	if (err == -ERANGE || err == -EINVAL)
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13  1009  		goto err_out;
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13  1010  
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13  1011  	icx->ir = ir;
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13  1012  	if (err != -EAGAIN) {
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13  1013  		icx->is_in_root = true;
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13  1014  		icx->parent_vcn[icx->pindex] = old_vcn;
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13  1015  		goto done;
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13  1016  	}
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13  1017  
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13  1018  	/* Child node present, descend into it. */
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13  1019  	icx->ia_ni = ntfs_ia_open(icx, ni);
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13  1020  	if (!icx->ia_ni) {
9365c4a1357e2a Namjae Jeon  2026-10-13  1021  		err = -EIO;
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13  1022  		goto err_out;
1e9ea7e04472d4 Namjae Jeon  2025-12-30  1023  	}
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13  1024  
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13  1025  	ib = kvzalloc(icx->block_size, GFP_NOFS);
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13  1026  	if (!ib) {
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13  1027  		err = -ENOMEM;
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13  1028  		goto err_out;
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13  1029  	}
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13  1030  
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13  1031  descend_into_child_node:
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13  1032  	icx->parent_vcn[icx->pindex] = old_vcn;
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13  1033  	if (ntfs_icx_parent_inc(icx)) {
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13  1034  		err = -EIO;
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13  1035  		goto err_out;
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13  1036  	}
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13  1037  	old_vcn = vcn;
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13  1038  
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13  1039  	ntfs_debug("Descend into node with s64 %lld.\n", vcn);
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13  1040  
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13  1041  	if (ntfs_ib_read(icx, vcn, ib)) {
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13  1042  		err = -EIO;
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13  1043  		goto err_out;
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13  1044  	}
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13  1045  	err = ntfs_ie_lookup(key, key_len, icx, &ib->index, &vcn, &ie);
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13  1046  	if (err != -EAGAIN) {
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13  1047  		if (err == -EINVAL || err == -ERANGE)
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13  1048  			goto err_out;
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13  1049  
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13  1050  		icx->is_in_root = false;
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13  1051  		icx->ib = ib;
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13  1052  		icx->parent_vcn[icx->pindex] = vcn;
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13  1053  		goto done;
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13  1054  	}
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13  1055  
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13  1056  	if ((ib->index.flags & NODE_MASK) == LEAF_NODE) {
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13  1057  		ntfs_error(icx->idx_ni->vol->sb,
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13  1058  			"Index entry with child node found in a leaf node in inode 0x%llx.\n",
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13  1059  			(unsigned long long)ni->mft_no);
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13  1060  		goto err_out;
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13  1061  	}
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13  1062  
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13  1063  	goto descend_into_child_node;
1e9ea7e04472d4 Namjae Jeon  2025-12-30  1064  err_out:
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13 @1065  	if (icx->actx) {
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13  1066  		ntfs_attr_put_search_ctx(icx->actx);
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13  1067  		icx->actx = NULL;
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13  1068  	}
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13  1069  	kvfree(ib);
1e9ea7e04472d4 Namjae Jeon  2025-12-30  1070  	if (!err)
1e9ea7e04472d4 Namjae Jeon  2025-12-30  1071  		err = -EIO;
1e9ea7e04472d4 Namjae Jeon  2025-12-30  1072  	return err;
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13  1073  done:
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13  1074  	icx->entry = ie;
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13  1075  	icx->data = (u8 *)ie + offsetof(struct index_entry, key);
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13  1076  	icx->data_len = le16_to_cpu(ie->key_length);
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13  1077  	ntfs_debug("Done.\n");
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13  1078  	return err;
0a8ac0c1fa0b99 Namjae Jeon  2026-02-13  1079  

:::::: The code at line 1065 was first introduced by commit
:::::: 0a8ac0c1fa0b99a5b29002bc7f232ed7eafddef0 ntfs: update directory operations

:::::: TO: Namjae Jeon <linkinjeon@kernel.org>
:::::: CC: Namjae Jeon <linkinjeon@kernel.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

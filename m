Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796325476;
	b=NdnYykFx8yqUh2PVUwkP6LM3DKhM/cnpfJW80mTd+rh2ugjNUnPp7RV0iwt0r+pB6/vi
	 9d1IcwMrn7edska53amwffqm4p/4c8l8oqfadJj+gkuIyYqe1YN6bMcy2QZD4YVNtpcTm
	 UjZ+2xUH/C8ygzJF46NQ/Sz3gbjBHKQwi0jluPbGlua4QfmWf0GfKbFbn0H+feEAns7Mg
	 xuXSYYLlqmfpZSrCL7mUS6OCfFBpbN3A2U/Vml2xCVgEygHYlzS3prg+KjgyqzNStDXOQ
	 nHpl9sc29wb80V3BMiBEi3RFv4HQt3vbjnoUwm3vO0pExnL/1UhRJYFIU0W787KH9eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796325476;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=eGPno2ejRB8bZWa3H9m5juUXoPK5CSymmbGgWJazL0A=;
	b=sRsRxEIS+E2MkVjyVqIIfXZ9219wPbxmrwGuXLtTHO/LhOYBa5EtQeWWqBG3AkbqYDeU
	 EmTehdgxbGLjMCA0DjOCdlEDpN6BE6NvqQa8u640yY2Fcy9+l09wOXEH2Dz4LZ2RxfKPH
	 hPnkeU/V2hwG6fo0c/uJn0J2vH8qCpVyywjuxM0sgrQtgG4lNo6GPPSYRpABq3dfHwEMm
	 mgmzPPkuogDZMleLhhpZCuu+9a7PkdbpNr8+JPalaSspKoJd6SjdxEqdlUAXS1Xy7UouK
	 4nlouhi6Z3SRnxlRCWGvx1BE5aEnf4tQBbSXYR+GLY0xsdcQ5NU4GaZ1N4kxjtme+1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nlBgv6QR;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96482606A32F
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 19:17:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96482606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nlBgv6QR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796325476; x=1827861476;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=eGPno2ejRB8bZWa3H9m5juUXoPK5CSymmbGgWJazL0A=;
  b=nlBgv6QRDVrPMrh/AoG1F3Cg/TSyo067qJVzduKtciI3F5BqNwYfNkZf
   4KExRKlS7yJHDCBToyNGQPWngrwVErN6fgZWyre9hvLL7oXha1bZF2JIP
   3AHcJlOtQkgM1VJAuobTuyzN6iqm/rcsW3P1kEVSRDH7Ss0VsOJwNjSIx
   jgocQiWIBMWyIezZx9VogMVbjiBLi5F1kcy/HaenRnhnJpFNMw+WjuBGE
   f4iYg+D+9AI9iVWyoniV14bVZoR0y7FEJA5QOr2hAq4N2iTJTf65a3hSo
   /Uxk9oY8AQI7VHXkrMrwlR+m1ZoPM6KsrYZ1yVX2yt7Fq6s5txHzgEh5s
   Q==;
X-CSE-ConnectionGUID: MAW7TdNeQ4W4wLqHwVy4Ew==
X-CSE-MsgGUID: jOc8L7DiSmK6pOziwUhKBQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5379125"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5379125"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 11:17:55 -0800
X-CSE-ConnectionGUID: 2eKVAcH1S4uAeHuulPb+8w==
X-CSE-MsgGUID: OyW9q6YYTb6AYf4So+pg4A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14130970"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa002.fm.intel.com with ESMTP; 03 Dec 2026 11:17:54 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZCJT-00000001iTv-2feO;
	Thu, 03 Dec 2026 19:17:51 +0000
Date: Fri, 4 Dec 2026 03:17:34 +0800
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v3] ext4: fix NULL s_encoding after runtime tune_sb
 enables casefold
Message-ID: <20261204030613.NQK4rjzR-lkp@intel.com>
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

:::::: 
:::::: Manual check reason: "too many reports for this commit"
:::::: 

BCC: lkp@intel.com
CC: llvm@lists.linux.dev
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <tencent_F27193C546272ADCA5A46D593AE4139ABE09@qq.com>
References: <tencent_F27193C546272ADCA5A46D593AE4139ABE09@qq.com>
TO: Shuai Liu <847807867@qq.com>
TO: linux-ext4@vger.kernel.org
CC: tytso@mit.edu
CC: jack@suse.cz
CC: adilger.kernel@dilger.ca
CC: libaokun@linux.alibaba.com
CC: ojaswin@linux.ibm.com
CC: ritesh.list@gmail.com
CC: yi.zhang@huawei.com
CC: djwong@kernel.org
CC: zhaimingbing@cmss.chinamobile.com
CC: linux-fsdevel@vger.kernel.org
CC: linux-kernel@vger.kernel.org
CC: syzbot+68178aa1e39c8606392e@syzkaller.appspotmail.com
CC: Shuai Liu <847807867@qq.com>

Hi Shuai,

kernel test robot noticed the following build errors:

[auto build test ERROR on tytso-ext4/dev]
[also build test ERROR on linus/master v7.4-rc5 next-20261202]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Shuai-Liu/ext4-fix-NULL-s_encoding-after-runtime-tune_sb-enables-casefold/20261203-093038
base:   https://git.kernel.org/pub/scm/linux/kernel/git/tytso/ext4.git dev
patch link:    https://lore.kernel.org/r/tencent_F27193C546272ADCA5A46D593AE4139ABE09%40qq.com
patch subject: [PATCH v3] ext4: fix NULL s_encoding after runtime tune_sb enables casefold
:::::: branch date: 18 hours ago
:::::: commit date: 18 hours ago
config: riscv-randconfig-1001-20261203 (https://download.01.org/0day-ci/archive/20261204/20261204030613.NQK4rjzR-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 63b30c97f6082ebf34b31bdd81bb50df7672b67b)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204030613.NQK4rjzR-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261204030613.NQK4rjzR-lkp@intel.com/

All errors (new ones prefixed by >>):

>> fs/ext4/ioctl.c:1566:42: error: no member named 's_encoding' in 'struct super_block'
    1566 |         if (enabling_casefold && !READ_ONCE(sb->s_encoding)) {
         |                                             ~~  ^
>> fs/ext4/ioctl.c:1566:42: error: no member named 's_encoding' in 'struct super_block'
    1566 |         if (enabling_casefold && !READ_ONCE(sb->s_encoding)) {
         |                                             ~~  ^
>> fs/ext4/ioctl.c:1566:42: error: no member named 's_encoding' in 'struct super_block'
    1566 |         if (enabling_casefold && !READ_ONCE(sb->s_encoding)) {
         |                                             ~~  ^
>> fs/ext4/ioctl.c:1566:42: error: no member named 's_encoding' in 'struct super_block'
    1566 |         if (enabling_casefold && !READ_ONCE(sb->s_encoding)) {
         |                                             ~~  ^
>> fs/ext4/ioctl.c:1566:42: error: no member named 's_encoding' in 'struct super_block'
    1566 |         if (enabling_casefold && !READ_ONCE(sb->s_encoding)) {
         |                                             ~~  ^
>> fs/ext4/ioctl.c:1566:42: error: no member named 's_encoding' in 'struct super_block'
    1566 |         if (enabling_casefold && !READ_ONCE(sb->s_encoding)) {
         |                                             ~~  ^
>> fs/ext4/ioctl.c:1566:42: error: no member named 's_encoding' in 'struct super_block'
    1566 |         if (enabling_casefold && !READ_ONCE(sb->s_encoding)) {
         |                                             ~~  ^
   7 errors generated.


vim +1566 fs/ext4/ioctl.c

6fa4f16326dba7c Theodore Ts'o 2026-11-11  1536  
6fa4f16326dba7c Theodore Ts'o 2026-11-11  1537  static int ext4_ioctl_set_tune_sb(struct file *filp,
6fa4f16326dba7c Theodore Ts'o 2026-11-11  1538  				  struct ext4_tune_sb_params __user *in)
6fa4f16326dba7c Theodore Ts'o 2026-11-11  1539  {
6fa4f16326dba7c Theodore Ts'o 2026-11-11  1540  	struct ext4_tune_sb_params params;
6fa4f16326dba7c Theodore Ts'o 2026-11-11  1541  	struct super_block *sb = file_inode(filp)->i_sb;
6fa4f16326dba7c Theodore Ts'o 2026-11-11  1542  	struct ext4_sb_info *sbi = EXT4_SB(sb);
6fa4f16326dba7c Theodore Ts'o 2026-11-11  1543  	int ret;
69e91de2775f357 Shuai Liu     2026-12-03  1544  	bool enabling_casefold;
6fa4f16326dba7c Theodore Ts'o 2026-11-11  1545  
6fa4f16326dba7c Theodore Ts'o 2026-11-11  1546  	if (!capable(CAP_SYS_ADMIN))
6fa4f16326dba7c Theodore Ts'o 2026-11-11  1547  		return -EPERM;
6fa4f16326dba7c Theodore Ts'o 2026-11-11  1548  
6fa4f16326dba7c Theodore Ts'o 2026-11-11  1549  	if (copy_from_user(&params, in, sizeof(params)))
6fa4f16326dba7c Theodore Ts'o 2026-11-11  1550  		return -EFAULT;
6fa4f16326dba7c Theodore Ts'o 2026-11-11  1551  
6fa4f16326dba7c Theodore Ts'o 2026-11-11  1552  	ret = ext4_validate_tune_sb_params(sb, &params);
6fa4f16326dba7c Theodore Ts'o 2026-11-11  1553  	if (ret)
6fa4f16326dba7c Theodore Ts'o 2026-11-11  1554  		return ret;
6fa4f16326dba7c Theodore Ts'o 2026-11-11  1555  
69e91de2775f357 Shuai Liu     2026-12-03  1556  	enabling_casefold = (params.set_flags & EXT4_TUNE_FL_EDIT_FEATURES) &&
69e91de2775f357 Shuai Liu     2026-12-03  1557  		(params.set_feature_incompat_mask &
69e91de2775f357 Shuai Liu     2026-12-03  1558  		 EXT4_FEATURE_INCOMPAT_CASEFOLD) &&
69e91de2775f357 Shuai Liu     2026-12-03  1559  		!ext4_has_feature_casefold(sb);
69e91de2775f357 Shuai Liu     2026-12-03  1560  
04a91570ac67760 Theodore Ts'o 2025-09-16  1561  	ret = mnt_want_write_file(filp);
04a91570ac67760 Theodore Ts'o 2025-09-16  1562  	if (ret)
04a91570ac67760 Theodore Ts'o 2025-09-16  1563  		return ret;
04a91570ac67760 Theodore Ts'o 2025-09-16  1564  
69e91de2775f357 Shuai Liu     2026-12-03  1565  	/* A failed utf8_load() after commit leaves an unmountable fs. */
69e91de2775f357 Shuai Liu     2026-12-03 @1566  	if (enabling_casefold && !READ_ONCE(sb->s_encoding)) {
69e91de2775f357 Shuai Liu     2026-12-03  1567  		ret = ext4_encoding_probe(sb, params.encoding);
69e91de2775f357 Shuai Liu     2026-12-03  1568  		if (ret) {
69e91de2775f357 Shuai Liu     2026-12-03  1569  			mnt_drop_write_file(filp);
69e91de2775f357 Shuai Liu     2026-12-03  1570  			return ret;
69e91de2775f357 Shuai Liu     2026-12-03  1571  		}
69e91de2775f357 Shuai Liu     2026-12-03  1572  	}
69e91de2775f357 Shuai Liu     2026-12-03  1573  
04a91570ac67760 Theodore Ts'o 2025-09-16  1574  	ret = ext4_update_superblocks_fn(sb, ext4_sb_setparams, &params);
69e91de2775f357 Shuai Liu     2026-12-03  1575  
69e91de2775f357 Shuai Liu     2026-12-03  1576  	/* Serialise concurrent callers: only one unicode_map may load. */
69e91de2775f357 Shuai Liu     2026-12-03  1577  	if (ret == 0 && enabling_casefold) {
69e91de2775f357 Shuai Liu     2026-12-03  1578  		static DEFINE_MUTEX(casefold_enable_lock);
69e91de2775f357 Shuai Liu     2026-12-03  1579  
69e91de2775f357 Shuai Liu     2026-12-03  1580  		mutex_lock(&casefold_enable_lock);
69e91de2775f357 Shuai Liu     2026-12-03  1581  		ret = ext4_encoding_init(sb, sbi->s_es);
69e91de2775f357 Shuai Liu     2026-12-03  1582  		mutex_unlock(&casefold_enable_lock);
69e91de2775f357 Shuai Liu     2026-12-03  1583  		if (ret)
69e91de2775f357 Shuai Liu     2026-12-03  1584  			ext4_msg(sb, KERN_ERR,
69e91de2775f357 Shuai Liu     2026-12-03  1585  				 "runtime tune_sb: encoding_init failed (%d)",
69e91de2775f357 Shuai Liu     2026-12-03  1586  				 ret);
69e91de2775f357 Shuai Liu     2026-12-03  1587  	}
69e91de2775f357 Shuai Liu     2026-12-03  1588  
04a91570ac67760 Theodore Ts'o 2025-09-16  1589  	mnt_drop_write_file(filp);
04a91570ac67760 Theodore Ts'o 2025-09-16  1590  
04a91570ac67760 Theodore Ts'o 2025-09-16  1591  	if (params.set_flags & EXT4_TUNE_FL_DEF_HASH_ALG)
04a91570ac67760 Theodore Ts'o 2025-09-16  1592  		sbi->s_def_hash_version = params.def_hash_alg;
04a91570ac67760 Theodore Ts'o 2025-09-16  1593  
04a91570ac67760 Theodore Ts'o 2025-09-16  1594  	return ret;
04a91570ac67760 Theodore Ts'o 2025-09-16  1595  }
04a91570ac67760 Theodore Ts'o 2025-09-16  1596  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

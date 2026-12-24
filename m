Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798094237;
	b=RneJah4TVMU/5LdJhgJBSnNKzBjE2Hlpmj0nDDWWZ98UPPbeVv+b2R8bLzwpMCDVNXLC
	 GkOz7QDwiJDDo/RwBIs1J19L1IyasGVG7BHrW561fIhlSfpLbaEPFf76KHTE09yvZ+Clz
	 uU2sHd74roB3Tt0qrhXOGksWGhpuXMU8GAhY/wWDlK96iZn5VZHy+TYMihn4o60xokFlB
	 Oaezp5jBl7aiyIxRrpaczGcbUe4CrHK6jpCdpCwyVmHrv774y7WUN76FdK/eIHMZs/hj+
	 o+PnbD33abny6djdCMAOa11tXfdwdS17XgscHyBSozYnu9S5OLbo1nF5yb2K15TdndQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798094237;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=xEXqKbmz5ZCpdRUaKxNnXt8TZvVEYJk22KrX7XUKSro=;
	b=drX+RuV5of2gqEO5zt+VzE2Al9jv0P8dOOMyyNC2pkdXVyimnUtiLz2QhZtziCJU90Vh
	 uJREiOUpcD0biYmpPiUpEJh2p+Zzwo+PHrNfWNbY9+4ib101WiL/vLXHeeNQn6RtfqcDu
	 DAL4m/hw6UEJQ07Pu9BGomyBJSMz9XmEWNqpDAmcyPCY0H3yLGrl4jS0KPqh+OP7Ia9Lk
	 J/p7e+UiOC0is4GKDuOcYtKFeTLG43F/hphfcOa3OZA5MyrwC9+rR6ONd/OgbyGOwYnnK
	 6MU1J6R6M31O5WapvojKn01FSdZvTXHTBRilsJSiyF05JUFiLDBAAMj9OQLgVZHageg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YRtxfdqh;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E6B9606A31A
	for <oe-kbuild@lists.linux.dev>; Thu, 24 Dec 2026 06:37:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E6B9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YRtxfdqh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798094237; x=1829630237;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=xEXqKbmz5ZCpdRUaKxNnXt8TZvVEYJk22KrX7XUKSro=;
  b=YRtxfdqhAORuzmY8ggnVB48puNDojCEc+2RkBsOLGAnLNJvl1P8w8cxi
   7DDJ0fDgZT82xv+UY3MmJFjiYrLGxVvVE6VS2TsnEEYtUEsz5QQkBmJ7E
   smpb+Gr0ODDcK5rKlhmZ47Dg2JKsBzbn/yHFQve8JqjJV2Gtsh1REAf/f
   G2L9kuWUQ62aGsTCYvYeeDoD4X0dkj2vm0qAwO2Om3/LHPl5vpn7lY7gU
   RjGa3QiN9Ex05upeOZrWadetlmWJ4CWOloKY8bOeFKxOKon4ENJZMT8XP
   s+YElj6VYCKWevQuBaOw5IVYd9JKI/AYXOVnmg+iaHocxpLmZyyKgDl0d
   g==;
X-CSE-ConnectionGUID: /WAuKbCeSICD9cjLGnBLMw==
X-CSE-MsgGUID: G+IZev+5TJybdVQr9cVvEA==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7074581"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="7074581"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 22:36:57 -0800
X-CSE-ConnectionGUID: Ull1adzXRuik+eYSCWR8aw==
X-CSE-MsgGUID: Qm1WICLWSWyH2eKe/Bk8SQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="19367653"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 23 Dec 2026 22:36:55 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgcRZ-000000001jD-0Xwr;
	Thu, 24 Dec 2026 06:36:53 +0000
Date: Thu, 24 Dec 2026 07:36:12 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH] xfs: dispatch zoned write completions from the ioend
Message-ID: <20261224073446.Mi3cwj5n-lkp@intel.com>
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
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261223170207.76274-1-zhuruofan.zrf@alibaba-inc.com>
References: <20261223170207.76274-1-zhuruofan.zrf@alibaba-inc.com>
TO: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
TO: Carlos Maiolino <cem@kernel.org>
TO: linux-xfs@vger.kernel.org
CC: linux-fsdevel@vger.kernel.org
CC: linux-kernel@vger.kernel.org

Hi Ruofan,

kernel test robot noticed the following build errors:

[auto build test ERROR on xfs-linux/for-next]
[also build test ERROR on linus/master v7.4 next-20261221]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Ruofan-Zhu/xfs-dispatch-zoned-write-completions-from-the-ioend/20261224-010207
base:   https://git.kernel.org/pub/scm/fs/xfs/xfs-linux.git for-next
patch link:    https://lore.kernel.org/r/20261223170207.76274-1-zhuruofan.zrf%40alibaba-inc.com
patch subject: [PATCH] xfs: dispatch zoned write completions from the ioend
:::::: branch date: 13 hours ago
:::::: commit date: 13 hours ago
config: alpha-randconfig-2200-20261224 (https://download.01.org/0day-ci/archive/20261224/20261224073446.Mi3cwj5n-lkp@intel.com/config)
compiler: alpha-linux-gcc (GCC) 10.5.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261224/20261224073446.Mi3cwj5n-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261224073446.Mi3cwj5n-lkp@intel.com/

All errors (new ones prefixed by >>):

   alpha-linux-ld: fs/xfs/xfs_ioend.o: in function `xfs_end_ioend_write_zoned':
>> (.text+0x764): undefined reference to `xfs_open_zone_put'
>> alpha-linux-ld: (.text+0x76c): undefined reference to `xfs_open_zone_put'
>> alpha-linux-ld: (.text+0x7c0): undefined reference to `xfs_zoned_end_io'
   alpha-linux-ld: (.text+0x7cc): undefined reference to `xfs_zoned_end_io'
   alpha-linux-ld: (.text+0x82c): undefined reference to `xfs_open_zone_put'
   alpha-linux-ld: (.text+0x830): undefined reference to `xfs_open_zone_put'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

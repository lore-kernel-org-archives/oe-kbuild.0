Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798095479;
	b=ASjbyxNr9o0ldomDenQAzBsfk3at5oAmsszCJg7rhX0Y0djQSjH4VhoSswbDyg3O4OmK
	 kEiCNADde8zkbO1yySGuszKcbB380WtWkkF/cM/VUbu52SGGC0FP8VVhKGvY1YCTqwCvf
	 ymulG+Bq01hxD7fn2hXVtBde1WLeE2bcPmsyJ9Ug6qQZVqGtEs14HyQP1hP+i9KVlPaZd
	 WNYPDMNQswkIRGYvFLlo4P8PoXodqOavdG6rLV2O1cHn6eyenZeVnp0sQQSiUjAZlqCnm
	 cSMs75NhygyxHUAchMfMnbE/a/MAhJEPho/U2kjtsPGu2CM6XMKbDuTfX8Iqrpn0QJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798095479;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=47uAjFPxRWTY0wPdYvyISkgOpSlFgrlZ6Oglxb+Su+k=;
	b=sOlfroEHGL1bVw04PqiU2b5RruvboXi99xY/FdT73GpZESOEVfz8PYhjNP4yOlsfWjb9
	 VuSJ2ZRPKsY56AkP35LckbVJqoLNN7xL5zqQ/9ShbYKx8w6DBY29qnO9Mn3U2jQP+I6ga
	 WT5IlBK9rMGw1HW5Y2eHD6Y7X5+ad8msP17Yqv9WGV6uWRokhmgfQYh1cxChr3+rsKr8i
	 WUqf47vsPBNDTKG/Gqc767fEM/t+0D/CrWykW/ExoLpA7tjJhRwL+HevHumf+RXMAIJA6
	 Ho8HQewFMpyAPj7DUNZYcGUMXVw0CqjzODMwAhyO9rQmRmVdoTyxcqiebGDnk4YL/7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KE4sH1YZ;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DA99606A31A
	for <oe-kbuild@lists.linux.dev>; Thu, 24 Dec 2026 06:57:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DA99606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KE4sH1YZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798095478; x=1829631478;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=NRS6FkqS4iSH9+tY+5F933M8hWVL87AxR5cTStLaaaU=;
  b=KE4sH1YZlgiacgJ/xk44DgX9xGwd6r9yphWT1q8V6qem2pOPRTmjXRNb
   v+57rMt53DDNzDr5NXtNcKfz25z6Rk7P1wiK/W+4k/VuaLAno+fMy+mVY
   rw+PJVo7OoRJNbkSkCmZpf8st2ApTLVOO3B5OiG6iSirzZAL8K9yEd4e4
   kM7BXigIHn+fjJoKfdyv2pChno9SfFvYXi4cHocSKpVbqSWfFIbLXLWVt
   H0e/oYUmap+xF4W3m336ZnyJPn769vQkx8jnttI9JqFckF4AHh1a0xNSM
   0UD5RkF1iIYcwjueaTVmeKQvrIDQU4ly8fSzIlxnr4aSsCKsBe+hwKLSR
   Q==;
X-CSE-ConnectionGUID: oMvY+6QCQKGiLw2sXz8WUw==
X-CSE-MsgGUID: /jJdmATUQiu7L7Zta+Lk8w==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="1103776"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="1103776"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 22:57:56 -0800
X-CSE-ConnectionGUID: +IAXJ1QsTMGWS4YoeNgvlg==
X-CSE-MsgGUID: yh2qnKHYSt622mOjx40bQA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="19477855"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa004.fm.intel.com with ESMTP; 23 Dec 2026 22:57:56 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgclt-000000001k3-3WLS;
	Thu, 24 Dec 2026 06:57:53 +0000
Date: Thu, 24 Dec 2026 07:57:13 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH] xfs: dispatch zoned write completions from the ioend
Message-ID: <20261224075639.Xn4e0BCZ-lkp@intel.com>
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
[also build test ERROR on linus/master v7.4]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Ruofan-Zhu/xfs-dispatch-zoned-write-completions-from-the-ioend/20261224-010207
base:   https://git.kernel.org/pub/scm/fs/xfs/xfs-linux.git for-next
patch link:    https://lore.kernel.org/r/20261223170207.76274-1-zhuruofan.zrf%40alibaba-inc.com
patch subject: [PATCH] xfs: dispatch zoned write completions from the ioend
:::::: branch date: 14 hours ago
:::::: commit date: 14 hours ago
config: arm64-randconfig-2200-20261224 (https://download.01.org/0day-ci/archive/20261224/20261224075639.Xn4e0BCZ-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 8.5.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261224/20261224075639.Xn4e0BCZ-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261224075639.Xn4e0BCZ-lkp@intel.com/

All errors (new ones prefixed by >>):

   aarch64-linux-ld: Unexpected GOT/PLT entries detected!
   aarch64-linux-ld: Unexpected run-time procedure linkages detected!
   aarch64-linux-ld: fs/xfs/xfs_ioend.o: in function `xfs_end_io':
>> xfs_ioend.c:(.text+0xdf0): undefined reference to `xfs_zoned_end_io'
>> aarch64-linux-ld: xfs_ioend.c:(.text+0xe9c): undefined reference to `xfs_open_zone_put'
   aarch64-linux-ld: xfs_ioend.c:(.text+0xebc): undefined reference to `xfs_open_zone_put'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

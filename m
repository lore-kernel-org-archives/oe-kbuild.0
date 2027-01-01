Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798804010;
	b=OuZLdIiKwjmS8QM4ebftimzgIIYGKcXplxu09h0/4+Ee3EBTQ+Hgintoq5B8Zwv4yEsU
	 hTLWqd8sOspFIScscN4znHRqAMC+ATA7jcngMr/n/U2pusHiRt/yPBD71RQzuEUXiTj9z
	 QjjUTNGdAYPsfETfnrOdlcaTvNzPfYlg+DcpHYMwjnHqcuIkVrsauy97AB9kRQRo5tZ9f
	 h5YzDtznO3EphASDGgJeiSJFPA4WX73k6SQynUuy5j4AFgqyqY4b69duiCqrAQan3sdjs
	 /BfQypCHGfU0owHThp5cGFKnn8UUCGUfP5lph5Tfkcw33hFfVdOmhU6j29sQw0iLNrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798804010;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=AK/ylGBSWr97NN+hTwXk3fWzqDSnJhltepnbjj6AZ8E=;
	b=FYySCIf7BtkoyEXKMYcwUVP+805VT8bT1OvoSNEn8TY55z0Nh2WBKlmtghy/OZHQoAlO
	 R/QKtZy4egHHZ/TVUjCZGLVdXFq8bE8q1GYbM2WBtdUbgfsjG1R33ib6p3c4t1ySpZRD3
	 nSbGlJRHKttFBhl9CtHHAfC9kSECECYArpQxKFt3EWrCStkpYVClWuW/VNh0ZcT1L60Dt
	 ELypP/9PhVtMHrLk3vauzFuOduWOtlrp9IGmNsBDhzBplupCokIoyiRlvUI+E8Lh9KGsq
	 cRWs+KjgLSfyab3R/KQaar584vNIwNmDzVFrU1iAO73hQ8CB/80SdjQn0Ld+ZBhCnCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hlOjDXnz;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CD84606A31F
	for <oe-kbuild@lists.linux.dev>; Fri,  1 Jan 2027 11:46:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CD84606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hlOjDXnz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798804009; x=1830340009;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=AK/ylGBSWr97NN+hTwXk3fWzqDSnJhltepnbjj6AZ8E=;
  b=hlOjDXnze/phMktJTAkON/dNnEAQnVEm3wT4QcIxbvFy0SFfe+NtFhde
   my34h9H3+fjSVYwQhMdsL2mfSXsFYyBuGgOiQDP1EQxE5CYFXw2r/U4dI
   DTSzMS1tQ+/SWpBLmmG3D6pPVaFt+Fx0Vts+D7dODhonWT71AO+jMIQHG
   BBAvMUI00O41OTHk4gnUuvFXrOpR4Czx0M1Y013JSonBsoTSywkPCw5fL
   5DSrYreJ97PtgDrRKofPCCeQE3aEBRClFQOyBjaXqTbFUDVCn4g3Ll/9X
   6NVV8UC5kXi898xPGr/MzKIiPspDyyCBPCyUCC4Mn47PZg/xubSyzOvxy
   g==;
X-CSE-ConnectionGUID: ++uENBPRR4mdn6QG43corA==
X-CSE-MsgGUID: 2YN65r/ySm6MPYx5b2Vkgg==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7674090"
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="7674090"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 03:46:48 -0800
X-CSE-ConnectionGUID: xhxJXkYNS0qtfXR4Q2r2/Q==
X-CSE-MsgGUID: AkUI6Q1JRziI1tl56vriLg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="23018530"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa013.fm.intel.com with ESMTP; 01 Jan 2027 03:46:48 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjb5p-000000000vb-1Q0n;
	Fri, 01 Jan 2027 11:46:45 +0000
Date: Fri, 1 Jan 2027 12:46:01 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: Re: [PATCH] xfs: bounce direct reads up front if XFS can't verify
 the data
Message-ID: <20270101123804.3eTD08wi-lkp@intel.com>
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

Unfiltered warning: this smatch report is sent as-is and has not been
reviewed for false positives, so please treat it with due skepticism.

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261231-xfs-dio-stable-read-v1-1-fea62373059d@jamessawyer.co.uk>
References: <20261231-xfs-dio-stable-read-v1-1-fea62373059d@jamessawyer.co.uk>
TO: James Sawyer via B4 Relay <devnull+james.jamessawyer.co.uk@kernel.org>
TO: Carlos Maiolino <cem@kernel.org>
CC: Christoph Hellwig <hch@lst.de>
CC: "Darrick J. Wong" <djwong@kernel.org>
CC: linux-xfs@vger.kernel.org
CC: linux-kernel@vger.kernel.org
CC: stable@vger.kernel.org
CC: James Sawyer <james@jamessawyer.co.uk>

Hi James,

kernel test robot noticed the following build warnings:

[auto build test WARNING on 19a5241d15ae20c422520e241d77c6bf4ce1f675]

url:    https://github.com/intel-lab-lkp/linux/commits/James-Sawyer-via-B4-Relay/xfs-bounce-direct-reads-up-front-if-XFS-can-t-verify-the-data/20261231-091046
base:   19a5241d15ae20c422520e241d77c6bf4ce1f675
patch link:    https://lore.kernel.org/r/20261231-xfs-dio-stable-read-v1-1-fea62373059d%40jamessawyer.co.uk
patch subject: [PATCH] xfs: bounce direct reads up front if XFS can't verify the data
:::::: branch date: 26 hours ago
:::::: commit date: 26 hours ago
config: sparc64-randconfig-2200-20270101 (https://download.01.org/0day-ci/archive/20270101/20270101123804.3eTD08wi-lkp@intel.com/config)
compiler: sparc64-linux-gcc (GCC) 15.3.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20270101123804.3eTD08wi-lkp@intel.com/

New smatch warnings:
fs/xfs/xfs_ioend.c:141 xfs_need_read_bounce() warn: bitwise AND condition is false here

Old smatch warnings:
fs/xfs/xfs_ioend.c:31 xfs_dio_bounce_end_io() warn: bitwise AND condition is false here
fs/xfs/xfs_ioend.c:40 xfs_bounce_submit_ioend() warn: bitwise AND condition is false here
fs/xfs/xfs_ioend.c:103 xfs_end_io_read() warn: bitwise AND condition is false here
fs/xfs/xfs_ioend.c:161 xfs_ioend_submit_read() warn: bitwise AND condition is false here

vim +141 fs/xfs/xfs_ioend.c

b69e24b7507c847 Christoph Hellwig 2026-09-09  122  
155c6fd100f9dee James Sawyer      2026-12-31  123  /*
155c6fd100f9dee James Sawyer      2026-12-31  124   * Direct reads only use ioends if the device requires stable pages.  Lazy mode
155c6fd100f9dee James Sawyer      2026-12-31  125   * depends on XFS verifying the checksum itself, so that it can retry the read.
155c6fd100f9dee James Sawyer      2026-12-31  126   * If the driver or device verifies it instead, e.g. iSCSI with data digests, a
155c6fd100f9dee James Sawyer      2026-12-31  127   * modified buffer results in an I/O error, so bounce those reads up front.
155c6fd100f9dee James Sawyer      2026-12-31  128   */
155c6fd100f9dee James Sawyer      2026-12-31  129  static bool
155c6fd100f9dee James Sawyer      2026-12-31  130  xfs_need_read_bounce(
155c6fd100f9dee James Sawyer      2026-12-31  131  	struct xfs_mount	*mp,
155c6fd100f9dee James Sawyer      2026-12-31  132  	struct iomap_ioend	*ioend)
155c6fd100f9dee James Sawyer      2026-12-31  133  {
155c6fd100f9dee James Sawyer      2026-12-31  134  	if (!(ioend->io_flags & IOMAP_IOEND_DIRECT))
155c6fd100f9dee James Sawyer      2026-12-31  135  		return false;
155c6fd100f9dee James Sawyer      2026-12-31  136  
155c6fd100f9dee James Sawyer      2026-12-31  137  	switch (READ_ONCE(mp->m_read_bounce)) {
155c6fd100f9dee James Sawyer      2026-12-31  138  	case XFS_READ_BOUNCE_ALWAYS:
155c6fd100f9dee James Sawyer      2026-12-31  139  		return true;
155c6fd100f9dee James Sawyer      2026-12-31  140  	case XFS_READ_BOUNCE_LAZY:
155c6fd100f9dee James Sawyer      2026-12-31 @141  		return !(ioend->io_flags & IOMAP_IOEND_INTEGRITY);
155c6fd100f9dee James Sawyer      2026-12-31  142  	default:
155c6fd100f9dee James Sawyer      2026-12-31  143  		return false;
155c6fd100f9dee James Sawyer      2026-12-31  144  	}
155c6fd100f9dee James Sawyer      2026-12-31  145  }
155c6fd100f9dee James Sawyer      2026-12-31  146  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

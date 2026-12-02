Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796184285;
	b=qREWN7gT4zjKQvXbSPIL031HntC7ERPlbYiVIs2f0vLGE6upAGNBOvbgzYpbxpK4hfOg
	 MidHIlrNRM4dBhYCs25vVi9xvGAXgqu9jYjEEY/m5yZgeCp0hnKXC7+T9Iv17AtAi/TZA
	 VM7evmt9MHXaXLMjmQx0dUWIy7XrOKl0w5oMt3MX00PVep0pQ0j6AJGfmh5D2n8GPvAQb
	 y2MweMZSPHAw/tlCxR0g1IwWSwDnwchPv+f8WPoQPS81SJOwAaHn9Sq92OFqPRNHaA+pP
	 JTSD0BfZDvi1HvbRPEcEAIdMzoMcY8m9MNzoMc84Uc7vL1HAS71c4kHnqWN0s6TgS/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796184285;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=NyupbLt0W0U/zBRJDhTQ/SIOPeYK9BA9X1kU3OgJ3aU=;
	b=NZBdYaMN4elyjBcpJWXci6Yp/4o3MxgZk41RN2f3RAI+hEN3JJz6PQgij1t2yyP5nZ+T
	 OkZ3n5LwyDDKyN7B5eKdWdjoJDcCHveeqMyjarsfMbql/NQfTh9FZrjKwIlORUhEME4x/
	 x5HZebp6hNJdFxU1ZR2e9CkxXeqrysIi3gi8X02X+bXNH6vAQgAxJFgqGOTGn+kXK9bHf
	 R7mpTcKMXcEH8XyCE05umlX3OkwudKMwZ/3yZJQwu4wFLxQ1D1FbiED/F0xxW5rDjc6/Z
	 ErFJqL5WxhghVi9qg1BBAQxly6Is+SoJILUOP5fpSzPvsD9KWzqJzwHM7cJD6M+2iqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=G0HIFEts;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8281E606A33A
	for <oe-kbuild@lists.linux.dev>; Wed,  2 Dec 2026 04:04:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8281E606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=G0HIFEts
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796184285; x=1827720285;
  h=date:from:to:cc:subject:message-id;
  bh=NyupbLt0W0U/zBRJDhTQ/SIOPeYK9BA9X1kU3OgJ3aU=;
  b=G0HIFEts2KuBvj4Tc8IJyh6ZJUUPwLP+SIRTdjctpAZgST3zr2xlaWjN
   eLYqqWoHMMTsyegbvKSeJ33JUXPC+4/SgnkPlKuJcSSKi+XHPBUdR5BQ5
   NUqNCZy0k6dHZiXHZ+FhfbsshgR1FvdEBI5BjN8foxoTRLEjUwI1A9dSX
   5ky3ghCi5lmil4gKQO6nL0W048pW5nsISQREZ531NJkc2aTLkWgcV/kNo
   ++/PYkCt81OTnqzQ0YpukYPyENH5q1sykxsAckfD1c9Q4IVwf49e3ltOW
   Yx2nea+XNxsKwT7qCaOoiiN0LGvDeY4oG29XkJMJcM3AIocv/ONAfAgBe
   A==;
X-CSE-ConnectionGUID: 1v+DM8MvQgCpqWoWA86apQ==
X-CSE-MsgGUID: UuTrC/8dSY6ZZdmwn57BEQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5104686"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5104686"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 20:04:43 -0800
X-CSE-ConnectionGUID: M1+gSwvLSVWGdUMKKWE/Uw==
X-CSE-MsgGUID: SusVGZxmTweHvENWl694NA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="4870755"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 01 Dec 2026 20:04:42 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYbaC-000000002jo-1OuP;
	Wed, 02 Dec 2026 04:04:40 +0000
Date: Wed, 02 Dec 2026 05:03:50 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [linux-next:master 4226/13776] WARNING: modpost: vmlinux:
 section mismatch in reference: seq_buf_terminate+0x28 (section:
 .text.seq_buf_terminate) -> bootup_event_buf (section: .init.data)
Message-ID: <20261202045315.DXZqqhjy-lkp@intel.com>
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
:::::: Manual check reason: "too many reports for this commit"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: Kees Cook <kees@kernel.org>
CC: Steven Rostedt <rostedt@goodmis.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
head:   d138596e9f822033490b2e577ec2ea64f2aa246c
commit: 7b8cd26b6aab8cf147165610d13964f79200a5a7 [4226/13776] seq_buf: Mark a seq_buf overflowed when terminating it loses a byte
:::::: branch date: 12 hours ago
:::::: commit date: 3 weeks ago
config: arm64-randconfig-r2101-20261201 (https://download.01.org/0day-ci/archive/20261202/20261202045315.DXZqqhjy-lkp@intel.com/config)
compiler: clang version 20.1.8 (https://github.com/llvm/llvm-project 87f0227cb60147a26a1eeb4fb06e3b505e9c7261)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261202/20261202045315.DXZqqhjy-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261202045315.DXZqqhjy-lkp@intel.com/

All warnings (new ones prefixed by >>, old ones prefixed by <<):

WARNING: modpost: vmlinux: section mismatch in reference: seq_buf_terminate+0x14 (section: .text.seq_buf_terminate) -> bootup_event_seq (section: .init.data)
WARNING: modpost: vmlinux: section mismatch in reference: seq_buf_terminate+0x18 (section: .text.seq_buf_terminate) -> bootup_event_seq (section: .init.data)
>> WARNING: modpost: vmlinux: section mismatch in reference: seq_buf_terminate+0x28 (section: .text.seq_buf_terminate) -> bootup_event_buf (section: .init.data)
WARNING: modpost: vmlinux: section mismatch in reference: seq_buf_terminate+0x30 (section: .text.seq_buf_terminate) -> bootup_event_buf (section: .init.data)
WARNING: modpost: vmlinux: section mismatch in reference: seq_buf_terminate+0x9c (section: .text.seq_buf_terminate) -> bootup_event_seq (section: .init.data)
WARNING: modpost: vmlinux: section mismatch in reference: seq_buf_terminate+0xa0 (section: .text.seq_buf_terminate) -> bootup_event_seq (section: .init.data)
WARNING: modpost: vmlinux: section mismatch in reference: seq_buf_terminate+0xb0 (section: .text.seq_buf_terminate) -> bootup_event_seq (section: .init.data)
WARNING: modpost: vmlinux: section mismatch in reference: seq_buf_terminate+0xe8 (section: .text.seq_buf_terminate) -> bootup_event_seq (section: .init.data)
WARNING: modpost: vmlinux: section mismatch in reference: seq_buf_terminate+0xf0 (section: .text.seq_buf_terminate) -> bootup_event_seq (section: .init.data)
WARNING: modpost: vmlinux: section mismatch in reference: seq_buf_terminate+0x170 (section: .text.seq_buf_terminate) -> bootup_event_seq (section: .init.data)
WARNING: modpost: vmlinux: section mismatch in reference: seq_buf_terminate+0x174 (section: .text.seq_buf_terminate) -> bootup_event_seq (section: .init.data)
WARNING: modpost: vmlinux: section mismatch in reference: seq_buf_terminate+0x188 (section: .text.seq_buf_terminate) -> bootup_event_seq (section: .init.data)
WARNING: modpost: vmlinux: section mismatch in reference: seq_buf_terminate+0x18c (section: .text.seq_buf_terminate) -> bootup_event_seq (section: .init.data)

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

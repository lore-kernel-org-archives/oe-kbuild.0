Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797256809;
	b=Cg0Cb9dGVv7OeF3idN62no8KcbYQHCq793q6JhGLlhXWK1ZhQ7UfoxX2E3HEx30tczVm
	 eI5JDbFxda0AzfefYBqoiKkR2R/vS624Vz3rXydRXrQzpfuIJG1ccOoYxPEwVZT1aheJR
	 4PNSivrMwvN+2eOESJeiiN2xQxX25Mt47wjw0dnuYq68Vi185DT7cAqxUBqRsFR2aHmgi
	 j/EsOtcdSoMt3MeDVraor2uNulEWVR8+soRHBSORznNfAfGehCWnhaB+DI05W7QG4rt1a
	 R85GwjtVniZ29z7pBRMGMBMyHm/myTkxbiBZ7wNbvEy63Z1imeWGyXmWbNY57v5+/gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797256809;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=sacgXizZ/8bA24MEZA5j7SEWezkYH4HSU8Sl/X250mw=;
	b=BbL+Por2bBs0ThH9TS2mKW1S13r72u6nbqD+lQbc6iE0l5Hc0Oj4+zcvkAcwFZ6KNLtV
	 UfmLcArFS4Rn2GLU8qx4hOb5fmoU70rhEz0yRcP14XJgTnE548NCRuUwWHj7S/1g7aE/S
	 NljLQtyBo30IrZA6WIYQnBCDBq8FYYORGHcKjh6wfq47qfxJGFEIedGXT+KmvqTflJcJ1
	 2iP6YeOK3WXZsery8YmBE6K74A0JHiFtcusAstcE44BsRF2A8Cqwt9XM2uoalO4kl2E6z
	 9jjUnDt//ZKXFzmscgsubhF7j2rppdOcOwgjcTl49NP7OHkX4xK8qUEyhiSrsO+D7mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="MQ/IN4SQ";
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 083D0606A32C
	for <oe-kbuild@lists.linux.dev>; Mon, 14 Dec 2026 14:00:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 083D0606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MQ/IN4SQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797256808; x=1828792808;
  h=date:from:to:cc:subject:message-id;
  bh=sacgXizZ/8bA24MEZA5j7SEWezkYH4HSU8Sl/X250mw=;
  b=MQ/IN4SQy4WhxHmy9dqoSDFBO5+aoY2sb1vF0tIkC9/m7rsHGSEfxqHV
   y4Z2UVrTW4Y9FRbiBibs5f4AIKx3X1dzvvEc6r7uIKr6kDYDUuUotgIkJ
   D62z+3ESivB+31kFoMYWEvKdI0sW1IRnZ5ASmFgkwrWeFgFGVswP7OgJr
   sQWteUjXVYlCfM1hpkKXeSmxiHx/Y9/3np8FoZEa/zqEJ7XglRRKOeEF9
   BJXJzO4bJTroYtGbTpljKhEXxCfQZ+aM1ujjIrPVPDATJVrPdHPfPwVuc
   wovd4uEelu5G5h7SsJUqviqataBvmP7MYbR8rEgrdQeZ7sRO05jefn19t
   A==;
X-CSE-ConnectionGUID: evMe+TaISqaI0215DNYxbw==
X-CSE-MsgGUID: 0RtorsK1Q6GWDpSCxPPsoQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6398729"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6398729"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 06:00:07 -0800
X-CSE-ConnectionGUID: nx8gCKKQRjmcf5zvRnL6Gg==
X-CSE-MsgGUID: urh/ucYvQl+fq1i1N+pA7Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="16584754"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa006.jf.intel.com with ESMTP; 14 Dec 2026 06:00:07 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xd6ay-000000002tf-11J8;
	Mon, 14 Dec 2026 14:00:04 +0000
Date: Mon, 14 Dec 2026 15:00:00 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [linux-next:master 4139/20321] WARNING: modpost: vmlinux:
 section mismatch in reference: seq_buf_terminate+0x20 (section: .text) ->
 bootup_event_seq (section: .init.data)
Message-ID: <20261214145536.rv8C80gF-lkp@intel.com>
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

Hi Kees,

FYI, the error/warning still remains.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
head:   b9e6e52465c9671bf006314041a9f8fd5277f9b1
commit: 7b8cd26b6aab8cf147165610d13964f79200a5a7 [4139/20321] seq_buf: Mark a seq_buf overflowed when terminating it loses a byte
:::::: branch date: 3 days ago
:::::: commit date: 5 weeks ago
config: loongarch-allyesconfig (https://download.01.org/0day-ci/archive/20261214/20261214145536.rv8C80gF-lkp@intel.com/config)
compiler: clang version 18.1.8 (https://github.com/llvm/llvm-project 3b5b5c1ec4a3095ab096dd780e84d7ab81f3d7ff)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261214/20261214145536.rv8C80gF-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261214145536.rv8C80gF-lkp@intel.com/

All warnings (new ones prefixed by >>, old ones prefixed by <<):

>> WARNING: modpost: vmlinux: section mismatch in reference: seq_buf_terminate+0x20 (section: .text) -> bootup_event_seq (section: .init.data)
WARNING: modpost: vmlinux: section mismatch in reference: seq_buf_terminate+0x24 (section: .text) -> bootup_event_seq (section: .init.data)

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

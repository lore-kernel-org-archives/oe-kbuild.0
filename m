Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798769674;
	b=JHqMqou3odNi9eZc3zp+R88U1A0XaHuXAaTUAaZRVdgJ+369Q4e75o2aP+IDaP2VKIia
	 FBbm+902iOAgkrfvjAJaQSXF9Fvd1R7w/UgLgUEVBV58i9mq9Lg70mUDrfHiHqzhSGdS/
	 EqDucwtWvnHI5AT0tfuUJ1UxX2N19kN63PSRxER0En4CDOP5wjvxhTuGWBrRcqr18zTYH
	 +XjP/kAz1GD4kCURXfMlzUvt9RLuBPHiQiV5ihwXtzocnLvSw+ialG7O2FBOu98sCx+f+
	 jHiJrDdpaaTLkrhagYr7Dk0IvBc2mGybmu8oRrqpDnKz0zGQ7jI+zYciNpFFrUUJjDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798769674;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=wp32cJYtF32ghRWSfS+iKxEWKeyzQxx+HKSDvdsMA7k=;
	b=iv0G02wj+7UDze5Qjpp2UocQZ9RV9U9FtRL17dQz0s3+uU938vVO+JE8idcam4zsEkCh
	 Ea4oK6EhOApd18Lzb6zop+7CJPm5712SXPMy8EfWqg1PxCNBGAa4w6ruU0nMgqCAjRsRY
	 ys/CNE3o82gUlIanQSBH9KlPvKphLozRzqkQBVjo3fTcM4KwaGSYcTtnVTY1Ig1eVOTHS
	 GG4h1kmD4KJtgqPKBl5+W/g8BPD/kk/cQPpvzz6w/Hg7CoVjD0iOzUTAoFRMihGgVfOJa
	 8WXrYtPXpITa+VDbq0tatF6m1Al1RgAUfpEBC1uzqZYMCKuTjXJw6sogb6Kk7KU1rWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Xdl5VMST;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E811E606A31F
	for <oe-kbuild@lists.linux.dev>; Fri,  1 Jan 2027 02:14:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E811E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Xdl5VMST
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798769674; x=1830305674;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=wp32cJYtF32ghRWSfS+iKxEWKeyzQxx+HKSDvdsMA7k=;
  b=Xdl5VMSTzF/kXUzh/KWTV6qhG1B5/SRosD6kjETn9kHVTO/bSN++4ioR
   UFgZ5iv6g9bl0xD72/dhs5zWg9EL9usnaNnH9XaBZdUipEW2Z0rWuqsKi
   +ziCZQV8YgJN5vlhmMZtx9NUf0d3Ui5BVj9/4SIT4xaQaaRYAYDtg78mU
   HOtxRKEhZVZ84pi9TNRkavfSYDJg6eFrvTti47OefrSaS5Z4Yn9sPPg7b
   sMo7wZZHho0ryqERYM4bn0ERNNKkKl+i7gB8WO/ZEQO8A+g0dwHGXxGF6
   +TohmptSUVEC2SeDYt8wZFghkYTwsdlcYWTI+jEfoiXAGXWreePqG4phd
   Q==;
X-CSE-ConnectionGUID: 6j6lY/UJSPexnNCj/OwVFQ==
X-CSE-MsgGUID: hjIDGCNwS4SRUQrlikGyog==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7594391"
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="7594391"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 18:14:33 -0800
X-CSE-ConnectionGUID: InjDXFffQSmAHGzyOG7ofg==
X-CSE-MsgGUID: 4YIgnDwlTVC1XWek56OGxg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="21326564"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 31 Dec 2026 18:14:33 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjSA2-000000000lZ-0Orp;
	Fri, 01 Jan 2027 02:14:30 +0000
Date: Fri, 1 Jan 2027 03:13:51 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: Re: [PATCH] tracing/boot: Allow disabling events in the bootconfig
 events list
Message-ID: <20270101030635.nekT1XqJ-lkp@intel.com>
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

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261231030316.481940-1-xqjun0315@gmail.com>
References: <20261231030316.481940-1-xqjun0315@gmail.com>
TO: Qijun Xie <xqjun0315@gmail.com>
TO: rostedt@goodmis.org
TO: mhiramat@kernel.org
CC: mathieu.desnoyers@efficios.com
CC: corbet@lwn.net
CC: skhan@linuxfoundation.org
CC: rdunlap@infradead.org
CC: linux-trace-kernel@vger.kernel.org
CC: linux-doc@vger.kernel.org
CC: linux-kernel@vger.kernel.org

Hi Qijun,

kernel test robot noticed the following build warnings:

[auto build test WARNING on trace/for-next]
[also build test WARNING on linus/master v7.4 next-20261229]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Qijun-Xie/tracing-boot-Allow-disabling-events-in-the-bootconfig-events-list/20261231-030316
base:   https://git.kernel.org/pub/scm/linux/kernel/git/trace/linux-trace for-next
patch link:    https://lore.kernel.org/r/20261231030316.481940-1-xqjun0315%40gmail.com
patch subject: [PATCH] tracing/boot: Allow disabling events in the bootconfig events list
:::::: branch date: 23 hours ago
:::::: commit date: 23 hours ago
config: hexagon-randconfig-r2100-20261231 (https://download.01.org/0day-ci/archive/20270101/20270101030635.nekT1XqJ-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 98b2966e5ed3f91141d9dae4ebde87cb32d12a89)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20270101030635.nekT1XqJ-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> kernel/trace/trace_boot.c:101:10-16: opportunity for str_enable_disable(enable)

vim +101 kernel/trace/trace_boot.c

9c5b9d3d65e4858 Masami Hiramatsu        2020-01-11   82  
9c5b9d3d65e4858 Masami Hiramatsu        2020-01-11   83  #ifdef CONFIG_EVENT_TRACING
9c5b9d3d65e4858 Masami Hiramatsu        2020-01-11   84  static void __init
9c5b9d3d65e4858 Masami Hiramatsu        2020-01-11   85  trace_boot_enable_events(struct trace_array *tr, struct xbc_node *node)
9c5b9d3d65e4858 Masami Hiramatsu        2020-01-11   86  {
9c5b9d3d65e4858 Masami Hiramatsu        2020-01-11   87  	struct xbc_node *anode;
9c5b9d3d65e4858 Masami Hiramatsu        2020-01-11   88  	char buf[MAX_BUF_LEN];
9c5b9d3d65e4858 Masami Hiramatsu        2020-01-11   89  	const char *p;
9c5b9d3d65e4858 Masami Hiramatsu        2020-01-11   90  
9c5b9d3d65e4858 Masami Hiramatsu        2020-01-11   91  	xbc_node_for_each_array_value(node, "events", anode, p) {
d53eda69abf1039 Qijun Xie               2026-12-31   92  		bool enable = *p != '!';
d53eda69abf1039 Qijun Xie               2026-12-31   93  
fddca7db4a4c17f Steven Rostedt (Google  2023-07-04   94) 		if (strscpy(buf, p, ARRAY_SIZE(buf)) < 0) {
9c5b9d3d65e4858 Masami Hiramatsu        2020-01-11   95  			pr_err("String is too long: %s\n", p);
9c5b9d3d65e4858 Masami Hiramatsu        2020-01-11   96  			continue;
9c5b9d3d65e4858 Masami Hiramatsu        2020-01-11   97  		}
9c5b9d3d65e4858 Masami Hiramatsu        2020-01-11   98  
d53eda69abf1039 Qijun Xie               2026-12-31   99  		if (ftrace_set_clr_event(tr, buf + !enable, enable, false) < 0)
d53eda69abf1039 Qijun Xie               2026-12-31  100  			pr_err("Failed to %s event: %s\n",
d53eda69abf1039 Qijun Xie               2026-12-31 @101  			       enable ? "enable" : "disable", p);
9c5b9d3d65e4858 Masami Hiramatsu        2020-01-11  102  	}
9c5b9d3d65e4858 Masami Hiramatsu        2020-01-11  103  }
81a59555ff15936 Masami Hiramatsu        2020-01-11  104  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

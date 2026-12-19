Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797691948;
	b=zrPm+nQCFQrcK3NcJgTkvo0gYlqu/Zfnp3WiJSatftwcFzoB+Z+YlhnZY7KvURcaT8dQ
	 8DFMCqNZQb996c7aFZ42ZllkxRr2rbXqF9EM0FBH+kj5CGTJP4NTX1LaF55/cCtUahvQs
	 Ok5QbTZjXY5CvhOIphabc8u1xrbju1n7+IE0M1GayuIIW0/T+/DCGJv45/Ch2EKY8j1do
	 67sGsrT9dit0TTsYdIM8RCwPqfYH2mRa1Wh/vK71hU1ExBVj/DetTUDfl7q1KfiGhvx/Z
	 JhAaa8pJCfR/w4eyA236F0yzl/qRoFLEBSkK6JsXYvQSlUBO4v0ezmS3Qg3r13sDlzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797691948;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=52H7LmCnQTsuV6nBF4roygDoZnPc4bA4Nuj163RyFZA=;
	b=HQPiOzO6B6x0H63UzwMHYo+c7TrbCviL5K3C+Ymn9eBppCaxCzjZlRMUOpke1QsxgsPG
	 a7kLBgmi+jL9F8G0+2GTtHq+LvSGfhTjDhWBRhNOKnE1CotfgOfr8l896XdS9D5vmp5PS
	 L1EOiUoX1neK502LUPvcZ2Mj9gg3X42dVTi4lwDC8eHj6eU8PtraA1vp8p09KVm2WpTrh
	 xmaY7G1077FFT2B/PPvj42fpVQiABroTBagz7dbwsuavgjUzxgcOE70UtSg+k7tLucqi/
	 ylHYsEOPX3OCBavUv5Gik78ex6TQBP6kbrc4KFSW7/P5lSxLNq4uch8ttgRoveivYLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aMfG2khz;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9ACC606A32F
	for <oe-kbuild@lists.linux.dev>; Sat, 19 Dec 2026 14:52:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9ACC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aMfG2khz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797691948; x=1829227948;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=52H7LmCnQTsuV6nBF4roygDoZnPc4bA4Nuj163RyFZA=;
  b=aMfG2khzC3k+J136FqIJGFknnp8sWVxbK8c2ZpcMXUtlwdErLS8yPvcs
   ambpTXxzt1Z04dDaUwMGUmTsIv2C+VpZiCwk3vEo/mr5ci1tjztvkg9aR
   hLvOtCjnfEF6ClLUcWpHxOAadxG3yJWwwMBGEn39iEcaQXUZcahhiNt+A
   2aQ/J1Jrrg8fLrTA+WlUeBVnQJqYzkXF6u6NpWxsVpDMDpSGdOpZo8hWd
   k1jLJ1uu2fAHujrPscfpuRDUwaKk3DPk+FxrlaG/N4autPbD48QWlbs33
   bYl7Jv0q1DYjMEhW1vST+9MYUwHoUgb2S/BpEeCiBVuCzu1YtujsHSNc3
   w==;
X-CSE-ConnectionGUID: Rdh6cNx8Qfu//9ez5sdWDw==
X-CSE-MsgGUID: ko0u8HdQQPGsb3XL+EXnRg==
X-IronPort-AV: E=McAfee;i="6800,10657,12001"; a="6843240"
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="6843240"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 19 Dec 2026 06:52:28 -0800
X-CSE-ConnectionGUID: mHT7OEW6QcmqbfVbITDNqQ==
X-CSE-MsgGUID: c8ivXVBORTa8F4c52f1RKA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="18181177"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa006.jf.intel.com with ESMTP; 19 Dec 2026 06:52:27 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xevnM-000000004yr-1POp;
	Sat, 19 Dec 2026 14:52:24 +0000
Date: Sat, 19 Dec 2026 15:51:41 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: Re: [PATCH v7] ftrace: Finish removing subops after a hash update
 failure
Message-ID: <20261219154204.BLuWZhdD-lkp@intel.com>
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
In-Reply-To: <20261218191904.1532531-2-bestswngs@gmail.com>
References: <20261218191904.1532531-2-bestswngs@gmail.com>
TO: Weiming Shi <bestswngs@gmail.com>
TO: Steven Rostedt <rostedt@goodmis.org>
TO: Masami Hiramatsu <mhiramat@kernel.org>
TO: Mark Rutland <mark.rutland@arm.com>
TO: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
CC: linux-trace-kernel@vger.kernel.org
CC: linux-kernel@vger.kernel.org
CC: co+bba0c6b49150bef3@bugs.sh
CC: Xiang Mei <xmei5@asu.edu>
CC: Weiming Shi <bestswngs@gmail.com>

Hi Weiming,

kernel test robot noticed the following build warnings:

[auto build test WARNING on trace/for-next]
[also build test WARNING on linus/master v7.4-rc7 next-20261218]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Weiming-Shi/ftrace-Finish-removing-subops-after-a-hash-update-failure/20261218-111905
base:   https://git.kernel.org/pub/scm/linux/kernel/git/trace/linux-trace for-next
patch link:    https://lore.kernel.org/r/20261218191904.1532531-2-bestswngs%40gmail.com
patch subject: [PATCH v7] ftrace: Finish removing subops after a hash update failure
:::::: branch date: 19 hours ago
:::::: commit date: 19 hours ago
config: loongarch-randconfig-2200-20261219 (https://download.01.org/0day-ci/archive/20261219/20261219154204.BLuWZhdD-lkp@intel.com/config)
compiler: clang version 21.1.6 (https://github.com/llvm/llvm-project a832a5222e489298337fbb5876f8dcaf072c5cca)
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261219154204.BLuWZhdD-lkp@intel.com/

smatch warnings:
kernel/trace/fprobe.c:1031 register_fprobe_ips() error: we previously assumed 'fp' could be null (see line 1021)

vim +/fp +1031 kernel/trace/fprobe.c

845947aca6814f Masami Hiramatsu (Google  2026-04-20   999) 
cad9931f64dc7f Masami Hiramatsu          2022-03-15  1000  /**
cad9931f64dc7f Masami Hiramatsu          2022-03-15  1001   * register_fprobe_ips() - Register fprobe to ftrace by address.
cad9931f64dc7f Masami Hiramatsu          2022-03-15  1002   * @fp: A fprobe data structure to be registered.
4346ba16040933 Masami Hiramatsu (Google  2024-12-26  1003)  * @addrs: An array of target function address.
cad9931f64dc7f Masami Hiramatsu          2022-03-15  1004   * @num: The number of entries of @addrs.
cad9931f64dc7f Masami Hiramatsu          2022-03-15  1005   *
cad9931f64dc7f Masami Hiramatsu          2022-03-15  1006   * Register @fp to ftrace for enabling the probe on the address given by @addrs.
cad9931f64dc7f Masami Hiramatsu          2022-03-15  1007   * The @addrs must be the addresses of ftrace location address, which may be
cad9931f64dc7f Masami Hiramatsu          2022-03-15  1008   * the symbol address + arch-dependent offset.
cad9931f64dc7f Masami Hiramatsu          2022-03-15  1009   * If you unsure what this mean, please use other registration functions.
cad9931f64dc7f Masami Hiramatsu          2022-03-15  1010   *
cad9931f64dc7f Masami Hiramatsu          2022-03-15  1011   * Return 0 if @fp is registered successfully, -errno if not.
cad9931f64dc7f Masami Hiramatsu          2022-03-15  1012   */
cad9931f64dc7f Masami Hiramatsu          2022-03-15  1013  int register_fprobe_ips(struct fprobe *fp, unsigned long *addrs, int num)
cad9931f64dc7f Masami Hiramatsu          2022-03-15  1014  {
4346ba16040933 Masami Hiramatsu (Google  2024-12-26  1015) 	struct fprobe_hlist *hlist_array;
4346ba16040933 Masami Hiramatsu (Google  2024-12-26  1016) 	int ret, i;
cad9931f64dc7f Masami Hiramatsu          2022-03-15  1017  
6ad51ada17ed80 Masami Hiramatsu (Google  2026-04-20  1018) 	guard(mutex)(&fprobe_mutex);
944240317711bc Weiming Shi               2026-12-18  1019  
944240317711bc Weiming Shi               2026-12-18  1020  	/* fprobe_graph_wait_cleanup() may release fprobe_mutex. */
944240317711bc Weiming Shi               2026-12-18 @1021  	if (fp && !fprobe_is_ftrace(fp) && !fprobe_registered(fp))
944240317711bc Weiming Shi               2026-12-18  1022  		fprobe_graph_wait_cleanup();
944240317711bc Weiming Shi               2026-12-18  1023  
6ad51ada17ed80 Masami Hiramatsu (Google  2026-04-20  1024) 	if (fprobe_registered(fp))
6ad51ada17ed80 Masami Hiramatsu (Google  2026-04-20  1025) 		return -EEXIST;
6ad51ada17ed80 Masami Hiramatsu (Google  2026-04-20  1026) 
4346ba16040933 Masami Hiramatsu (Google  2024-12-26  1027) 	ret = fprobe_init(fp, addrs, num);
5b0ab78998e325 Masami Hiramatsu          2022-03-15  1028  	if (ret)
5b0ab78998e325 Masami Hiramatsu          2022-03-15  1029  		return ret;
5b0ab78998e325 Masami Hiramatsu          2022-03-15  1030  
2c67dc457bc673 Menglong Dong             2025-10-15 @1031  	if (fprobe_is_ftrace(fp))
2c67dc457bc673 Menglong Dong             2025-10-15  1032  		ret = fprobe_ftrace_add_ips(addrs, num);
2c67dc457bc673 Menglong Dong             2025-10-15  1033  	else
4346ba16040933 Masami Hiramatsu (Google  2024-12-26  1034) 		ret = fprobe_graph_add_ips(addrs, num);
0de4c70d04a46a Menglong Dong             2025-09-25  1035  	if (ret) {
845947aca6814f Masami Hiramatsu (Google  2026-04-20  1036) 		fprobe_fail_cleanup(fp);
845947aca6814f Masami Hiramatsu (Google  2026-04-20  1037) 		return ret;
4346ba16040933 Masami Hiramatsu (Google  2024-12-26  1038) 	}
cad9931f64dc7f Masami Hiramatsu          2022-03-15  1039  
845947aca6814f Masami Hiramatsu (Google  2026-04-20  1040) 	hlist_array = fp->hlist_array;
845947aca6814f Masami Hiramatsu (Google  2026-04-20  1041) 	ret = add_fprobe_hash(fp);
845947aca6814f Masami Hiramatsu (Google  2026-04-20  1042) 	for (i = 0; i < hlist_array->size && !ret; i++)
845947aca6814f Masami Hiramatsu (Google  2026-04-20  1043) 		ret = insert_fprobe_node(&hlist_array->array[i], fp);
845947aca6814f Masami Hiramatsu (Google  2026-04-20  1044) 
845947aca6814f Masami Hiramatsu (Google  2026-04-20  1045) 	if (ret) {
845947aca6814f Masami Hiramatsu (Google  2026-04-20  1046) 		unregister_fprobe_nolock(fp);
845947aca6814f Masami Hiramatsu (Google  2026-04-20  1047) 		/* In error case, wait for clean up safely. */
845947aca6814f Masami Hiramatsu (Google  2026-04-20  1048) 		synchronize_rcu();
845947aca6814f Masami Hiramatsu (Google  2026-04-20  1049) 	}
4346ba16040933 Masami Hiramatsu (Google  2024-12-26  1050) 
cad9931f64dc7f Masami Hiramatsu          2022-03-15  1051  	return ret;
cad9931f64dc7f Masami Hiramatsu          2022-03-15  1052  }
cad9931f64dc7f Masami Hiramatsu          2022-03-15  1053  EXPORT_SYMBOL_GPL(register_fprobe_ips);
cad9931f64dc7f Masami Hiramatsu          2022-03-15  1054  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

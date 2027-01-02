Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798882871;
	b=unGyhtwa94iXQ9J5EetYfOpUCA54dcBi5NZsagNJFS3QNjvDHYlQEXp5BSqvTf66nbPq
	 8Xl+gTr5bzJvWTQ+7GN40kia41CjF2EJFJnKG4t/bGlfMzJzPk1xLChZiyww91Q2KHi+z
	 k0mNi/f3wKyN9bVS9Y72+xARGwy0coYI2+mPVU3DvDDzd0C6C+5DojmD2lQGZGICNr5vY
	 E+4Qzssf+qr3GizD2RtXuROPgtwh5v1gsjvJi6Ua1Qx5IfaURGDC/O5ZyLNNmQKw0cenE
	 IjQqhf+/euEUa04HdXGVv3KRZwKs2MBmKLdUslyp8okP70dVaDKgfosgNyOChvU1InA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798882871;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=FnF5KGfqV+zhVd0AlWlOT/S7w+WnWL37rxnAfVMcnms=;
	b=Fisq99Ags6H3r23CmjMG74psDksjUrRyNk/7WjSxnCB4vVwWcS3RUP/CD10OXHhVCOAL
	 TFXuQAW8dwaXsPJYeACxv3Dv9fi4DDjKkpTBQ62+FKb64iT44LFA8opo+YjlGv+I/uE/0
	 Q5GBPbGNoctQ988Baz1b9FafHApJ9gcT9MxirtwG2wZ2zormFZNgcbaF8F9/bPgWdQ1J3
	 v8h0pnMgDiOOgigckcM7WAvEAN2QLuotG++iQ4MxVGN+kFdUapTk6kizGvQOaK3k7EdVr
	 hITVZoWWemGhA1VcB/lL94LQtRfs1PTCtL/0uv/MKeWjnrua5AVfZMBbeQfqupVYpYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="CjUDv/29";
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E719606A31F
	for <oe-kbuild@lists.linux.dev>; Sat,  2 Jan 2027 09:41:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E719606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CjUDv/29
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798882869; x=1830418869;
  h=date:from:to:cc:subject:message-id;
  bh=FnF5KGfqV+zhVd0AlWlOT/S7w+WnWL37rxnAfVMcnms=;
  b=CjUDv/29A2uQufKfEZgoWz0RvYmEpAm0sf8qqOcRdnvixuyjSqoE+tTt
   QamVNa8qAZei4G4fC2eVI2Hff8n7sXw+a+t+04spz9hOgwkoyKPdylGEm
   JjxgMLH+FB9Qv6bJnUObnqznLEjtil9TXBqp2R7kuyAO5fY78OC+kRIq7
   QE5phcEm+ogXYJDMZUpHq3tDaPbDTShYPXJ6DbXKW4FDRDXOmF/jjdWVG
   3PtNbCgJ7Wi8TalGxJ8ccazC9ABValu5JEUU+j5mhABPhG5w1MLxWqKMe
   9iB+B19/aK6vYas1rsckDxYYHJQ4HJpZX1R7pFFD9VYcZfVrA+LsCHYbG
   g==;
X-CSE-ConnectionGUID: WB21YKjgQJi5g0nC+jWBKw==
X-CSE-MsgGUID: bQWhCPz5QEW97t9vwOCE8w==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7592591"
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="7592591"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Jan 2027 01:41:08 -0800
X-CSE-ConnectionGUID: I7iFTGBWQ7Oy5ptYSk6GrA==
X-CSE-MsgGUID: eWUoTsZYQJa7AgPQzR9ewA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="17980367"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa003.fm.intel.com with ESMTP; 02 Jan 2027 01:41:08 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjvbl-000000001Dj-22Tc;
	Sat, 02 Jan 2027 09:41:05 +0000
Date: Sat, 02 Jan 2027 10:40:58 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: [bvanassche:thread-safety 533/612]
 drivers/net/ethernet/mellanox/mlx5/core/fs_core.c:2489 _mlx5_add_flow_rules()
 warn: inconsistent returns '&ft->node.lock'.
Message-ID: <20270102103738.04UtvaVM-lkp@intel.com>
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
TO: Bart Van Assche <bvanassche@acm.org>

tree:   https://github.com/bvanassche/linux thread-safety
head:   35e14830d90c56a0763055cff0ffd7b081c403ab
commit: 0f89aa512edab57d1ac4e70c0edd545a6549f0bf [533/612] net: Replace __context_unsafe() with context annotations
:::::: branch date: 16 hours ago
:::::: commit date: 16 hours ago
config: powerpc64-randconfig-2200-20270102 (https://download.01.org/0day-ci/archive/20270102/20270102103738.04UtvaVM-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20270102103738.04UtvaVM-lkp@intel.com/

New smatch warnings:
drivers/net/ethernet/mellanox/mlx5/core/fs_core.c:2489 _mlx5_add_flow_rules() warn: inconsistent returns '&ft->node.lock'.

Old smatch warnings:
drivers/net/ethernet/mellanox/mlx5/core/fs_core.c:2051 dest_is_valid() error: we previously assumed 'dest' could be null (see line 2039)

vim +2489 drivers/net/ethernet/mellanox/mlx5/core/fs_core.c

b3638e1a76648db Maor Gottlieb   2016-03-07  2444  
0f89aa512edab57 Bart Van Assche 2026-12-29  2445  static struct mlx5_flow_handle *
0f89aa512edab57 Bart Van Assche 2026-12-29  2446  _mlx5_add_flow_rules(struct mlx5_flow_table *ft,
0f89aa512edab57 Bart Van Assche 2026-12-29  2447  		     const struct mlx5_flow_spec *spec,
0f89aa512edab57 Bart Van Assche 2026-12-29  2448  		     struct mlx5_flow_act *flow_act,
0f89aa512edab57 Bart Van Assche 2026-12-29  2449  		     struct mlx5_flow_destination *dest,
0f89aa512edab57 Bart Van Assche 2026-12-29  2450  		     int dest_num)
0f89aa512edab57 Bart Van Assche 2026-12-29  2451  
0f89aa512edab57 Bart Van Assche 2026-12-29  2452  {
0f89aa512edab57 Bart Van Assche 2026-12-29  2453  	struct mlx5_flow_handle *rule;
0f89aa512edab57 Bart Van Assche 2026-12-29  2454  	struct match_list match_head;
0f89aa512edab57 Bart Van Assche 2026-12-29  2455  	int version;
0f89aa512edab57 Bart Van Assche 2026-12-29  2456  	int err;
0f89aa512edab57 Bart Van Assche 2026-12-29  2457  	int i;
0f89aa512edab57 Bart Van Assche 2026-12-29  2458  
0f89aa512edab57 Bart Van Assche 2026-12-29  2459  	if (!check_valid_spec(spec))
0f89aa512edab57 Bart Van Assche 2026-12-29  2460  		return ERR_PTR(-EINVAL);
0f89aa512edab57 Bart Van Assche 2026-12-29  2461  
0f89aa512edab57 Bart Van Assche 2026-12-29  2462  	if (flow_act->fg && ft->autogroup.active)
0f89aa512edab57 Bart Van Assche 2026-12-29  2463  		return ERR_PTR(-EINVAL);
0f89aa512edab57 Bart Van Assche 2026-12-29  2464  
0f89aa512edab57 Bart Van Assche 2026-12-29  2465  	if (dest && dest_num <= 0)
0f89aa512edab57 Bart Van Assche 2026-12-29  2466  		return ERR_PTR(-EINVAL);
0f89aa512edab57 Bart Van Assche 2026-12-29  2467  
0f89aa512edab57 Bart Van Assche 2026-12-29  2468  	for (i = 0; i < dest_num; i++) {
0f89aa512edab57 Bart Van Assche 2026-12-29  2469  		if (!dest_is_valid(&dest[i], flow_act, ft))
0f89aa512edab57 Bart Van Assche 2026-12-29  2470  			return ERR_PTR(-EINVAL);
0f89aa512edab57 Bart Van Assche 2026-12-29  2471  	}
0f89aa512edab57 Bart Van Assche 2026-12-29  2472  	nested_down_read_ref_node(&ft->node, FS_LOCK_GRANDPARENT);
0f89aa512edab57 Bart Van Assche 2026-12-29  2473  	version = atomic_read(&ft->node.version);
0f89aa512edab57 Bart Van Assche 2026-12-29  2474  
0f89aa512edab57 Bart Van Assche 2026-12-29  2475  	/* Collect all fgs which has a matching match_criteria */
0f89aa512edab57 Bart Van Assche 2026-12-29  2476  	err = build_match_list(&match_head, ft, spec, flow_act->fg, false);
0f89aa512edab57 Bart Van Assche 2026-12-29  2477  	up_read_ref_node(&ft->node);
0f89aa512edab57 Bart Van Assche 2026-12-29  2478  	if (err)
0f89aa512edab57 Bart Van Assche 2026-12-29  2479  		return ERR_PTR(err);
0f89aa512edab57 Bart Van Assche 2026-12-29  2480  
0f89aa512edab57 Bart Van Assche 2026-12-29  2481  	rule = try_add_to_existing_fg(ft, &match_head.list, spec, flow_act, dest,
0f89aa512edab57 Bart Van Assche 2026-12-29  2482  				      dest_num, version);
0f89aa512edab57 Bart Van Assche 2026-12-29  2483  	free_match_list(&match_head, false);
0f89aa512edab57 Bart Van Assche 2026-12-29  2484  	if (!IS_ERR(rule) ||
0f89aa512edab57 Bart Van Assche 2026-12-29  2485  	    (PTR_ERR(rule) != -ENOENT && PTR_ERR(rule) != -EAGAIN))
0f89aa512edab57 Bart Van Assche 2026-12-29  2486  		return rule;
0f89aa512edab57 Bart Van Assche 2026-12-29  2487  
0f89aa512edab57 Bart Van Assche 2026-12-29  2488  	nested_down_write_ref_node(&ft->node, FS_LOCK_GRANDPARENT);
0f89aa512edab57 Bart Van Assche 2026-12-29 @2489  	return _mlx5_add_flow_rules_write_locked(ft, spec, flow_act, dest,
0f89aa512edab57 Bart Van Assche 2026-12-29  2490  						 dest_num, version, rule);
0f89aa512edab57 Bart Van Assche 2026-12-29  2491  }
0f89aa512edab57 Bart Van Assche 2026-12-29  2492  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

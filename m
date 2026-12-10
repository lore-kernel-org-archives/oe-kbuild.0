Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796930073;
	b=T1A3ua3alUlvwxii5GIRrH9mnY/NSCnHTSkpaVJqm8MIaSaNkCLjE8jICIrAIjxAF/tv
	 zyxsxHT2MYjYJIrazb688vxQI/WRDO3IlICLcBQ/yFvGB1QJaOpoysTB5/jh+L+0TfYmW
	 GT1kfHsQvaJM1q2Fn3PJxkGSIcEaKOFaNAGFKOgkVHt2X0XD4JfKUzffBlMNtfTYnDClh
	 HYYWJPraJlblrdIr62BbVuWGlMUHkmtSqDdkakc/A+hMDLZaKkJme1NQqe4bW6HMSxW/I
	 zH1kDl+d6LXSD7bthW7j3B8ooIvwYXOv/uNsopahYqPishOp84AtlYOKawJWdgfUrkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796930073;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=O21SFRmoBZINP2FW1/rtVW/kWDYrBBq2yS/dUc63qyk=;
	b=o4QSKLYP+dNKJko7vBj+f3HrQ4iNhWuWSFTLVrQVCa+yiNyiNNzTnF1RYB21awpa9h8j
	 UMqzTCSsEXqzcp8/NxZzFws3ux+PBssZJuTXckLKK9LK31SJ6ZaP1BlTBRSriW7JGR2OT
	 XIY2nQVX2Xg21HRAmVrqUC5ul0J9HCZi4MIQbmvv5c4vjaGuqAel6f6QHgiC7vjHJ1juK
	 FzOX756VucbGi3cWcZ4gdQMc5i/5Yr7Q3a1+bcdkrAJzlB7jgL6M+tj++HRDXFBfnBs1g
	 lDRRUcK+a1pByH1NWjBEtw9cuRqRXWpUEkZJ26/a8d1QMkzFczqjvcWN9NVQbiWUxCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=n0ZBLOwl;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01B24606A31A
	for <oe-kbuild@lists.linux.dev>; Thu, 10 Dec 2026 19:14:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01B24606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=n0ZBLOwl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796930073; x=1828466073;
  h=date:from:to:cc:subject:message-id;
  bh=O21SFRmoBZINP2FW1/rtVW/kWDYrBBq2yS/dUc63qyk=;
  b=n0ZBLOwlDpuLwEmv+i2z9iWs0kf+GZI17y/Do5+ee2c0NJHxF5wYkQwa
   aQm8fa/gY+mJF8bn20rpE01P27R3bjwUBCX3jk70Squ9NDWNJuZlPTa4I
   nYz5wlg80oVykX2AjbWPzOoi+8L9qqs+CdG37rfDzjEoJf1r6bPiEx2DG
   e2KQIurXsA2qB+VrBtLO+5xX62YlXc1HTjHDsnw6yvTf6f7UAGusx2YDh
   WnXcxIHl+Owqt9g4NqA8SXrzi4/yH4hOw/AxXJG/mS433RT6PqGs4TtCP
   72BMLaWRpA2/v6Kp4GM78TOZlL9whmothpLVfaWRyKvif1odOaCiPzKl/
   g==;
X-CSE-ConnectionGUID: tkg5kdxySuyHAD++kthUcg==
X-CSE-MsgGUID: 4Pp3LgqcQlWd2F+uc5HP3A==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5924484"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5924484"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 11:14:32 -0800
X-CSE-ConnectionGUID: fXe9HSIlT8+xC87zJN6gEA==
X-CSE-MsgGUID: na9DgNovRiGBPbw3MaI9Qg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="17624975"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa013.fm.intel.com with ESMTP; 10 Dec 2026 11:14:31 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbjb2-000000001bf-48yA;
	Thu, 10 Dec 2026 19:14:29 +0000
Date: Thu, 10 Dec 2026 20:13:55 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: [gourryinverse:b4/private-numa-nodes 43/67]
 mm/page_alloc.c:4811 check_retry_cpuset_zonelist() warn: bitwise AND
 condition is false here
Message-ID: <20261210200847.jaT3IOFk-lkp@intel.com>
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
CC: Gregory Price <gourry@gourry.net>
TO: "Gregory Price (Meta)" <gourry@gourry.net>

tree:   https://github.com/gourryinverse/linux b4/private-numa-nodes
head:   073f7bb43f961e6f5f27a6110365e3286a6981bc
commit: 44a83ba3078fe61284c2271dfce0825edb1bfccb [43/67] mm/page_alloc: relax a private request whose node becomes ineligible
:::::: branch date: 7 hours ago
:::::: commit date: 7 hours ago
config: sparc64-randconfig-2200-20261210 (https://download.01.org/0day-ci/archive/20261210/20261210200847.jaT3IOFk-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 406979eec14a856841b2ce5209d444744c77c601)
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261210200847.jaT3IOFk-lkp@intel.com/

smatch warnings:
mm/page_alloc.c:4811 check_retry_cpuset_zonelist() warn: bitwise AND condition is false here

vim +4811 mm/page_alloc.c

902b62810a57ba Vlastimil Babka      2017-07-06  4788  
44a83ba3078fe6 Gregory Price (Meta  2026-11-20  4789) static bool check_retry_cpuset_zonelist(gfp_t gfp, struct alloc_context *ac,
44a83ba3078fe6 Gregory Price (Meta  2026-11-20  4790) 					unsigned int cpuset_mems_cookie,
44a83ba3078fe6 Gregory Price (Meta  2026-11-20  4791) 					unsigned int zonelist_iter_cookie)
44a83ba3078fe6 Gregory Price (Meta  2026-11-20  4792) {
44a83ba3078fe6 Gregory Price (Meta  2026-11-20  4793) 	bool unreachable = alloc_constraints_unreachable(gfp, ac);
44a83ba3078fe6 Gregory Price (Meta  2026-11-20  4794) 
902b62810a57ba Vlastimil Babka      2017-07-06  4795  	/*
902b62810a57ba Vlastimil Babka      2017-07-06  4796  	 * When updating a task's mems_allowed or mempolicy nodemask, it is
902b62810a57ba Vlastimil Babka      2017-07-06  4797  	 * possible to race with parallel threads in such a way that our
902b62810a57ba Vlastimil Babka      2017-07-06  4798  	 * allocation can fail while the mask is being updated. If we are about
902b62810a57ba Vlastimil Babka      2017-07-06  4799  	 * to fail, check if the cpuset changed during allocation and if so,
44a83ba3078fe6 Gregory Price (Meta  2026-11-20  4800) 	 * retry. A zonelist rebuild is handled the same way. Use the cookies
44a83ba3078fe6 Gregory Price (Meta  2026-11-20  4801) 	 * from the start of the attempt, so that a change racing with the
44a83ba3078fe6 Gregory Price (Meta  2026-11-20  4802) 	 * reachability check above also retries with the constraints intact.
902b62810a57ba Vlastimil Babka      2017-07-06  4803  	 */
44a83ba3078fe6 Gregory Price (Meta  2026-11-20  4804) 	if (read_mems_allowed_retry(cpuset_mems_cookie) ||
44a83ba3078fe6 Gregory Price (Meta  2026-11-20  4805) 	    check_retry_zonelist(zonelist_iter_cookie))
902b62810a57ba Vlastimil Babka      2017-07-06  4806  		return true;
44a83ba3078fe6 Gregory Price (Meta  2026-11-20  4807) 	if (!unreachable)
902b62810a57ba Vlastimil Babka      2017-07-06  4808  		return false;
44a83ba3078fe6 Gregory Price (Meta  2026-11-20  4809) 
44a83ba3078fe6 Gregory Price (Meta  2026-11-20  4810) 	ac->nodemask = NULL;
44a83ba3078fe6 Gregory Price (Meta  2026-11-20 @4811) 	if (ac->alloc_flags & ALLOC_ZONELIST_PRIVATE) {
44a83ba3078fe6 Gregory Price (Meta  2026-11-20  4812) 		ac->alloc_flags &= ~ALLOC_ZONELIST_PRIVATE;
44a83ba3078fe6 Gregory Price (Meta  2026-11-20  4813) 		ac->zonelist = node_zonelist(ac->preferred_nid, gfp);
44a83ba3078fe6 Gregory Price (Meta  2026-11-20  4814) 	}
44a83ba3078fe6 Gregory Price (Meta  2026-11-20  4815) 	return true;
902b62810a57ba Vlastimil Babka      2017-07-06  4816  }
902b62810a57ba Vlastimil Babka      2017-07-06  4817  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

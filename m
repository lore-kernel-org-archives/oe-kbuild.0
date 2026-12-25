Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798227899;
	b=WtVZjyDEWrVdefaVqslfG2v+6RtFCodwMCMwcWpd0ALqtbO4rlUCQfuczkFAfBItY05L
	 THshD3I4+/W9Hoswh7uWFj3QNp9ANBV2eQOloL0tTqHHILzy1MSZofPFRmva8H2l1rgLK
	 w8ffKigBSR0CT8ng/vtEycheqjMVVAP3AUN8HeGGV9A/2gh/gvyRhn/5w5+MKJanxJf3v
	 1XpY61Or+bggZtegUisbynP/sYNW8gHDrGrP+rS/C5Ite0sFBhElWYQEFdhNnDWXiOx7/
	 FUPFEHbBt96ecb+d1fvXYWENetSvXUNZW5gi8je8/Mt2W3BOJOuodXNCU3UzSTfDnlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798227899;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=a71O11Yl1142tO0YXYMrbqm1PoeANfyiiIok1Q/qCNM=;
	b=V1/tm3noGgpuFH4qHT88UhDsj/pMoRhV5aiUxpjTzpsel11b5rYfQLvb6dCswq+Dq9E+
	 9Dlj/67ji6K6QwDOXiDviyRoOotVBOC6tmLIHPpmFTajdmTOVSS6z25ykoP8MXetUp/WW
	 s1C1GXEky+xhAUMbN0ua9NxevdiI6bA+SmcYkTgIWMMKf1aO5SGw+Iq6kcKodTSlomHS3
	 2Mwf/czGYCcnEGV6xPEsGEIwqi1VdzTKzX5giMNzOVxVS47HaiuydAyPA6l2t6jdztOVz
	 DpstMpauaP/9C6NjTFM+cdCurBHbVZmcswKo4B5lM6sPnxY/0Tqmb6Rkn5/+S/8xfJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=l0MZppbE;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DF2E606A31A
	for <oe-kbuild@lists.linux.dev>; Fri, 25 Dec 2026 19:44:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DF2E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=l0MZppbE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798227898; x=1829763898;
  h=date:from:to:cc:subject:message-id;
  bh=a71O11Yl1142tO0YXYMrbqm1PoeANfyiiIok1Q/qCNM=;
  b=l0MZppbElX+AdNVqUOTiPmXzjWDyES67NK5n6cw/r0Tw7b262GgCRAut
   lSpj6YV8vuhf0fnc462iDNfRdIKyDwkjA6ihrYPhlry7EhmfqObFlb9eF
   iFbrPylgnGpBsqx+VorGZu3nkIWpEN+nr42M39A5fqfHVR9/c0oJf6gm8
   8eTOYy2zeYmUWEesUc36gddfowXSt6Nowqy98hhiG2WjBDFvZwcX+74G4
   Jk3aeHzwviJ3L+nRPMQ5RIyqWp+Z/rrk06d5q43i0uj4IlXPTqoe1+Y2S
   PwkUldRm4PSCfYLZF4L81SPR13OffQjR/nbiDhJ+v8UBooAHACU9PRMyp
   A==;
X-CSE-ConnectionGUID: VqZZEo67T0iG0g6bP+3l+Q==
X-CSE-MsgGUID: t2LfoyKhTR2F7F6kXBkmmA==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7314401"
X-IronPort-AV: E=Sophos;i="6.29,127,1794902400"; 
   d="scan'208";a="7314401"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 25 Dec 2026 11:44:57 -0800
X-CSE-ConnectionGUID: 4RvyGtrwQmGrSpwKqmp5qQ==
X-CSE-MsgGUID: CweZGEDtSz2DaWDUJAiLmA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,127,1794902400"; 
   d="scan'208";a="17568719"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa009.jf.intel.com with ESMTP; 25 Dec 2026 11:44:56 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xhBDh-000000002ZT-3OiK;
	Fri, 25 Dec 2026 19:44:53 +0000
Date: Fri, 25 Dec 2026 20:44:44 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: [akpm-mm:mm-nonmm-unstable 17/29]
 fs/ocfs2/dlm/dlmmaster.c:3334 dlm_reset_mleres_owner() warn: inconsistent
 returns '&dlm->master_lock'.
Message-ID: <20261225204101.n1LANlj2-lkp@intel.com>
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
CC: David Hildenbrand <david@kernel.org>
CC: Andrew Morton <akpm@linux-foundation.org>
CC: Linux Memory Management List <linux-mm@kvack.org>
CC: mm-commits@vger.kernel.org
TO: Sasha Levin <sashal@kernel.org>
CC: Andrew Morton <akpm@linux-foundation.org>
CC: Linux Memory Management List <linux-mm@kvack.org>
CC: Joseph Qi <joseph.qi@linux.alibaba.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm.git mm-nonmm-unstable
head:   f25f1bf7666d8caa94132a39f4d7508745176405
commit: 974d059bcf50d70fb5c7691852c765884b15bf29 [17/29] ocfs2/dlm: fix lock order inversion in dlm_reset_mleres_owner()
:::::: branch date: 19 hours ago
:::::: commit date: 19 hours ago
config: hexagon-randconfig-2200-20261225 (https://download.01.org/0day-ci/archive/20261225/20261225204101.n1LANlj2-lkp@intel.com/config)
compiler: clang version 21.1.6 (https://github.com/llvm/llvm-project a832a5222e489298337fbb5876f8dcaf072c5cca)
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261225204101.n1LANlj2-lkp@intel.com/

smatch warnings:
fs/ocfs2/dlm/dlmmaster.c:3334 dlm_reset_mleres_owner() warn: inconsistent returns '&dlm->master_lock'.

vim +3334 fs/ocfs2/dlm/dlmmaster.c

6714d8e86bf443 Kurt Hackel   2005-12-15  3296  
c2cd4a44333034 Sunil Mushran 2009-02-26  3297  /*
c2cd4a44333034 Sunil Mushran 2009-02-26  3298   * Sets the owner of the lockres, associated to the mle, to UNKNOWN
c2cd4a44333034 Sunil Mushran 2009-02-26  3299   */
c2cd4a44333034 Sunil Mushran 2009-02-26  3300  static struct dlm_lock_resource *dlm_reset_mleres_owner(struct dlm_ctxt *dlm,
c2cd4a44333034 Sunil Mushran 2009-02-26  3301  					struct dlm_master_list_entry *mle)
c2cd4a44333034 Sunil Mushran 2009-02-26  3302  {
c2cd4a44333034 Sunil Mushran 2009-02-26  3303  	struct dlm_lock_resource *res;
c2cd4a44333034 Sunil Mushran 2009-02-26  3304  
c2cd4a44333034 Sunil Mushran 2009-02-26  3305  	/* Find the lockres associated to the mle and set its owner to UNK */
974d059bcf50d7 Sasha Levin   2026-12-19  3306  	res = __dlm_lookup_lockres_full(dlm, mle->mname, mle->mnamelen,
7141514b830773 Sunil Mushran 2009-02-26  3307  					mle->mnamehash);
c2cd4a44333034 Sunil Mushran 2009-02-26  3308  	if (res) {
c2cd4a44333034 Sunil Mushran 2009-02-26  3309  		spin_unlock(&dlm->master_lock);
c2cd4a44333034 Sunil Mushran 2009-02-26  3310  
c2cd4a44333034 Sunil Mushran 2009-02-26  3311  		spin_lock(&res->spinlock);
974d059bcf50d7 Sasha Levin   2026-12-19  3312  		if (res->state & DLM_LOCK_RES_DROPPING_REF) {
974d059bcf50d7 Sasha Levin   2026-12-19  3313  			spin_unlock(&res->spinlock);
974d059bcf50d7 Sasha Levin   2026-12-19  3314  			dlm_lockres_put(res);
974d059bcf50d7 Sasha Levin   2026-12-19  3315  			spin_lock(&dlm->master_lock);
974d059bcf50d7 Sasha Levin   2026-12-19  3316  			return NULL;
974d059bcf50d7 Sasha Levin   2026-12-19  3317  		}
974d059bcf50d7 Sasha Levin   2026-12-19  3318  
974d059bcf50d7 Sasha Levin   2026-12-19  3319  		/* move lockres onto recovery list */
c2cd4a44333034 Sunil Mushran 2009-02-26  3320  		dlm_set_lockres_owner(dlm, res, DLM_LOCK_RES_OWNER_UNKNOWN);
c2cd4a44333034 Sunil Mushran 2009-02-26  3321  		dlm_move_lockres_to_recovery_list(dlm, res);
c2cd4a44333034 Sunil Mushran 2009-02-26  3322  		spin_unlock(&res->spinlock);
c2cd4a44333034 Sunil Mushran 2009-02-26  3323  		dlm_lockres_put(res);
c2cd4a44333034 Sunil Mushran 2009-02-26  3324  
c2cd4a44333034 Sunil Mushran 2009-02-26  3325  		/* about to get rid of mle, detach from heartbeat */
c2cd4a44333034 Sunil Mushran 2009-02-26  3326  		__dlm_mle_detach_hb_events(dlm, mle);
c2cd4a44333034 Sunil Mushran 2009-02-26  3327  
c2cd4a44333034 Sunil Mushran 2009-02-26  3328  		/* dump the mle */
c2cd4a44333034 Sunil Mushran 2009-02-26  3329  		spin_lock(&dlm->master_lock);
c2cd4a44333034 Sunil Mushran 2009-02-26  3330  		__dlm_put_mle(mle);
c2cd4a44333034 Sunil Mushran 2009-02-26  3331  		spin_unlock(&dlm->master_lock);
c2cd4a44333034 Sunil Mushran 2009-02-26  3332  	}
c2cd4a44333034 Sunil Mushran 2009-02-26  3333  
c2cd4a44333034 Sunil Mushran 2009-02-26 @3334  	return res;
c2cd4a44333034 Sunil Mushran 2009-02-26  3335  }
c2cd4a44333034 Sunil Mushran 2009-02-26  3336  

:::::: The code at line 3334 was first introduced by commit
:::::: c2cd4a44333034203cb198915e2b75c3227d41bf ocfs2/dlm: Refactor dlm_clean_master_list()

:::::: TO: Sunil Mushran <sunil.mushran@oracle.com>
:::::: CC: Mark Fasheh <mfasheh@suse.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

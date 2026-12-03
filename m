Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796340933;
	b=IMnvmcPTQceFo8fQZbnDu1PgzNIpIPHS6Dk17vGgDi9Mx3UNNokK6YfCN/LrDTYQjscD
	 MNJ+juslZLVOG2hINgBGgUhzwEBEgFcuO8bMFiMxR9Tgw/nBrnpRAnDczOX2jaaV0G7Kj
	 co+j9nBtiUW+aneQtV23Rq7s0Ijoz7lsPeDEJ4U7CxuXRA4BcU2MkBDbP2k69ptnXTdvO
	 0Vn+4AWfqsfYbJnDZKTqTMjVsr55cNcp25KDgcwlhxPc/V+2C0WRCRRrb/G8oohsnxBHL
	 BpIwwIstOMY6H4MbtwQBcO/OIKRkyDJGJNHy5Fb46KlQE8WGtHqz4tY8JBkYUK0QHxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796340933;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=euR1vaY4ZUzMJaguVWz0xEoSheSdNzYcVk6+lJecnvw=;
	b=e7uTdpJ5GE5kC5RvHmTiX+J3GBXQ/L6/fgQ9qb7r7nQhMoU9VoUVZ1jQxrlXE1djABst
	 Y4YDniIip5U6rMi2qjzK59Up0YFq8DR6OvgMS021plqz8XE7fzMJH0P1Pb4n3QuUMXeYz
	 Jwe/D1drM7s/RHrti0vVq1Y0As3mfiWN/p/X21MFkrJzfn5mUx/4gtclxCH/NmScZH+Ei
	 uSLB3xAIC+msy8cdpu6z5Z1thNfpEctVrvZv5TYR9Z50g+vWNdMxiBZ6LeYr/fIKEVTV9
	 dT7QHmXzlGtTdv55S0Cocn9tQGcFSU5FvehLxIU7TkDidH/wY9eGUUOllXb0GHZKWtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EbSIxwcg;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0E0A606A322
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 23:35:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0E0A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EbSIxwcg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796340933; x=1827876933;
  h=date:from:to:cc:subject:message-id;
  bh=euR1vaY4ZUzMJaguVWz0xEoSheSdNzYcVk6+lJecnvw=;
  b=EbSIxwcgCFgb2Nu7vFKBJpnlzbpgq5CJG2pxPGH9Bo1snj0FNDFhiohr
   isMj/3CaQG3TpWgGfW85UlJ+TfD5Uxr8AwJUMi/o9TYFiy/ncZO035Y+2
   N9PNjBe+gALmc51rHxTdUBzZ3xsU08z9GLt0wmrFsruYW5agRHtTgB4SX
   E0OF0qMOrNCpfDq4tZ6u29nIbuTpbCfhFSAxRasnQDn2xYeTSCMsifHBy
   KGqoU7aD6YemOratR3MFq8GNhJWaJiNSOz2KMOyV9WRJoycsu6Wcctdt6
   h97zLn6r4Fqd0jog3L0rSYXaJJNzFrAn7Pu2rQGrdHM5A1U+Jn+lNiHIc
   A==;
X-CSE-ConnectionGUID: dUf17HMMTAKJyjv0cgDCnw==
X-CSE-MsgGUID: 9Tx20rhxQcCZRmdafNjDXg==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5221382"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5221382"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 15:35:32 -0800
X-CSE-ConnectionGUID: 3pr+KBN8Sd6DZbjISLL4xQ==
X-CSE-MsgGUID: vDhFJ1+7QGi6oUP4tDOotg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14140803"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa001.jf.intel.com with ESMTP; 03 Dec 2026 15:35:31 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZGKm-0000000043C-3Hiw;
	Thu, 03 Dec 2026 23:35:28 +0000
Date: Fri, 04 Dec 2026 00:35:25 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [linux-next:master 11263/15362]
 drivers/gpu/drm/msm/adreno/adreno_snapshot.h:408:43: sparse: sparse:
 Initializer entry defined twice
Message-ID: <20261204003204.rkRCZnrq-lkp@intel.com>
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
:::::: Manual check reason: "sparse: Initializer entry defined twice"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: Rob Clark <robin.clark@oss.qualcomm.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
head:   0b5bb03d26a268f2606e3f574b277a1105136328
commit: b5048f371c35fe55a738130373eaecc6a8472b99 [11263/15362] drm/msm/a8xx: devcoredump state capture support
:::::: branch date: 4 hours ago
:::::: commit date: 5 days ago
config: powerpc-randconfig-r2310-20261203 (https://download.01.org/0day-ci/archive/20261204/20261204003204.rkRCZnrq-lkp@intel.com/config)
compiler: powerpc-linux-gcc (GCC) 10.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204003204.rkRCZnrq-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261204003204.rkRCZnrq-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   drivers/gpu/drm/msm/adreno/a8xx_gpu_state.c: note: in included file:
>> drivers/gpu/drm/msm/adreno/adreno_snapshot.h:408:43: sparse: sparse: Initializer entry defined twice
   drivers/gpu/drm/msm/adreno/adreno_snapshot.h:408:43: sparse:   also defined here
   drivers/gpu/drm/msm/adreno/adreno_snapshot.h:409:21: sparse: sparse: Initializer entry defined twice
   drivers/gpu/drm/msm/adreno/adreno_snapshot.h:409:21: sparse:   also defined here
>> drivers/gpu/drm/msm/adreno/a8xx_gpu_state.c:1217:17: sparse: sparse: Initializer entry defined twice
   drivers/gpu/drm/msm/adreno/a8xx_gpu_state.c:1217:17: sparse:   also defined here

vim +408 drivers/gpu/drm/msm/adreno/adreno_snapshot.h

b5048f371c35fe5 Rob Clark 2026-11-09  390  
b5048f371c35fe5 Rob Clark 2026-11-09  391  static struct adreno_snapshot_sect
b5048f371c35fe5 Rob Clark 2026-11-09  392  __snapshot_sect_init(struct adreno_gpu_state *state, uint16_t id, size_t extra_sz,
b5048f371c35fe5 Rob Clark 2026-11-09  393  		     void *sect_hdr, size_t sect_hdr_sz, const char *func, int line)
b5048f371c35fe5 Rob Clark 2026-11-09  394  {
b5048f371c35fe5 Rob Clark 2026-11-09  395  	/* A few section types have no section header: */
b5048f371c35fe5 Rob Clark 2026-11-09  396  	switch (id) {
b5048f371c35fe5 Rob Clark 2026-11-09  397  	case ADRENO_SNAPSHOT_SECTION_REGS_V2:
b5048f371c35fe5 Rob Clark 2026-11-09  398  		sect_hdr_sz = 0;
b5048f371c35fe5 Rob Clark 2026-11-09  399  		break;
b5048f371c35fe5 Rob Clark 2026-11-09  400  	default:
b5048f371c35fe5 Rob Clark 2026-11-09  401  		break;
b5048f371c35fe5 Rob Clark 2026-11-09  402  	}
b5048f371c35fe5 Rob Clark 2026-11-09  403  
b5048f371c35fe5 Rob Clark 2026-11-09  404  	pr_debug("%s:%d: snapshot_sect(id=%04x, extra_sz=%zu, sect_hdr_sz=%zu)\n",
b5048f371c35fe5 Rob Clark 2026-11-09  405  		 func, line, id, extra_sz, sect_hdr_sz);
b5048f371c35fe5 Rob Clark 2026-11-09  406  
b5048f371c35fe5 Rob Clark 2026-11-09  407  	size_t sz = sizeof(struct adreno_snapshot_section_header) + sect_hdr_sz + extra_sz;
b5048f371c35fe5 Rob Clark 2026-11-09 @408  	struct adreno_state_memobj *obj = kzalloc_obj(*obj);
b5048f371c35fe5 Rob Clark 2026-11-09  409  	void *ptr = kvzalloc(sz, GFP_KERNEL);
b5048f371c35fe5 Rob Clark 2026-11-09  410  
b5048f371c35fe5 Rob Clark 2026-11-09  411  	if (!obj || !ptr) {
b5048f371c35fe5 Rob Clark 2026-11-09  412  		kfree(obj);
b5048f371c35fe5 Rob Clark 2026-11-09  413  		kvfree(ptr);
b5048f371c35fe5 Rob Clark 2026-11-09  414  		return (struct adreno_snapshot_sect){};
b5048f371c35fe5 Rob Clark 2026-11-09  415  	}
b5048f371c35fe5 Rob Clark 2026-11-09  416  
b5048f371c35fe5 Rob Clark 2026-11-09  417  	obj->ptr = ptr;
b5048f371c35fe5 Rob Clark 2026-11-09  418  
b5048f371c35fe5 Rob Clark 2026-11-09  419  	list_add_tail(&obj->node, &state->objs);
b5048f371c35fe5 Rob Clark 2026-11-09  420  
b5048f371c35fe5 Rob Clark 2026-11-09  421  	/* Common snapshot section header: */
b5048f371c35fe5 Rob Clark 2026-11-09  422  	struct adreno_snapshot_section_header *hdr = ptr;
b5048f371c35fe5 Rob Clark 2026-11-09  423  	hdr->magic = SNAPSHOT_SECTION_MAGIC;
b5048f371c35fe5 Rob Clark 2026-11-09  424  	hdr->id = id;
b5048f371c35fe5 Rob Clark 2026-11-09  425  	/* size filled out in __snapshot_sect_fini() */
b5048f371c35fe5 Rob Clark 2026-11-09  426  	ptr += sizeof(*hdr);
b5048f371c35fe5 Rob Clark 2026-11-09  427  
b5048f371c35fe5 Rob Clark 2026-11-09  428  	/* Section type header: */
b5048f371c35fe5 Rob Clark 2026-11-09  429  	memcpy(ptr, sect_hdr, sect_hdr_sz);
b5048f371c35fe5 Rob Clark 2026-11-09  430  	ptr += sect_hdr_sz;
b5048f371c35fe5 Rob Clark 2026-11-09  431  
b5048f371c35fe5 Rob Clark 2026-11-09  432  	return (struct adreno_snapshot_sect) {
b5048f371c35fe5 Rob Clark 2026-11-09  433  		.obj = obj,
b5048f371c35fe5 Rob Clark 2026-11-09  434  		.cur = ptr,
b5048f371c35fe5 Rob Clark 2026-11-09  435  		.end = ptr + extra_sz,
b5048f371c35fe5 Rob Clark 2026-11-09  436  	};
b5048f371c35fe5 Rob Clark 2026-11-09  437  }
b5048f371c35fe5 Rob Clark 2026-11-09  438  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

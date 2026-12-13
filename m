Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797127638;
	b=FhT01GTXis69tHFTe0KjFFptbAm2YDWxUYzAbMS5g8sosKSvBCVZjaUkYFa18ynvuZG+
	 N6mvkoa8RP1qvHdzpdDVmnQ7XANctWQ2DTNE3PpYOH0ZsThTrD+bcduntNbapDawIi8pW
	 Z20gLNeYf34XAYktKdYavsv3PnDYx9cX0NmmrlFLUvBeUXXssDH0ozhEsy0vwNWAUOx0R
	 aJn9d+oEfH1P7NBp91jh8J9A/4xQJueLvElnxRyX/hlgtS5864uv+D8Higs8gXXvpj7Ep
	 qj/xHQ11qvT0QD8tzTjbWTTzwua26B0oL4qPhlTbcZFnCjrFg4Yaed8eeRMw82CtfOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797127638;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=klKLN3i2GNPqZuUGN+vd3pWae1Ow1947hjactV1c4dg=;
	b=yFHIEK/ofJOsINITvOI/3JjXlS66y5EFSqbgn9c76sNBPhtH+iqbLjvareWb5c46z5RA
	 8MDeBmqSPzfzhqwPY1RkzWlTCqlDXH9d3zghiyZADP0tP0z8viTPSPCBHcI7Yew+rns/3
	 9C51Y6xu90vcPozCMkiDhpzNPkjYsRQeKVmBMJFPtm4gqndoUxdI6XfAZAgc5WWkmjzjP
	 e7seBpUV0iZXJhEuirE0P4Kv+LrLbXeoRbw/AaxHXk10DX8XXQFPfp1+rY6tsYxtN9wdR
	 S3jsEKPhcOBqItdoEIDUwG4XhJV+ZUvtmQqLkhxmtyB31Jz3u6AHPJT2lW9xjzBG4hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=l+jBMEX4;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89573606A31A
	for <oe-kbuild@lists.linux.dev>; Sun, 13 Dec 2026 02:07:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89573606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=l+jBMEX4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797127638; x=1828663638;
  h=date:from:to:cc:subject:message-id;
  bh=klKLN3i2GNPqZuUGN+vd3pWae1Ow1947hjactV1c4dg=;
  b=l+jBMEX4CAsz5Kr78bp2taU18sVNCR3zuftjD/SfIFba/2R5XzHA1N6b
   Kl9W7QrGyASsWGDlqWY9F98oMce0WEVQT4iwSbTIWeAS+TQKDHyhb6DVg
   kdT+7FviTmpz3berNr+ZqSuLdHsEpPrnAyltd18wS5eOlhC663QdzyTOb
   IH8dl5M9szb2YJMUgWIUQQ0CSkNgJGtZoKTD1qBQ+KFrF6Ihk2Dl8CNh3
   5Y0t2rM8/etK1hLgV3TNZuxk2kRfFITFDZ7RPeoWrpjWBXAg9GEAHmbcf
   8n5+7vIcYJQ9dZM2FpYbWb+z4RVTslw6/IdlS88PYIAKv71vt4X5N3B1T
   g==;
X-CSE-ConnectionGUID: 3cIQQR7hTu+OS1K6RbjPeg==
X-CSE-MsgGUID: PoCEUXxSTam1ENVNhLVhHQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11994"; a="6070503"
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="6070503"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 18:07:17 -0800
X-CSE-ConnectionGUID: j1lho8vHQNW0zN68aAZhWQ==
X-CSE-MsgGUID: Eqn60iXvSrugjniiYi1o4g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="17972566"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa011.fm.intel.com with ESMTP; 12 Dec 2026 18:07:16 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcYzZ-000000002JV-3Bv0;
	Sun, 13 Dec 2026 02:07:13 +0000
Date: Sun, 13 Dec 2026 03:07:03 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: [kkdwivedi:typed-arena 8/16] kernel/bpf/arena.c:1192:25-26:
 WARNING: Use struct_size
Message-ID: <20261213030050.U7fnTWH3-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: Kumar Kartikeya Dwivedi <memxor@gmail.com>

tree:   https://github.com/kkdwivedi/linux typed-arena
head:   d1c1d9f490cbad527052c0f63a883ce1e5651198
commit: edb74e63210800b96b89930267c1f8f92f5436bb [8/16] bpf: Back typed arenas with kernel-only regions and scratch mappings
:::::: branch date: 4 hours ago
:::::: commit date: 21 hours ago
config: alpha-randconfig-r2109-20261213 (https://download.01.org/0day-ci/archive/20261213/20261213030050.U7fnTWH3-lkp@intel.com/config)
compiler: alpha-linux-gcc (GCC) 11.5.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261213030050.U7fnTWH3-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> kernel/bpf/arena.c:1192:25-26: WARNING: Use struct_size

vim +1192 kernel/bpf/arena.c

edb74e63210800b Kumar Kartikeya Dwivedi 2026-12-12  1176  
edb74e63210800b Kumar Kartikeya Dwivedi 2026-12-12  1177  static int typed_init(struct typed_region *r, u32 size)
edb74e63210800b Kumar Kartikeya Dwivedi 2026-12-12  1178  {
edb74e63210800b Kumar Kartikeya Dwivedi 2026-12-12  1179  	unsigned long start, words;
edb74e63210800b Kumar Kartikeya Dwivedi 2026-12-12  1180  	int err;
edb74e63210800b Kumar Kartikeya Dwivedi 2026-12-12  1181  
edb74e63210800b Kumar Kartikeya Dwivedi 2026-12-12  1182  	r->ta.slot_shift = order_base_2(size);
edb74e63210800b Kumar Kartikeya Dwivedi 2026-12-12  1183  	r->ta.chunk_shift = max_t(u8, r->ta.slot_shift, PAGE_SHIFT);
edb74e63210800b Kumar Kartikeya Dwivedi 2026-12-12  1184  	words = BITS_TO_LONGS(typed_nr_units(r));
edb74e63210800b Kumar Kartikeya Dwivedi 2026-12-12  1185  	r->busy = kvcalloc(4 * words, sizeof(*r->busy), GFP_KERNEL_ACCOUNT);
edb74e63210800b Kumar Kartikeya Dwivedi 2026-12-12  1186  	r->owned_pts = kvcalloc(SZ_2G / PMD_SIZE, sizeof(*r->owned_pts), GFP_KERNEL_ACCOUNT);
edb74e63210800b Kumar Kartikeya Dwivedi 2026-12-12  1187  	if (!r->busy || !r->owned_pts)
edb74e63210800b Kumar Kartikeya Dwivedi 2026-12-12  1188  		return -ENOMEM;
edb74e63210800b Kumar Kartikeya Dwivedi 2026-12-12  1189  	r->allocated = r->busy + words;
edb74e63210800b Kumar Kartikeya Dwivedi 2026-12-12  1190  	r->pending = r->allocated + words;
edb74e63210800b Kumar Kartikeya Dwivedi 2026-12-12  1191  	r->draining = r->pending + words;
edb74e63210800b Kumar Kartikeya Dwivedi 2026-12-12 @1192  	r->fixed_mem = sizeof(*r) + 4 * words * sizeof(*r->busy) +
edb74e63210800b Kumar Kartikeya Dwivedi 2026-12-12  1193  		       SZ_2G / PMD_SIZE * sizeof(*r->owned_pts) +
edb74e63210800b Kumar Kartikeya Dwivedi 2026-12-12  1194  		       PAGE_SIZE + bpf_typed_arena_chunk(&r->ta);
edb74e63210800b Kumar Kartikeya Dwivedi 2026-12-12  1195  
edb74e63210800b Kumar Kartikeya Dwivedi 2026-12-12  1196  	err = typed_page_records(r);
edb74e63210800b Kumar Kartikeya Dwivedi 2026-12-12  1197  	if (err)
edb74e63210800b Kumar Kartikeya Dwivedi 2026-12-12  1198  		return err;
edb74e63210800b Kumar Kartikeya Dwivedi 2026-12-12  1199  
edb74e63210800b Kumar Kartikeya Dwivedi 2026-12-12  1200  	r->vm = get_vm_area_align(SZ_2G, SZ_2G, VM_SPARSE);
edb74e63210800b Kumar Kartikeya Dwivedi 2026-12-12  1201  	if (!r->vm)
edb74e63210800b Kumar Kartikeya Dwivedi 2026-12-12  1202  		return -ENOMEM;
edb74e63210800b Kumar Kartikeya Dwivedi 2026-12-12  1203  	start = (unsigned long)r->vm->addr;
edb74e63210800b Kumar Kartikeya Dwivedi 2026-12-12  1204  	err = arena_populate_upper_levels(start, start + SZ_2G);
edb74e63210800b Kumar Kartikeya Dwivedi 2026-12-12  1205  	if (err)
edb74e63210800b Kumar Kartikeya Dwivedi 2026-12-12  1206  		return err;
edb74e63210800b Kumar Kartikeya Dwivedi 2026-12-12  1207  
edb74e63210800b Kumar Kartikeya Dwivedi 2026-12-12  1208  	/*
edb74e63210800b Kumar Kartikeya Dwivedi 2026-12-12  1209  	 * From here on all PMD entries can be walked, even if creation
edb74e63210800b Kumar Kartikeya Dwivedi 2026-12-12  1210  	 * fails. NULL dereferences land in slot zero. Give that section a
edb74e63210800b Kumar Kartikeya Dwivedi 2026-12-12  1211  	 * private table so one stray access cannot claim the whole section.
edb74e63210800b Kumar Kartikeya Dwivedi 2026-12-12  1212  	 */
edb74e63210800b Kumar Kartikeya Dwivedi 2026-12-12  1213  	err = typed_alloc_scratch(r);
edb74e63210800b Kumar Kartikeya Dwivedi 2026-12-12  1214  	if (err)
edb74e63210800b Kumar Kartikeya Dwivedi 2026-12-12  1215  		return err;
edb74e63210800b Kumar Kartikeya Dwivedi 2026-12-12  1216  	r->ta.base = r->vm->addr;
edb74e63210800b Kumar Kartikeya Dwivedi 2026-12-12  1217  	atomic64_add(r->fixed_mem, &r->arena->typed_arena_mem);
edb74e63210800b Kumar Kartikeya Dwivedi 2026-12-12  1218  	if (!typed_get_pt(r, start, true))
edb74e63210800b Kumar Kartikeya Dwivedi 2026-12-12  1219  		return -ENOMEM;
edb74e63210800b Kumar Kartikeya Dwivedi 2026-12-12  1220  	return xa_insert(&typed_regions, start >> ilog2(SZ_2G), r, GFP_KERNEL_ACCOUNT);
edb74e63210800b Kumar Kartikeya Dwivedi 2026-12-12  1221  }
edb74e63210800b Kumar Kartikeya Dwivedi 2026-12-12  1222  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798585606;
	b=3PYeMtJiRBc9u7uUAeqZG2QyD0/0yktu+16/PhM59ltBi18MkfZi5l2RSHUKyNpZtn5U
	 Y/sDzs12MBCg7xAmdtZOJMo+rZMzg1MrGmjHoRJhWlH4hcmlESc46k6RI6jl61cQm3Oi8
	 1krcbs78NTOhhYoxEEcVuXlkc/LCH/cLqZOQXBTOLAz46UmfISwHYdGBgXew2Y7mkhd/B
	 EASnzkmTdrFmv89lCKrr+rX3s22qlkL3qTKFG/FFAg1Xg7nvZZKteTHUPacNakIlbpmKC
	 dmvWEchzmaWlcqu6yh/M/1hUczRRXRIyDecQ1A/QOCtGRzJ2tEGhf7OFKEkb3MmLk/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798585606;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=XKgVnZcSOKufIenjKoQhyrTZCvmCHym0sTyy7MFWoJM=;
	b=jWY+FU6Ar6hvRp7zf91k4kVevw9VxvwymyioQchhYkYJ/kZ+/kmOs1R4NMkxaHbbHO2+
	 lmTYzDZrHc/HWI+XMGPd6a5XR1WxuahIY8u+DPPFst2Nq4/wejtBj10kv8AX+1Gib+neU
	 lTxI8rzDG/El8GM89rmPwJupIjnI02EkT8IVKJ6bP8lpH2RtoMJS1Abr7SRZ8iHa+hbs8
	 EW3v+lD1BtYGQn+bjYu5hoSiOL6dha7snWaDhnX5hkQp/HEEq0KJZ7eQ+LEIsfB6HcTwj
	 3Vup5ObMO0im6/x7ryxFtySYeHUhmD8l/IZZs6B5dQFGDUjd4TLf58ehbu3zcueazCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iaV8E+Ea;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB22A606A682
	for <oe-kbuild@lists.linux.dev>; Tue, 29 Dec 2026 23:06:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB22A606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iaV8E+Ea
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798585606; x=1830121606;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=anq4VwgySCfHY/kDlUHJlgP1vVpzHEmWXhTVZskDr+E=;
  b=iaV8E+EaAzttqkl5t5sg1kZOI1nhxo0Nsw/pk4CWnEn0cLdolwc/q0Jp
   1nbMPNlerXcu1chRVEGusjbzTDUPX5mg6mCjb7ttBghIeuaExe6Jk3Biz
   BrvrmKy66MoIdlj04n7xui6xmA0lblBmIpPx/vEeRqZ+GCtOnQXaF/qPQ
   EYTzqfJlFYVz27J/4iHIqLfQheHNYqoECZo5otCiHVGHbPsQQSUb+6jtx
   8q7TRzFbWz3HKZXhkkfFZukrN8pNPpXWU9EbgdM+2gtz2o3BLz2djZy1p
   sZYDoVT7SdKxFHblZzAcWtjFqR93b5GGkzSykE5jrkv78aKzseS8tNY8X
   Q==;
X-CSE-ConnectionGUID: 5eD81c44TRmUZoScUNvXOw==
X-CSE-MsgGUID: cighT+LEQNqGuxpoPDErFg==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="2264681"
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="2264681"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 15:06:34 -0800
X-CSE-ConnectionGUID: UnK1zu+TSTe2abbuAsgqZg==
X-CSE-MsgGUID: LDkNEqfeRUCi2lwUGHJkXg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="22509570"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa013.fm.intel.com with ESMTP; 29 Dec 2026 15:06:33 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xigH0-000000004Oz-3ns6;
	Tue, 29 Dec 2026 23:06:30 +0000
Date: Wed, 30 Dec 2026 00:05:52 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/gpu/drm/xe/xe_sriov_pf_provision.c:59:1-20:
 pf_unprovision_vfs() asserts xe_sriov_pf_master_mutex(xe) is held but lacks
 __must_hold(xe_sriov_pf_master_mutex(xe)) or
 __must_hold_shared(xe_sriov_pf_master_mutex(xe))
Message-ID: <20261230000445.3YrEkcZy-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
CC: "Piotr Pi=C3=B3rkowski" <piotr.piorkowski@intel.com>
CC: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git =
master
head:   ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
commit: eb1980e4220b3a2c94d9bbf1ed5aefd4235cff72 drm/xe/pf: Change provisio=
ning mode under mutex
date:   7 weeks ago
:::::: branch date: 29 hours ago
:::::: commit date: 7 weeks ago
config: x86_64-randconfig-2100-20261228 (https://download.01.org/0day-ci/ar=
chive/20261230/20261230000445.3YrEkcZy-lkp@intel.com/config)
compiler: gcc-13 (Debian 13.3.0-16) 13.3.0

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Fixes: eb1980e4220b ("drm/xe/pf: Change provisioning mode under mutex")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261230000445.3YrEkcZy-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/gpu/drm/xe/xe_sriov_pf_provision.c:59:1-20: pf_unprovision_vfs()=
 asserts xe_sriov_pf_master_mutex(xe) is held but lacks __must_hold(xe_srio=
v_pf_master_mutex(xe)) or __must_hold_shared(xe_sriov_pf_master_mutex(xe))
   drivers/gpu/drm/xe/xe_sriov_pf_provision.c:119:1-20: pf_reprovision_defa=
ult() asserts xe_sriov_pf_master_mutex(xe) is held but lacks __must_hold(xe=
_sriov_pf_master_mutex(xe)) or __must_hold_shared(xe_sriov_pf_master_mutex(=
xe))
   drivers/gpu/drm/xe/xe_sriov_pf_provision.c:393:1-20: pf_bulk_apply_prior=
ity() asserts xe_sriov_pf_master_mutex(xe) is held but lacks __must_hold(xe=
_sriov_pf_master_mutex(xe)) or __must_hold_shared(xe_sriov_pf_master_mutex(=
xe))

vim +59 drivers/gpu/drm/xe/xe_sriov_pf_provision.c

a5efeaf8a1dbb00 Michal Wajdeczko 2025-10-15  52 =20
a5efeaf8a1dbb00 Michal Wajdeczko 2025-10-15  53  static void pf_unprovision=
_vfs(struct xe_device *xe, unsigned int num_vfs)
a5efeaf8a1dbb00 Michal Wajdeczko 2025-10-15  54  {
a5efeaf8a1dbb00 Michal Wajdeczko 2025-10-15  55  	struct xe_gt *gt;
a5efeaf8a1dbb00 Michal Wajdeczko 2025-10-15  56  	unsigned int id;
a5efeaf8a1dbb00 Michal Wajdeczko 2025-10-15  57  	unsigned int n;
a5efeaf8a1dbb00 Michal Wajdeczko 2025-10-15  58 =20
eb1980e4220b3a2 Michal Wajdeczko 2026-10-27 @59  	lockdep_assert_held(xe_sr=
iov_pf_master_mutex(xe));
eb1980e4220b3a2 Michal Wajdeczko 2026-10-27  60 =20
a5efeaf8a1dbb00 Michal Wajdeczko 2025-10-15  61  	for_each_gt(gt, xe, id)
a5efeaf8a1dbb00 Michal Wajdeczko 2025-10-15  62  		for (n =3D 1; n <=3D num=
_vfs; n++)
eb1980e4220b3a2 Michal Wajdeczko 2026-10-27  63  			xe_gt_sriov_pf_config_r=
elease_locked(gt, n, true);
a5efeaf8a1dbb00 Michal Wajdeczko 2025-10-15  64  }
a5efeaf8a1dbb00 Michal Wajdeczko 2025-10-15  65 =20

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

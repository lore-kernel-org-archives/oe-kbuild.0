Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798581250;
	b=FTnpOvl6i+3QpZj1s6lVP6wzMGArIFzX1IAZJj02FMUYHVMA6Z3fp3Ga5ZVICM1xEn+Z
	 WgOw/ND1d8/NcIdZ6qzkoEzUy0XO531stvX7eAxPUgOzZmeaQktBHZjaYlTUlw4uDZ4R+
	 Sfijsp4atnfdzby+whlGOzMKFwMYGCAeslbt7ZA2zKWsAb3IRJ6JZDYzqmEAcFetdmvzX
	 yvCtWrXemDO3qWEd6YFo26FNJ0ONK24JxzVdGmVa/gxrrNaZIsEl9ptDYxVfqT51NL4tW
	 bq2oTz6thxZ5vsL5EIPsXOtlDZt5elOiC29zlTk3ZVAC6MqfAnx6JBCc2IZLUwkOnNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798581250;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=xCox/ii9T6Rl4ewiZ9P9D1actyE0/FxlvIHZaUzrid4=;
	b=Uv9BU95+uUkWij5BDBmsrztujOArWiSqI2n7nnQjiDecAbVOH8LgovI3lUhHq688Bg6x
	 CG/lcJVBl0W2cl18udK33vBjHuJnSFiiuMIzBKNocwI1evawqA1zqOefsjZmqINE0Amn3
	 uU2FbV8M4d+rLgDF3rDglSpzMZVd3eLJ5LCdgbUVaC+bX1gYxALPs/n6GzLTjOd/HD2Rr
	 ryKJC7Sc+0IDtAk8lpFihOFjiDQzdmwdrdQjtLubD5dQ9H3YJUKV7lH3OUlEFzgVFwW37
	 1YWRXeTYSUKC8Gwn/X4dQCFMe+Tvt9ej1rz95yzKh4isvoYSwq9ULryxKF9m0InaQCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XiHEpqQz;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43AA6606A31F
	for <oe-kbuild@lists.linux.dev>; Tue, 29 Dec 2026 21:54:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43AA6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XiHEpqQz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798581250; x=1830117250;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=xCox/ii9T6Rl4ewiZ9P9D1actyE0/FxlvIHZaUzrid4=;
  b=XiHEpqQzQnbiNBLkHVvMI5EvVjtVcz7hp2N9Fn9vOTQ+L7oT0J4G6pjU
   GheV+btQJKeTZrjyqxEoAa6KBczQjRmyZ/T97zQeAyZr8qQ66U/M0PBHO
   JF/WV9iZhn9rl5vDbTW96C1SHnlvFEvXB2MKWiQGmZ2k+O0ffdS6D+NDp
   LEwMxGyWWF11byn+ROjh9kllDyHTw082123zAPBZrcrrLftcjmqjSUeNn
   RbKOg0Pf2VEhk9IQSNp1GXhj5H9fcum43ewNTvlkMjZKpiGFgAAAvkYb6
   MAiSQ+XxfA5hbzMA65ocgDtzETjgio6NQttD5bjL6MnVO37ZMfTtgvoF7
   A==;
X-CSE-ConnectionGUID: NZzS6u2xT26ycjH4Ip5riw==
X-CSE-MsgGUID: 9kDAQQgPSFWkZwf+8xhqtQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7514690"
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="7514690"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 13:54:09 -0800
X-CSE-ConnectionGUID: 7FxB5QioRrWXQMLJLTv9Mg==
X-CSE-MsgGUID: DjncFOHuSjmORS5HLhGskQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="20527966"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa004.fm.intel.com with ESMTP; 29 Dec 2026 13:54:08 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xif8v-000000004MD-1Qyq;
	Tue, 29 Dec 2026 21:54:05 +0000
Date: Tue, 29 Dec 2026 22:53:10 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/gpu/drm/xe/xe_sriov_pf_provision.c:387:1-20:
 pf_bulk_apply_priority() asserts xe_sriov_pf_master_mutex(xe) is held but
 lacks __must_hold(xe_sriov_pf_master_mutex(xe)) or
 __must_hold_shared(xe_sriov_pf_master_mutex(xe))
Message-ID: <20261229224301.VVghQj37-lkp@intel.com>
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
commit: 86753d67f43b53806c823a17bfd599f5e102916b drm/xe/pf: Split the bulk =
priority provisioning function
date:   7 weeks ago
:::::: branch date: 28 hours ago
:::::: commit date: 7 weeks ago
config: x86_64-randconfig-2100-20261228 (https://download.01.org/0day-ci/ar=
chive/20261229/20261229224301.VVghQj37-lkp@intel.com/config)
compiler: gcc-13 (Debian 13.3.0-16) 13.3.0

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Fixes: 86753d67f43b ("drm/xe/pf: Split the bulk priority provisioning fun=
ction")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261229224301.VVghQj37-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
   drivers/gpu/drm/xe/xe_sriov_pf_provision.c:115:1-20: pf_reprovision_defa=
ult() asserts xe_sriov_pf_master_mutex(xe) is held but lacks __must_hold(xe=
_sriov_pf_master_mutex(xe)) or __must_hold_shared(xe_sriov_pf_master_mutex(=
xe))
>> drivers/gpu/drm/xe/xe_sriov_pf_provision.c:387:1-20: pf_bulk_apply_prior=
ity() asserts xe_sriov_pf_master_mutex(xe) is held but lacks __must_hold(xe=
_sriov_pf_master_mutex(xe)) or __must_hold_shared(xe_sriov_pf_master_mutex(=
xe))

vim +387 drivers/gpu/drm/xe/xe_sriov_pf_provision.c

23ceec1e037b70c Michal Wajdeczko 2025-10-30  378 =20
86753d67f43b538 Michal Wajdeczko 2026-10-27  379  static int pf_bulk_apply_=
priority(struct xe_device *xe, u32 prio)
23ceec1e037b70c Michal Wajdeczko 2025-10-30  380  {
23ceec1e037b70c Michal Wajdeczko 2025-10-30  381  	bool sched_if_idle;
23ceec1e037b70c Michal Wajdeczko 2025-10-30  382  	struct xe_gt *gt;
23ceec1e037b70c Michal Wajdeczko 2025-10-30  383  	unsigned int id;
23ceec1e037b70c Michal Wajdeczko 2025-10-30  384  	int result =3D 0;
23ceec1e037b70c Michal Wajdeczko 2025-10-30  385  	int err;
23ceec1e037b70c Michal Wajdeczko 2025-10-30  386 =20
86753d67f43b538 Michal Wajdeczko 2026-10-27 @387  	lockdep_assert_held(xe_s=
riov_pf_master_mutex(xe));
86753d67f43b538 Michal Wajdeczko 2026-10-27  388 =20
23ceec1e037b70c Michal Wajdeczko 2025-10-30  389  	/*
23ceec1e037b70c Michal Wajdeczko 2025-10-30  390  	 * Currently, priority c=
hanges that involves VFs are only allowed using
23ceec1e037b70c Michal Wajdeczko 2025-10-30  391  	 * the 'sched_if_idle' p=
olicy KLV, so only LOW and NORMAL are supported.
23ceec1e037b70c Michal Wajdeczko 2025-10-30  392  	 */
23ceec1e037b70c Michal Wajdeczko 2025-10-30  393  	xe_assert(xe, prio < GUC=
_SCHED_PRIORITY_HIGH);
23ceec1e037b70c Michal Wajdeczko 2025-10-30  394  	sched_if_idle =3D prio =
=3D=3D GUC_SCHED_PRIORITY_NORMAL;
23ceec1e037b70c Michal Wajdeczko 2025-10-30  395 =20
23ceec1e037b70c Michal Wajdeczko 2025-10-30  396  	for_each_gt(gt, xe, id) {
86753d67f43b538 Michal Wajdeczko 2026-10-27  397  		err =3D xe_gt_sriov_pf_=
policy_set_sched_if_idle_locked(gt, sched_if_idle);
23ceec1e037b70c Michal Wajdeczko 2025-10-30  398  		result =3D result ?: er=
r;
23ceec1e037b70c Michal Wajdeczko 2025-10-30  399  	}
23ceec1e037b70c Michal Wajdeczko 2025-10-30  400 =20
23ceec1e037b70c Michal Wajdeczko 2025-10-30  401  	return result;
23ceec1e037b70c Michal Wajdeczko 2025-10-30  402  }
23ceec1e037b70c Michal Wajdeczko 2025-10-30  403 =20

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

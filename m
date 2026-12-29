Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798576809;
	b=4bxwJr/d9KvihaarqbkPMotq5dGdBQLayLCqcBAUGFb6X2z2CntYwjL5NcLVRg6FQgLn
	 eCZXnjq9/kvadSnBua9gqadBLPFqnfL+QQylKyFi4rRLDggdYx/bcT5qPUmXS606qtC7W
	 z7Patcbw8pGN3yym62RCf3XaGBb+7etlZXaDu3irxhT3UeA5hwJvkh2jOUKyYml+c3x2G
	 TmnfPlHVLZkz4iQF/c0aCq3wITJp+KsC1r97EjozyK80KzjhPZq1Nho6OH4i7xV1HeYrn
	 KLqpjz79tkBZgyjrY/6M+TysVtZsP2bl4i/0anZibboNcdd/7XplHexg53rTs/lgNAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798576809;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=t0wug9Xvuin0BHaKf1wfzxm9j0gj5GKJTHsPMWn2joM=;
	b=nxtIzDal2ja89Na0nBK/JGg9KyToiD6g7QcTzWB8ltTwegIuoXVE3b+3wFFFnKbtZIEn
	 XoWKshm6XqzwY7Rw+aGnO0oh5ux9RGPax+vUZphIN9zUvqmMHlULc2wc8/kGUE1ict5GF
	 +svEOjVh35tYRNI8VUGYdQ7LyeMNCmGsh0e8R70O1gdtj/hQ7But1wcCdwfgsH0tl/Fvu
	 ng8TENmit1Gc6jbszrg3MA4KPAyJee0uipqyIb9+6WS0mI9+UAxW3EJNWfne0Awr6WsNg
	 oLq28mn1OIId12sIlA4/bYHfn0FQ78C2fpZ1G61CpA79zcc1SZeZrrr6VXZ1W0QIW+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EKY025BN;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB6BD606A31F
	for <oe-kbuild@lists.linux.dev>; Tue, 29 Dec 2026 20:40:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB6BD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EKY025BN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798576809; x=1830112809;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=t0wug9Xvuin0BHaKf1wfzxm9j0gj5GKJTHsPMWn2joM=;
  b=EKY025BNdJ9WHbt2RHKgbnGD/PhrA0fh1gq8IJIfg+Gs0+Hu9Ok/DBx0
   auE7/5xa1VtnIPyt1qD01tLLlUQ+H02bHIzWykGQdWMwYgC1KhqI2VM9D
   xlwDU2VMgBmDye2upCRAPxf/369gzu7vnjyINMOEPtpVpx/6r18aEU3eY
   eHjb/D2Bdu9AVKil1s7Ls19I49KT2ScD/xHOATFwXcY+tCZWcQjTm+m/l
   Z+UV1wE/pJLHXmSodHdE9tAoy1c4x9JA6IobPsL9H07Wsp+IzClwgLNRy
   coAPWUlJA1U2JRMMLwnXGi41rSQGRf3qCaEfb9yTuPMS2k6QK1FaxMmvP
   g==;
X-CSE-ConnectionGUID: X0G7UXy9T02ZuIXetwn49A==
X-CSE-MsgGUID: KfYVmLqQSGGbE7csPtI+nA==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7523819"
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="7523819"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 12:40:08 -0800
X-CSE-ConnectionGUID: QfAGQYk/T/CxajvbxhOyXQ==
X-CSE-MsgGUID: MzU0Izx1QqWedJModGbCGQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="20810158"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa001.jf.intel.com with ESMTP; 29 Dec 2026 12:40:07 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xidzI-000000004LH-1inV;
	Tue, 29 Dec 2026 20:40:04 +0000
Date: Tue, 29 Dec 2026 21:40:03 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/gpu/drm/xe/xe_sriov_pf_provision.c:115:1-20:
 pf_reprovision_default() asserts xe_sriov_pf_master_mutex(xe) is held but
 lacks __must_hold(xe_sriov_pf_master_mutex(xe)) or
 __must_hold_shared(xe_sriov_pf_master_mutex(xe))
Message-ID: <20261229213501.QnvjJ9Jn-lkp@intel.com>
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

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git =
master
head:   ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
commit: 0e7ec97519448489a01af4a87453e1e6671aba8f drm/xe/pf: Move locking to=
 xe_sriov_pf_reprovision_default
date:   3 months ago
:::::: branch date: 27 hours ago
:::::: commit date: 3 months ago
config: x86_64-randconfig-2100-20261228 (https://download.01.org/0day-ci/ar=
chive/20261229/20261229213501.QnvjJ9Jn-lkp@intel.com/config)
compiler: gcc-13 (Debian 13.3.0-16) 13.3.0

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Fixes: 0e7ec9751944 ("drm/xe/pf: Move locking to xe_sriov_pf_reprovision_=
default")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261229213501.QnvjJ9Jn-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/gpu/drm/xe/xe_sriov_pf_provision.c:115:1-20: pf_reprovision_defa=
ult() asserts xe_sriov_pf_master_mutex(xe) is held but lacks __must_hold(xe=
_sriov_pf_master_mutex(xe)) or __must_hold_shared(xe_sriov_pf_master_mutex(=
xe))

vim +115 drivers/gpu/drm/xe/xe_sriov_pf_provision.c

b1767ca123ae073 Michal Wajdeczko 2025-10-15  107 =20
24ac010a97b6e6a Michal Wajdeczko 2026-04-02  108  static int pf_reprovision=
_default(struct xe_device *xe)
24ac010a97b6e6a Michal Wajdeczko 2026-04-02  109  {
24ac010a97b6e6a Michal Wajdeczko 2026-04-02  110  	struct xe_gt *gt;
24ac010a97b6e6a Michal Wajdeczko 2026-04-02  111  	unsigned int id;
24ac010a97b6e6a Michal Wajdeczko 2026-04-02  112  	int result =3D 0;
24ac010a97b6e6a Michal Wajdeczko 2026-04-02  113  	int err;
24ac010a97b6e6a Michal Wajdeczko 2026-04-02  114 =20
0e7ec9751944848 Michal Wajdeczko 2026-09-16 @115  	lockdep_assert_held(xe_s=
riov_pf_master_mutex(xe));
24ac010a97b6e6a Michal Wajdeczko 2026-04-02  116 =20
24ac010a97b6e6a Michal Wajdeczko 2026-04-02  117  	for_each_gt(gt, xe, id) {
24ac010a97b6e6a Michal Wajdeczko 2026-04-02  118  		err =3D xe_gt_sriov_pf_=
policy_set_sched_if_idle_locked(gt, false);
24ac010a97b6e6a Michal Wajdeczko 2026-04-02  119  		result =3D result ?: er=
r;
24ac010a97b6e6a Michal Wajdeczko 2026-04-02  120  		err =3D xe_gt_sriov_pf_=
config_set_exec_quantum_locked(gt, PFID, 0);
24ac010a97b6e6a Michal Wajdeczko 2026-04-02  121  		result =3D result ?: er=
r;
24ac010a97b6e6a Michal Wajdeczko 2026-04-02  122  		err =3D xe_gt_sriov_pf_=
config_set_preempt_timeout_locked(gt, PFID, 0);
24ac010a97b6e6a Michal Wajdeczko 2026-04-02  123  		result =3D result ?: er=
r;
24ac010a97b6e6a Michal Wajdeczko 2026-04-02  124  	}
24ac010a97b6e6a Michal Wajdeczko 2026-04-02  125 =20
24ac010a97b6e6a Michal Wajdeczko 2026-04-02  126  	return result;
24ac010a97b6e6a Michal Wajdeczko 2026-04-02  127  }
24ac010a97b6e6a Michal Wajdeczko 2026-04-02  128 =20

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

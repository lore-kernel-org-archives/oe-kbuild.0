Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798791580;
	b=zE+OTfk1PwdnByYyYdYYdI3XymFV7eF3cfxuYL6STWY8hxJrwqAMmgiPLyu7GQjwmLXN
	 PSlqLMbxr43M4ohUew6oI5YtgiYG7j6DI208at8uQ5V0bHd67rngWGSvaHXxbuO0poPRe
	 ZNjTCkuDNggwFxymr2EyoTqv6zVfr+haXsvWZH3/u9kAeAvgw0QS/kg4gVcqJWiWrM163
	 gXojHA5PpGObrajQf10l9QM4WCW8R1a0BZjajMtLmjHwVv7pANWibwWS78pZzGQPoJDlB
	 bDN3ICb0JePqsZDkh13Z4/T2NtgVLJ1rc9Ey13Kahqj6j+p66oDwyS4dpHP/Ek+g41Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798791580;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=b9qlvornxv99Cin/e90lcJs4Ctvbweo6o/XwRbvqUP0=;
	b=Dir9dELxUwJKCRuUiuK/wJ0mIpknC5hxZgHwTQpTUvha59lkfUpCn7qTWqlljE+K7Mzv
	 DvBDwXEJT30iS3QSNhqjV/4faiwitC/7YIgRBkdOQML4bS/ADS81wTlzvPr+CReOXfaRd
	 +TM2XmvjuJwF7GLqEOmgB4luFafU7RAmFc4a/mMGlVZ2nJD1m95rQODWtepdVEJlFyK3W
	 seafOssS005jQJ47dCZDIFsdVx22/keBXJnbeEZ4nUfmVP1qcAg4Bl6U3GPz2W6Qq0wnL
	 Ue5sFXH/UxlQubEutHruzu7j706BJvZFUZ3f5muy2tGWCop3QoxC4AKpwzJy9IKb/8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KpmgwQaq;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84BE8606A31F
	for <oe-kbuild@lists.linux.dev>; Fri,  1 Jan 2027 08:19:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84BE8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KpmgwQaq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798791580; x=1830327580;
  h=date:from:to:cc:subject:message-id;
  bh=b9qlvornxv99Cin/e90lcJs4Ctvbweo6o/XwRbvqUP0=;
  b=KpmgwQaqMN6+YL5b4JbNgbajQObrejT/bTJxhutzj/7P3BYqAaAOIZYX
   uHJhqiMVgrNI3K8ewldA3Maa+Yok7yuOHm0Bo3pMqxd9AxogF4x0pXIAs
   Jb0vi51Q0wXhOInkkZoKGU+vQejnwv0mZN5XOyv9IW517Sh7vWbJepcJg
   x8cXLogXk2a5Wgv5zJOHjAZONQFHVgiP7mEgcNslz9vFYxjBZ86JgFlhw
   i5DfNiQVS0OjM0Yc0MAEGORgNCOF7UlwpGRxDLKz8xVtkKNdJ9kE3s706
   w3ZdwVs342QkX/raqgcggCMMobStDuXuh3RBnqvDrN7JojTz/d+rbNypj
   g==;
X-CSE-ConnectionGUID: +tPDdXraSKOZU8xErOWUuQ==
X-CSE-MsgGUID: KyYdP9GYSD+AnDrSx1juZg==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7570331"
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="7570331"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 00:19:39 -0800
X-CSE-ConnectionGUID: KmrOL4kuTvS9exw1h62Nyg==
X-CSE-MsgGUID: OJFv2oeWSZG+CmnqLWxV+w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="21366424"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 01 Jan 2027 00:19:38 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjXrL-000000000rT-1DrX;
	Fri, 01 Jan 2027 08:19:35 +0000
Date: Fri, 01 Jan 2027 09:19:22 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: [ceph-client:testing 28/68] fs/ceph/mds_client.c:1124:1-20:
 ceph_mdsc_session_alive() asserts &s->s_mutex is held but lacks
 __must_hold(&s->s_mutex) or __must_hold_shared(&s->s_mutex); check prototype
Message-ID: <20270101091019.IvvCPMvP-lkp@intel.com>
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
CC: ceph-devel@vger.kernel.org
TO: Max Kellermann <max.kellermann@ionos.com>
CC: Xiubo Li <xiubo.li@clyso.com>

tree:   https://github.com/ceph/ceph-client.git testing
head:   127058de295206664fadfb9e80398bc4975ac0f5
commit: 0b3c4124d0d102c40e5fb0b2518d363b21a42265 [28/68] ceph: drop cap messages of sessions that were torn down
:::::: branch date: 24 hours ago
:::::: commit date: 24 hours ago
config: x86_64-randconfig-2104-20261231 (https://download.01.org/0day-ci/archive/20270101/20270101091019.IvvCPMvP-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20270101091019.IvvCPMvP-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
   fs/ceph/mds_client.c:1107:1-20: __verify_registered_session() asserts &mdsc->mutex is held but lacks __must_hold(&mdsc->mutex) or __must_hold_shared(&mdsc->mutex)
>> fs/ceph/mds_client.c:1124:1-20: ceph_mdsc_session_alive() asserts &s->s_mutex is held but lacks __must_hold(&s->s_mutex) or __must_hold_shared(&s->s_mutex); check prototype
   fs/ceph/mds_client.c:6557:1-20: inc_session_sequence() asserts &s->s_mutex is held but lacks __must_hold(&s->s_mutex) or __must_hold_shared(&s->s_mutex); check prototype
   fs/ceph/mds_client.c:1949:1-20: detach_cap_releases() asserts &session->s_cap_lock is held but lacks __must_hold(&session->s_cap_lock) or __must_hold_shared(&session->s_cap_lock)

vim +1124 fs/ceph/mds_client.c

2600d2dd5085ab6 Sage Weil      2010-02-22  1114  
0b3c4124d0d102c Max Kellermann 2026-12-21  1115  /*
0b3c4124d0d102c Max Kellermann 2026-12-21  1116   * Called under s_mutex: whether the session still has its caps.  Its
0b3c4124d0d102c Max Kellermann 2026-12-21  1117   * teardown, CLOSE and REJECT remove them under s_mutex.
0b3c4124d0d102c Max Kellermann 2026-12-21  1118   */
0b3c4124d0d102c Max Kellermann 2026-12-21  1119  bool ceph_mdsc_session_alive(struct ceph_mds_client *mdsc,
0b3c4124d0d102c Max Kellermann 2026-12-21  1120  			     struct ceph_mds_session *s)
0b3c4124d0d102c Max Kellermann 2026-12-21  1121  {
0b3c4124d0d102c Max Kellermann 2026-12-21  1122  	bool alive;
0b3c4124d0d102c Max Kellermann 2026-12-21  1123  
0b3c4124d0d102c Max Kellermann 2026-12-21 @1124  	lockdep_assert_held(&s->s_mutex);
0b3c4124d0d102c Max Kellermann 2026-12-21  1125  
0b3c4124d0d102c Max Kellermann 2026-12-21  1126  	mutex_lock(&mdsc->mutex);
0b3c4124d0d102c Max Kellermann 2026-12-21  1127  	alive = __verify_registered_session(mdsc, s) == 0 &&
0b3c4124d0d102c Max Kellermann 2026-12-21  1128  		s->s_state != CEPH_MDS_SESSION_CLOSED &&
0b3c4124d0d102c Max Kellermann 2026-12-21  1129  		s->s_state != CEPH_MDS_SESSION_REJECTED;
0b3c4124d0d102c Max Kellermann 2026-12-21  1130  	mutex_unlock(&mdsc->mutex);
0b3c4124d0d102c Max Kellermann 2026-12-21  1131  	return alive;
0b3c4124d0d102c Max Kellermann 2026-12-21  1132  }
0b3c4124d0d102c Max Kellermann 2026-12-21  1133  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

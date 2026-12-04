Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796344116;
	b=5MCwbbVmQ7hUtKUfx6vjmcCVV0SJkvvL7hHz50aMH6cYcWxK+fjn+yJodVmy5UaPScBY
	 dUXQbZTqQZwNiZ0cX7Rkx2fqXnhNEd8xEBTFJYXuzHoy3OlyeXgOwNNGRuYQVe/ZGNUia
	 60tGAcB2ar3EDYg0hM1CMpudnwBED4FaILbY2K79kLBMq4NNi3tjuwJYrNBvyANUaahug
	 A878ZOMFz42KK63fYMk0S4uLGndbV3oI06l7C9aeLF79Bix2H6NDEiWFEkoDzY9hmuJKR
	 L1dhR0keOlGyTkBVn7Ss8Ly9CXrfS2GKwrztWfelqiOdmUkPjPs+DRndRqk8lqqR0Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796344116;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=8ooEatS3K66jMFlBZaxr1wYIIldUx2wR2wj7MJK3ePc=;
	b=5s249MOftnTYrLZ+0iJbhUQR4Bctz+L03O42CO1mqSTXGJFzQfmNzzpak5ixndFmh8iA
	 L5lknkIfyEV39r7yytE9fOIz4JUnx+4k7ZTVuTlrzenfSk1rc92++j/2jLz7LHCZK+zTp
	 JuscMJbsVQ8lvriqWKS+uPG8U0R+8/irNSQ6y+IWVcWCV5gdqmfLVUJy6TO7CeI/ookse
	 eJLsaiKDWlUmAVI4zouxLGFBqN6TUrXiACFZB52HkgIPj0nfRYn7yO80D8XEd/Xsxjk09
	 wB/MkXwQ6DbvEXsiRiBQnQ9+uLpsLFSCFe9AiZF/HgUThGFmxMUth2gwlb6uqVtTgCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Mz4DTEGA;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE662606A32C
	for <oe-kbuild@lists.linux.dev>; Fri,  4 Dec 2026 00:28:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE662606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Mz4DTEGA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796344115; x=1827880115;
  h=date:from:to:cc:subject:message-id;
  bh=8ooEatS3K66jMFlBZaxr1wYIIldUx2wR2wj7MJK3ePc=;
  b=Mz4DTEGAX7Zu6tGs8pK/ghYteuQ2GJj8I5noUHOmBXxp+gUbtrpRWk0a
   wHs7Xt8NGEYBSITcSqTQoubUJ39qegMOGErlSBVQxpkWGk5mRSCJ53ipW
   tetFXxLGI/98SBg9hL11v9RorwUXXvhWf75SKvBSW5ratswDZGu83HYCe
   xP3LsxDBYLYLTguRT0fomBURC0NGgCbhweVveFXkyT4WNPOV0qTMIhAWB
   5fLLjnLipbsm0IHpdjXRSJ0yJ6/Pu/ozyA+hUWfXFrO3OBIFcmhtGt9b6
   i31pYlUrSit8/2F/lsk9cJ8QIUCpTT/n9GpWsm89/S0nK5uTOPMlaAULU
   A==;
X-CSE-ConnectionGUID: EaNN8FDESJ+5VeY6aIGlsQ==
X-CSE-MsgGUID: ei7Wmz3WQ7iNRQRg7ELBCw==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5237292"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5237292"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 16:28:34 -0800
X-CSE-ConnectionGUID: hLGsNjTOToqTRyE8jxKcZQ==
X-CSE-MsgGUID: Xw/mgRkCQU+X25+fDgFs1A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13849769"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa004.fm.intel.com with ESMTP; 03 Dec 2026 16:28:33 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZHA7-00000000450-1BIR;
	Fri, 04 Dec 2026 00:28:31 +0000
Date: Fri, 04 Dec 2026 01:27:45 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [android-common:android15-6.6 1/1]
 arch/x86/kvm/svm/sev.c:69:8: sparse: sparse: Initializer entry defined twice
Message-ID: <20261204012553.YDzFKEzS-lkp@intel.com>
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
TO: cros-kernel-buildreports@googlegroups.com

tree:   https://android.googlesource.com/kernel/common android15-6.6
head:   79b0613b1469034890f89c55eca1f22691874e5b
commit: 54f67f0c3ef736ce568572ee9717db72c80ff5d8 [1/1] ANDROID: vendor_hooks: Add initialization for percpu-rwsem and rwsem
:::::: branch date: 4 hours ago
:::::: commit date: 8 months ago
config: x86_64-randconfig-r2303-20261203 (https://download.01.org/0day-ci/archive/20261204/20261204012553.YDzFKEzS-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204012553.YDzFKEzS-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261204012553.YDzFKEzS-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> arch/x86/kvm/svm/sev.c:69:8: sparse: sparse: Initializer entry defined twice
   arch/x86/kvm/svm/sev.c:69:8: sparse:   also defined here

vim +69 arch/x86/kvm/svm/sev.c

e8126bdaf1940005 Sean Christopherson 2021-04-21  67  
1edc14599e06fdf2 Tom Lendacky        2020-12-10  68  static u8 sev_enc_bit;
eaf78265a4ab3393 Joerg Roedel        2020-03-24 @69  static DECLARE_RWSEM(sev_deactivate_lock);
eaf78265a4ab3393 Joerg Roedel        2020-03-24  70  static DEFINE_MUTEX(sev_bitmap_lock);
eaf78265a4ab3393 Joerg Roedel        2020-03-24  71  unsigned int max_sev_asid;
eaf78265a4ab3393 Joerg Roedel        2020-03-24  72  static unsigned int min_sev_asid;
d3d1af85e2c75bb5 Brijesh Singh       2021-04-15  73  static unsigned long sev_me_mask;
bb2baeb214a71cda Mingwei Zhang       2021-08-02  74  static unsigned int nr_asids;
eaf78265a4ab3393 Joerg Roedel        2020-03-24  75  static unsigned long *sev_asid_bitmap;
eaf78265a4ab3393 Joerg Roedel        2020-03-24  76  static unsigned long *sev_reclaim_asid_bitmap;
eaf78265a4ab3393 Joerg Roedel        2020-03-24  77  

:::::: The code at line 69 was first introduced by commit
:::::: eaf78265a4ab33935d3a0f1407ce4a91aac4d4d5 KVM: SVM: Move SEV code to separate file

:::::: TO: Joerg Roedel <jroedel@suse.de>
:::::: CC: Paolo Bonzini <pbonzini@redhat.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

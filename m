Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796196057;
	b=aOdfuLgdESGOLrzMwYb/y8m1KpD+sqvaEm5liGvDEgxYhLUoJ61Mle70SplM8gJ2BfH0
	 VniI7Ow5m2k3nD6XUT7fvhGyZz36Dgv/rmsrvGtfXdaCgIycIgPXs1M4esKqrxfoWmfUn
	 8eKoZe3n9JcsfxANazsLvMJ1znvN/fhaP02BwazXm06oAmvpJBTYxW581A3e8WnjPbcz+
	 9pwFiQ8YXWYp+1IXRKBniQHTPSB+r03d420ydp9DpDT9a9hA5/HMj0O0GTxgcZix/SyAZ
	 5Z0iEMB3JWLiuaUEf0GyraZzUfY4xs711zZ5pfcjk+X8W+pGWXaVX9K7JcMMzUyu9AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796196057;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=99NpdXcZ7q9HgQwBGp6NL/rS9Zw/o5tQhBAAYswVY8U=;
	b=OWeFx0o4IpVr9w+rO4ndo9mJk4dSGNb2D3uSp97xj7oI+0r14H0Gzm9Yckfo9K0R4cSw
	 0QYFhdpEFapPgCAzfE/vICauR4f3wKQDQd0VF8hMKFRppxiS1rcTfZLOoFUqyhwRy27SE
	 YZGvQbCa1QZa9V9suyEFQ0DbFQRoFgacyKMMxh5+q+jermbrPRsXi5K2plL706gHC+c7L
	 a9QU/74S0ZoWdcwxgDo0kg0JgEQc1994clKNF9ci2uIAygQLeNR3JJ4C4S2F2Vbk7ju35
	 pcGM6Zj0TxDbgMdHcj1ZUfhL+a0Ta4VkR3L3yLayyobNkfSKQcUsIuPkODA7d5/MiXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=S7XPhIj9;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A275606A31A
	for <oe-kbuild@lists.linux.dev>; Wed,  2 Dec 2026 07:20:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A275606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=S7XPhIj9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796196056; x=1827732056;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=99NpdXcZ7q9HgQwBGp6NL/rS9Zw/o5tQhBAAYswVY8U=;
  b=S7XPhIj9ecUZiNtpjfwNhF6e6qlYC/cdD0VYnB5gQ8pntjP+l6HzgYO6
   g3o9i4VfY/9dKJJN2G6uCnTubIiJl16gh3dR3tBuzAzBC31BSBQ25Ddse
   sl8HENJxQ3bLxbhLLiRkKfrLJwLye9QTPtRUncA1EB1BSA6u8q+YEkCBU
   hUkpK9u15/LqJoLsWUoeoOlx5YZliRUA1gfH+y2N3VbJKuj/9Q+Gn/7uA
   DGSKqucwgbCzzrtZU9KLDQmirhcJPsAl5PhjOn5DbIrx22qij26tANOA/
   zTACHnoTHKDsRTFYScLULBk+N45lVhVziZ1nN4QtLtTyJo1payQiil2Es
   A==;
X-CSE-ConnectionGUID: 8GvG/KmFSG+RN+h7oSyEzA==
X-CSE-MsgGUID: NO8AshLtQbWrwHlz5rovVw==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5206299"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5206299"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 23:20:56 -0800
X-CSE-ConnectionGUID: t7cGWurHRVO3xqhShPpq2g==
X-CSE-MsgGUID: AJxXeZmWTjewHVLu6D1shw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13731805"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 01 Dec 2026 23:20:54 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYee4-000000002rW-1JUU;
	Wed, 02 Dec 2026 07:20:52 +0000
Date: Wed, 2 Dec 2026 08:20:51 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v7 05/14] nvme-keyring: link addtional keyring into .nvme
 keyring
Message-ID: <20261202081747.kBwkXZ2z-lkp@intel.com>
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

:::::: 
:::::: Manual check reason: "too many reports for this commit"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261126-dhchap-keyring-v4-v7-5-ee438ffea527@kernel.org>
References: <20261126-dhchap-keyring-v4-v7-5-ee438ffea527@kernel.org>
TO: Hannes Reinecke <hare@kernel.org>
TO: Keith Busch <kbusch@kernel.org>
TO: Jens Axboe <axboe@kernel.dk>
TO: Christoph Hellwig <hch@lst.de>
TO: Sagi Grimberg <sagi@grimberg.me>
TO: Hannes Reinecke <hare@suse.de>
TO: Chaitanya Kulkarni <kch@nvidia.com>
TO: Eric Biggers <ebiggers@kernel.org>
TO: David Howells <dhowells@redhat.com>
TO: Jarkko Sakkinen <jarkko@kernel.org>
TO: Jonathan Corbet <corbet@lwn.net>
TO: Shuah Khan <skhan@linuxfoundation.org>
TO: Randy Dunlap <rdunlap@infradead.org>
TO: Kees Cook <kees@kernel.org>
TO: "Gustavo A. R. Silva" <gustavoars@kernel.org>
CC: linux-nvme@lists.infradead.org
CC: linux-kernel@vger.kernel.org
CC: keyrings@vger.kernel.org
CC: linux-doc@vger.kernel.org
CC: linux-hardening@vger.kernel.org

Hi Hannes,

kernel test robot noticed the following build errors:

[auto build test ERROR on 68099cf27253a8c89d703a282d3d811446d9453b]

url:    https://github.com/intel-lab-lkp/linux/commits/Hannes-Reinecke/nvme-auth-modify-nvme_auth_transform_key-to-return-status/20261126-151219
base:   68099cf27253a8c89d703a282d3d811446d9453b
patch link:    https://lore.kernel.org/r/20261126-dhchap-keyring-v4-v7-5-ee438ffea527%40kernel.org
patch subject: [PATCH v7 05/14] nvme-keyring: link addtional keyring into .nvme keyring
:::::: branch date: 6 days ago
:::::: commit date: 6 days ago
config: alpha-randconfig-2001-20261202 (https://download.01.org/0day-ci/archive/20261202/20261202081747.kBwkXZ2z-lkp@intel.com/config)
compiler: alpha-linux-gcc (GCC) 11.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261202/20261202081747.kBwkXZ2z-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261202081747.kBwkXZ2z-lkp@intel.com/

All errors (new ones prefixed by >>):

   alpha-linux-ld: drivers/nvme/host/fabrics.o: in function `nvme_keyring_unlink':
>> (.text+0x3280): multiple definition of `nvme_keyring_unlink'; drivers/nvme/host/sysfs.o:(.text+0x2e40): first defined here
   alpha-linux-ld: drivers/nvme/target/configfs.o: in function `nvme_keyring_unlink':
   (.text+0x6a00): multiple definition of `nvme_keyring_unlink'; drivers/nvme/host/sysfs.o:(.text+0x2e40): first defined here

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796189810;
	b=o8KWMkkkUVXJCPdxT+hpOWjCxucKQ6Bcsd8gzIuCIZiD2nD6+dFW1nM+0QR5StB0bHu6
	 X54cpTgXGySOG4xkFsvED+C0AZg6zELO+uaigaiWYtArYg6D+5+UcbCz+NP6GDmz2qdKI
	 Y4SQzvODi3nYJrKlpf9cjON5AUjMyS9TAr3Thc/N/xlrQ8mxqdrMaQCftl7uEflt32JY5
	 jQUvbsYwNehffE1CYAmvZ8XIDiBa8ETXQ4C9uhIL8svoHO6g3b/3Fqam9VF8nD1xOaKxH
	 qKaxQutlvwyTNjNvb8CYkSVk+zYMLge2D+oJhCN+IhWATjNu4WfUEoO6O7j0Gi2W+dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796189810;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=Gf/607+vzTe0a2YgfziEuu8QWwsWCE0deJML6W6FHvY=;
	b=uRJNcX6083OTYZs9tnuY4w03w0i/2pE23toP9g2fScC7KNU5yScq5LruodiV0qVJI7sq
	 P+keUogdcRRGpSXdDvmeZy93qc9gqezovzo8Kq+HK30dqnctG3RiQwIW1fMdt+ON+qP8D
	 BTDYKEXf8MlJ75GDvOqlwu1EdVCNzA4N5wq+Nd5YQpl6+WTP6L1NXx5Thut2YtU0ojPV7
	 SNBsH7isObIQ6xqmsVuNKDb2/mw/2bZw8Wop4gPBZuA68kBfZBpWiOZHbcVdYKysHxzTx
	 8t5wJ9M559jlZWfqjp/Jo5Wz955qan7JYQ+6ptKyOz7mB9iHTE9Veu+qDvaOvR+kP1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=d4RKk241;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98E91606A31A
	for <oe-kbuild@lists.linux.dev>; Wed,  2 Dec 2026 05:36:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98E91606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=d4RKk241
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796189807; x=1827725807;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=Gf/607+vzTe0a2YgfziEuu8QWwsWCE0deJML6W6FHvY=;
  b=d4RKk241NCIQIWamBkoc5STCI7bldjN0ecCP+0vlR6LuAvEEpkCXdfcB
   UKT3oHoZ6IlP/9Mi6xa3ucWFbg74j0KJSdqhDSMild1T6cGinYD1vKamY
   o3Tqk0Sb9/wxT740tAWiblAjfuY+kdXiwZi5gUJ/poq16mY3sqFJN5REr
   13l3q1IyZdHzNi8PDtL/56r/g+yV/N2f3iiLLAGnEF1PA1FSbFABl9WDH
   btBRvbQgSWG76MS6kVcXg/uO2EG6DnAV3C323Wte7m/FkgKvRc56AHcqH
   Y674s42TnAIwVxAWI4rmx8gEDOu7FcouMchZYlBtpkMUoTmxZLGm2EL5e
   Q==;
X-CSE-ConnectionGUID: VLoUBCVHRKu9GcPRPY9Few==
X-CSE-MsgGUID: qj88PMACSzWmgHnghc9l3g==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5109504"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5109504"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 21:36:47 -0800
X-CSE-ConnectionGUID: N45spc7RRhe4EzW3fA/2Xg==
X-CSE-MsgGUID: kmGpHbc5Rh+x+UXsHz7QOA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13220636"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 01 Dec 2026 21:36:46 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYd1H-000000002n4-3huL;
	Wed, 02 Dec 2026 05:36:43 +0000
Date: Wed, 2 Dec 2026 06:36:42 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v7 05/14] nvme-keyring: link addtional keyring into .nvme
 keyring
Message-ID: <20261202063410.ZST29aaT-lkp@intel.com>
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
config: openrisc-randconfig-2200-20261202 (https://download.01.org/0day-ci/archive/20261202/20261202063410.ZST29aaT-lkp@intel.com/config)
compiler: or1k-linux-gcc (GCC) 15.3.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261202/20261202063410.ZST29aaT-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261202063410.ZST29aaT-lkp@intel.com/

All errors (new ones prefixed by >>):

   or1k-linux-ld: drivers/nvme/host/fabrics.o: in function `nvme_keyring_unlink':
>> include/linux/nvme-keyring.h:50: multiple definition of `nvme_keyring_unlink'; drivers/nvme/host/sysfs.o:include/linux/nvme-keyring.h:50: first defined here
   or1k-linux-ld: drivers/nvme/target/configfs.o: in function `nvme_keyring_unlink':
>> include/linux/nvme-keyring.h:50: multiple definition of `nvme_keyring_unlink'; drivers/nvme/host/sysfs.o:include/linux/nvme-keyring.h:50: first defined here


vim +50 include/linux/nvme-keyring.h

83137991c123807 Hannes Reinecke 2026-11-26  22  
9d77eb52778499a Hannes Reinecke 2023-08-24  23  #else
62eb89323cb08f1 Hannes Reinecke 2025-02-24  24  static inline struct key *nvme_tls_psk_refresh(struct key *keyring,
83137991c123807 Hannes Reinecke 2026-11-26  25  		const char *hostnqn, const char *subnqn, u8 hmac_id,
62eb89323cb08f1 Hannes Reinecke 2025-02-24  26  		u8 *data, size_t data_len, const char *digest)
62eb89323cb08f1 Hannes Reinecke 2025-02-24  27  {
83137991c123807 Hannes Reinecke 2026-11-26  28  	return ERR_PTR(-EOPNOTSUPP);
62eb89323cb08f1 Hannes Reinecke 2025-02-24  29  }
501cc6f4aca8dc0 Hannes Reinecke 2023-08-24  30  static inline key_serial_t nvme_tls_psk_default(struct key *keyring,
501cc6f4aca8dc0 Hannes Reinecke 2023-08-24  31  		const char *hostnqn, const char *subnqn)
501cc6f4aca8dc0 Hannes Reinecke 2023-08-24  32  {
501cc6f4aca8dc0 Hannes Reinecke 2023-08-24  33  	return 0;
501cc6f4aca8dc0 Hannes Reinecke 2023-08-24  34  }
9d77eb52778499a Hannes Reinecke 2023-08-24  35  static inline key_serial_t nvme_keyring_id(void)
9d77eb52778499a Hannes Reinecke 2023-08-24  36  {
9d77eb52778499a Hannes Reinecke 2023-08-24  37  	return 0;
9d77eb52778499a Hannes Reinecke 2023-08-24  38  }
83137991c123807 Hannes Reinecke 2026-11-26  39  static const char *nvme_keyring_name(void)
83137991c123807 Hannes Reinecke 2026-11-26  40  {
83137991c123807 Hannes Reinecke 2026-11-26  41  	return NULL;
83137991c123807 Hannes Reinecke 2026-11-26  42  }
83137991c123807 Hannes Reinecke 2026-11-26  43  static int nvme_keyring_link(struct key *keyring)
83137991c123807 Hannes Reinecke 2026-11-26  44  {
83137991c123807 Hannes Reinecke 2026-11-26  45  	return 0;
83137991c123807 Hannes Reinecke 2026-11-26  46  }
83137991c123807 Hannes Reinecke 2026-11-26  47  int nvme_keyring_unlink(struct key *keyring)
83137991c123807 Hannes Reinecke 2026-11-26  48  {
83137991c123807 Hannes Reinecke 2026-11-26  49  	return 0;
83137991c123807 Hannes Reinecke 2026-11-26 @50  }

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

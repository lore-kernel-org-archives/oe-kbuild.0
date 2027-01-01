Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798823155;
	b=TGBcBCzCCOAMwBvgmntdSJrNjobzFhTTINKKHPn4+FH18gsDQMeiXdlFMS44GuP9GCtZ
	 lmiQnkH5AM3TGPk0oHd79MAbv8HoU3cleXlklKby43cPmlMkbGnJx6Re4QHxJK/1kN11F
	 ToYwNo6SNmlAtZQdB4LbN2fk5Z+FEuswy+ZNYetmQ9SQ3XGtN6VjbqB+hIdg6LqD9hGNM
	 IYcOTivu3cJodiiaom/sQr95/eK7o7Ox+ZMFiMdfaxP3lt/tuJgtZm7HAl58L5HbXh8DW
	 fuWnmCU3/shprR5JT/yjnrjyXWJHD2tObXPTlNEJ9attuXF9LvrYe5pVhtXYmwc0IWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798823155;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=FHzAvdMpzhi4cXp4g8gUBrJy6pHrkkgxL9Xn4Ww6nv4=;
	b=n3gIr7MTU8feWN0uPsKBpzwOom6ndRQohfpIx5nq+53KKyRjU3VnE8O0fgjyg5Et5M4N
	 M2trZT6K4c3kpc6ELOakrYFfsmSb2CyTDnyxD5JLJsH61w55eu2VIwe+u4X8uo0YSIFXe
	 yIagPFpe5Z8XcD/48QDN/JLTniJ7TuqjxGqMwwWhaeCPg6AV54nb2Xit15eqw0AAPo1k3
	 lqf1C1Kk4IuiJ5LueEn3ONpsIQG/hKep2lexHUB6HDvQMmFUEHRY+BQK2iZ5F0LG+c/a2
	 f3hzgnkLfvk3AizbIqe9piPM381fc5zS1MLLOfN6RMGLO3YcD7vUcMjEapAlqIbC8vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JkzxqMqb;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 678CD606A31F
	for <oe-kbuild@lists.linux.dev>; Fri,  1 Jan 2027 17:05:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 678CD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JkzxqMqb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798823153; x=1830359153;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=FHzAvdMpzhi4cXp4g8gUBrJy6pHrkkgxL9Xn4Ww6nv4=;
  b=JkzxqMqb0YqivK/SX/7iCWDC5dvAdx19iSguk8JgEx2Ih8ssFqbLsk1a
   SwxQH1YHGy3/yNWe7ojnDX2Fsj/tbGy2kUNXP3Fs9WV2AfYlp0etAyDVf
   gtIrz4+Jdp1sZLBO7XR7fTxsOPPQKApdH86i3Qw0IDrr6LFx+XfOAlreY
   mJe5P8h1floak2KyKaZA83KujYoBxEgdqDKdU2YEIFTSd7FFKIGyJxes5
   YfsVq6M2JmQJZNHopn1L96JSo6ZZicnen1au5GZv+Q0uSAEBJ/X9KOr3j
   nFQjuG9d//vwhrw1wDx0nZLTqfK8XI+EvrUH7m1Rl+8DZXDVt3IuwlqEg
   g==;
X-CSE-ConnectionGUID: ogBVpLiiTLiqi/jYzbmCRw==
X-CSE-MsgGUID: yCJIt9vCRbeS6PsXo75u+A==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7599422"
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="7599422"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 09:05:52 -0800
X-CSE-ConnectionGUID: +E2L/OjKS/OgCy3Tw5Ltjg==
X-CSE-MsgGUID: x55bH5GJRLGSIQZqUWX16Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="20946357"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa003.jf.intel.com with ESMTP; 01 Jan 2027 09:05:52 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjg4a-000000000z5-32QB;
	Fri, 01 Jan 2027 17:05:48 +0000
Date: Fri, 1 Jan 2027 18:05:30 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: Re: [PATCH 1/2] KEYS: Cache repeated searches by keyring and depth
Message-ID: <20270101175925.uk3YVuo2-lkp@intel.com>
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

Unfiltered warning: this smatch report is sent as-is and has not been
reviewed for false positives, so please treat it with due skepticism.

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261231031959.943157-2-jarkko@kernel.org>
References: <20261231031959.943157-2-jarkko@kernel.org>
TO: Jarkko Sakkinen <jarkko@kernel.org>
TO: keyrings@vger.kernel.org
CC: Jarkko Sakkinen <jarkko@kernel.org>
CC: linux-security-module@vger.kernel.org
CC: David Howells <dhowells@redhat.com>
CC: James Morris <jmorris@namei.org>
CC: Lee Seong Hyeon <ihopenre@gmail.com>
CC: Paul Moore <paul@paul-moore.com>
CC: "Serge E. Hallyn" <serge@hallyn.com>
CC: stable@vger.kernel.org

Hi Jarkko,

kernel test robot noticed the following build warnings:

[auto build test WARNING on 204d9a62039b78714199e4e77b03d07618af1f3e]

url:    https://github.com/intel-lab-lkp/linux/commits/Jarkko-Sakkinen/KEYS-Cache-repeated-searches-by-keyring-and-depth/20261231-051958
base:   204d9a62039b78714199e4e77b03d07618af1f3e
patch link:    https://lore.kernel.org/r/20261231031959.943157-2-jarkko%40kernel.org
patch subject: [PATCH 1/2] KEYS: Cache repeated searches by keyring and depth
:::::: branch date: 2 days ago
:::::: commit date: 2 days ago
config: m68k-randconfig-2200-20270101 (https://download.01.org/0day-ci/archive/20270101/20270101175925.uk3YVuo2-lkp@intel.com/config)
compiler: m68k-linux-gcc (GCC) 8.5.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20270101175925.uk3YVuo2-lkp@intel.com/

New smatch warnings:
security/keys/keyring.c:649 keyring_cache_store() warn: passing zero to 'PTR_ERR'

Old smatch warnings:
security/keys/keyring.c:1175 keyring_detect_cycle() warn: passing zero to 'PTR_ERR'

vim +/PTR_ERR +649 security/keys/keyring.c

1b02f4c0f441dd Jarkko Sakkinen 2026-12-31  643  
1b02f4c0f441dd Jarkko Sakkinen 2026-12-31  644  static int keyring_cache_store(struct keyring_subtree_cache *cache,
1b02f4c0f441dd Jarkko Sakkinen 2026-12-31  645  			       const struct key *keyring, int depth,
1b02f4c0f441dd Jarkko Sakkinen 2026-12-31  646  			       key_ref_t result)
1b02f4c0f441dd Jarkko Sakkinen 2026-12-31  647  {
1b02f4c0f441dd Jarkko Sakkinen 2026-12-31  648  	return xa_err(xa_store(&cache->done, keyring_cache_index(keyring, depth),
1b02f4c0f441dd Jarkko Sakkinen 2026-12-31 @649  			       xa_mk_value(-PTR_ERR(result)),
1b02f4c0f441dd Jarkko Sakkinen 2026-12-31  650  			       GFP_NOWAIT | __GFP_NOWARN));
1b02f4c0f441dd Jarkko Sakkinen 2026-12-31  651  }
1b02f4c0f441dd Jarkko Sakkinen 2026-12-31  652  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798782217;
	b=QmuNL5q1DYzQB8W9rjfIgELTqei5MutE3OdZAUojlR5WRZa+NLY4xHrQ13S/YeZOrNPT
	 aXQqHeYGfUow7btG9LhGuwe043BQFThxOSqYFyXnpKDaowiYsT/81ty8HWPE5pNhook0e
	 3cEmf1EirojeutRTOgfpt1b8nGSohu5nLYFZPrah9x7gCWkb36ciI46NBChz+xVk46bwQ
	 2Q8Z/nrMDCJKvY0Ndv3I7Ec5ggya7YPIoVgcrZu9J5PSh4vZspSk5+0JfoLUEQ+NbIgtS
	 9GzormofXoXxnujnvSREh3kxT5Wl6ktzxLwilixMIg7qM8v/tVELQnOGDUmPbVXlNEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798782217;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=x8EqpTxWnbYJooNWHm2szVpVnVOIAhsAa59x1z2ZnXs=;
	b=UaRqYSEWBONiqD5cESTSLu6KE2Uh/yW93iyJkX/ZaooZ580tLsmGnuyNJw+Fn2zEI1EP
	 sZ4mAOX7fqfoTJcqMfuZioJKS8poMOsibBZHWSafuhuX8Zi1RtbBTz41PuU8xtqNLT1C1
	 kVCStLMKZac9jpBxDjqsZdwjtZWNfjGoQDXJ4/LWSD4fGrbzc1127NJnJDELWgq1oI2u2
	 +uvfEIB61+1/kd8WZ0DsqSa7c82bBPLg96gi0VNw0AZ6ZKdvOUbKxMs0Drf1FZzYoaL61
	 QuKJZSKG05tZXEuAzGZyGxgE8kuM/BF3j1G5W3hyRyXqcbzrNE4u/3FRafEJhzM763Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="RHtkxS/n";
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 456EC606A31F
	for <oe-kbuild@lists.linux.dev>; Fri,  1 Jan 2027 05:43:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 456EC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RHtkxS/n
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798782217; x=1830318217;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=x8EqpTxWnbYJooNWHm2szVpVnVOIAhsAa59x1z2ZnXs=;
  b=RHtkxS/nv/TPTYxyMjJwhSWLNIakBqzvepyKU4I2hu6pHAYqGmRSztoM
   Wp2nnHwI3Dfp5spZzISSa5Sd/kVmDoLyfmzAbZiLs2O+LDjZa9j63EI8U
   0xkcHyaWCN910FvjLPg7CltQzxl5MsXSHuAcIBV4NByKgb9coVkTn5RkI
   Oo1kECk5UJWPLgzxwv9jK9hHrP/Zrhf/410wNA56OtyNtstSVR1+mWyXO
   l6318C7kDSmUEW8u/3SOb4GmQVuEzPfqocj4j5ismCOr84eMifLDLJB81
   QYBH1ik/xNNCIEo/Q/TU9NBxzuY0xWu/4YtVWXwdXnmbK4qmGmjrDpgCl
   g==;
X-CSE-ConnectionGUID: BtqZFJIGRTmyI9RCoGQOJA==
X-CSE-MsgGUID: vrm8r3/gScKbB0dOondaCg==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7708350"
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="7708350"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 21:43:37 -0800
X-CSE-ConnectionGUID: 6eSsvTWkQMSFy0ZLQ19nnQ==
X-CSE-MsgGUID: ovsAtBFeQQ+5dDtq75wP5w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="17803012"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa003.fm.intel.com with ESMTP; 31 Dec 2026 21:43:36 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjVQL-000000000pD-1iDK;
	Fri, 01 Jan 2027 05:43:33 +0000
Date: Fri, 1 Jan 2027 06:42:38 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: Re: [PATCH v3 3/3] ALSA: virtio: Synchronise message allocation and
 freeing with ack callbacks
Message-ID: <20270101064204.5M0RXlFX-lkp@intel.com>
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

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261223134658.1910378-4-lee@kernel.org>
References: <20261223134658.1910378-4-lee@kernel.org>
TO: Lee Jones <lee@kernel.org>
TO: lee@kernel.org
TO: Anton Yakovlev <anton.yakovlev@opensynergy.com>
TO: "Michael S. Tsirkin" <mst@redhat.com>
TO: Jaroslav Kysela <perex@perex.cz>
TO: Takashi Iwai <tiwai@suse.com>
TO: "Ting-Han Hou" <ue081723@gmail.com>
TO: Eric Curtin <ericcurtin17@gmail.com>
TO: Matias Ezequiel Vara Larsen <mvaralar@redhat.com>
TO: virtualization@lists.linux.dev
TO: linux-sound@vger.kernel.org
CC: linux-kernel@vger.kernel.org
CC: stable@vger.kernel.org

Hi Lee,

kernel test robot noticed the following build warnings:

[auto build test WARNING on tiwai-sound/for-next]
[also build test WARNING on tiwai-sound/for-linus lee-leds/for-leds-next mst-vhost/linux-next linus/master v7.4 next-20261229]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Lee-Jones/ALSA-pcm-Reject-drain-during-non-atomic-buffer-operations/20261223-134631
base:   https://git.kernel.org/pub/scm/linux/kernel/git/tiwai/sound.git for-next
patch link:    https://lore.kernel.org/r/20261223134658.1910378-4-lee%40kernel.org
patch subject: [PATCH v3 3/3] ALSA: virtio: Synchronise message allocation and freeing with ack callbacks
:::::: branch date: 9 days ago
:::::: commit date: 9 days ago
config: hexagon-randconfig-r2100-20261231 (https://download.01.org/0day-ci/archive/20270101/20270101064204.5M0RXlFX-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 98b2966e5ed3f91141d9dae4ebde87cb32d12a89)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20270101064204.5M0RXlFX-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> sound/virtio/virtio_pcm_msg.c:214:1-20: virtsnd_pcm_msg_reset() asserts &vss->lock is held but lacks __must_hold(&vss->lock) or __must_hold_shared(&vss->lock); check prototype

vim +214 sound/virtio/virtio_pcm_msg.c

f40a28679e0b7cb Anton Yakovlev 2021-03-02  199  
f0e9db0f84249b6 Ting-Han Hou   2026-10-11  200  /**
f0e9db0f84249b6 Ting-Han Hou   2026-10-11  201   * virtsnd_pcm_msg_reset() - Reset the fill level of all I/O messages.
f0e9db0f84249b6 Ting-Han Hou   2026-10-11  202   * @vss: VirtIO PCM substream.
f0e9db0f84249b6 Ting-Han Hou   2026-10-11  203   *
f0e9db0f84249b6 Ting-Han Hou   2026-10-11  204   * Messages that were only partially filled by the application when the
f0e9db0f84249b6 Ting-Han Hou   2026-10-11  205   * substream was stopped are never sent to the device, so their length must be
f0e9db0f84249b6 Ting-Han Hou   2026-10-11  206   * cleared before the substream is started again.
f0e9db0f84249b6 Ting-Han Hou   2026-10-11  207   *
172897e7b83bd9e Lee Jones      2026-12-23  208   * Context: Any context. Caller must hold the VirtIO substream spinlock.
f0e9db0f84249b6 Ting-Han Hou   2026-10-11  209   */
f0e9db0f84249b6 Ting-Han Hou   2026-10-11  210  void virtsnd_pcm_msg_reset(struct virtio_pcm_substream *vss)
f0e9db0f84249b6 Ting-Han Hou   2026-10-11  211  {
f0e9db0f84249b6 Ting-Han Hou   2026-10-11  212  	unsigned int i;
f0e9db0f84249b6 Ting-Han Hou   2026-10-11  213  
172897e7b83bd9e Lee Jones      2026-12-23 @214  	lockdep_assert_held(&vss->lock);
f0e9db0f84249b6 Ting-Han Hou   2026-10-11  215  	for (i = 0; vss->msgs && i < vss->nmsgs; ++i)
f0e9db0f84249b6 Ting-Han Hou   2026-10-11  216  		vss->msgs[i]->length = 0;
f0e9db0f84249b6 Ting-Han Hou   2026-10-11  217  }
f0e9db0f84249b6 Ting-Han Hou   2026-10-11  218  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

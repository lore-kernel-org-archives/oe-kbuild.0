Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796362852;
	b=ZRhEL6rsqNwtsVl2kP0w+IGYAKJk4Mj1+47zT0J4PcBaODuusKc7tn1Y1WrIACuYS1G+
	 3aSU7VT0CsLeEJmyhE2Eir96xa8nf4aSiZWJi037MGaDSeHbAFSvfCE3HcSwEE82asoGJ
	 7sIvVxNGNOspuZT63t4TDJUl+Sb0xVTX6JFWhfdjZnfTwRHeQKUOPhUDmq0Crv6pODKLa
	 2VS+HaoqEhnRBSIZU+pkKtqJ46pnM7rHq4eXZ5dUQ8Cg4tE/ad9hEY5HiTUtNop5JtLKw
	 G/RL47GWxghK1i4ORmYccx5OY87flhLLU7k4BRYt+qfgEd9rUOoUtDihOHcGLE3UwEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796362852;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=aMEN6gdtr1pJB4KqCJIXXvQhxMJaBC3pYfXZAZMlkxs=;
	b=wn0q9N3KPoz0JqPbyOtT3UA/1DK3HEFilntjIWl6hQxIu6E4TI/2rqH0elPsjYsUqz1j
	 GNULQ+weEQhbJ1Mkr8cBz9KZcgMW1ANrPqKznOBClOoDoUeyejvxnHQkKquthZ+2I+3xx
	 d4vn3SwKV93mqjRHbgE1wUPzsZ1DTAAch8FRvSBRNJDpcH3dp4fTMJxGoh8wEZw6tIbta
	 y/jQMboU/mRr/w2ly86QiJmdY8YAcM2FmtgRuPgtA5frpGrgrFzqbJOigaBM5Eo984Usy
	 9YA6O+5E3rjfnCSSj0E42hXzBXwwHrYTC8J2kBjUrcetkbg7PpcBQQdDpod/L6XDSNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SqZr7oFU;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 391F8606A322
	for <oe-kbuild@lists.linux.dev>; Fri,  4 Dec 2026 05:40:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 391F8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SqZr7oFU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796362853; x=1827898853;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=aMEN6gdtr1pJB4KqCJIXXvQhxMJaBC3pYfXZAZMlkxs=;
  b=SqZr7oFUmBV0co8ddJac6pt8DtAbnWrcwMDzDDiJMsoTuLQQsogD9QqS
   iMyHJzJzrBMuZYjD0ZxmwgbLag+myEPQLunNFVSpgeX5oAirwBhbh+gDk
   0LnNDeL+sNuzZOSZaQIbzI6RRsmJtFj+Pq0IfVK2Wyzz3yw6cQKg7OsYI
   E8IAQxqDGlQ9hNMJJ1YmnQZNrJXPO2WBcFGRKMaJa7Grjyx+D7A6mDxmw
   s0/bSwEW4W89RgkXq+t46DPFhmdsGg4Xps56VnwG38WlU16+kEEn1Thln
   OymrAY64knRQVspqSnG3ISaG/Z47pjJff6PJiKl1IkD7dPsP9T0S2lbTx
   g==;
X-CSE-ConnectionGUID: g5zIFXdISC+kgn5dgJq/Rw==
X-CSE-MsgGUID: KA+s3ZSeSbygGIxk6KgVvw==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5348854"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5348854"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 21:40:52 -0800
X-CSE-ConnectionGUID: gywt+F/oTkWbKcxMobcIVA==
X-CSE-MsgGUID: TKtrXLExS7yIFE55Unb6IA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14247964"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa002.fm.intel.com with ESMTP; 03 Dec 2026 21:40:51 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZM2K-00000001jJV-15HV;
	Fri, 04 Dec 2026 05:40:48 +0000
Date: Fri, 4 Dec 2026 13:40:38 +0800
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH 2/3] ALSA: hda: hdmi_chmap: Update HDMI channel map codec
 read callers
Message-ID: <20261204133635.LSX6hR8k-lkp@intel.com>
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
CC: llvm@lists.linux.dev
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261203170741.3873-3-sreekuttan2156239@gmail.com>
References: <20261203170741.3873-3-sreekuttan2156239@gmail.com>
TO: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
TO: perex@perex.cz
TO: tiwai@suse.de
TO: lgirdwood@gmail.com
TO: broonie@kernel.org
CC: linux-sound@vger.kernel.org
CC: linux-kernel@vger.kernel.org
CC: Sreeraj S Kurup <sreekuttan2156239@gmail.com>

Hi Sreeraj,

kernel test robot noticed the following build errors:

[auto build test ERROR on tiwai-sound/for-next]
[also build test ERROR on tiwai-sound/for-linus broonie-sound/for-next linus/master v7.4-rc5 next-20261203]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Sreeraj-S-Kurup/ALSA-hda-core-Fix-command-creation-error-handling/20261203-170500
base:   https://git.kernel.org/pub/scm/linux/kernel/git/tiwai/sound.git for-next
patch link:    https://lore.kernel.org/r/20261203170741.3873-3-sreekuttan2156239%40gmail.com
patch subject: [PATCH 2/3] ALSA: hda: hdmi_chmap: Update HDMI channel map codec read callers
:::::: branch date: 12 hours ago
:::::: commit date: 12 hours ago
config: hexagon-allmodconfig (https://download.01.org/0day-ci/archive/20261204/20261204133635.LSX6hR8k-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 63b30c97f6082ebf34b31bdd81bb50df7672b67b)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204133635.LSX6hR8k-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261204133635.LSX6hR8k-lkp@intel.com/

All errors (new ones prefixed by >>):

>> sound/hda/core/hdmi_chmap.c:221:6: error: expected ')'
     221 |         int current;
         |             ^
   include/asm-generic/current.h:9:17: note: expanded from macro 'current'
       9 | #define current get_current()
         |                 ^
   include/asm-generic/current.h:8:45: note: expanded from macro 'get_current'
       8 | #define get_current() (current_thread_info()->task)
         |                                             ^
   sound/hda/core/hdmi_chmap.c:221:6: note: to match this '('
   include/asm-generic/current.h:9:17: note: expanded from macro 'current'
       9 | #define current get_current()
         |                 ^
   include/asm-generic/current.h:8:23: note: expanded from macro 'get_current'
       8 | #define get_current() (current_thread_info()->task)
         |                       ^
>> sound/hda/core/hdmi_chmap.c:223:2: error: member reference type 'int' is not a pointer
     223 |         current = hdmi_get_channel_count(codec, cvt_nid);
         |         ^~~~~~~
   include/asm-generic/current.h:9:17: note: expanded from macro 'current'
       9 | #define current get_current()
         |                 ^~~~~~~~~~~~~
   include/asm-generic/current.h:8:47: note: expanded from macro 'get_current'
       8 | #define get_current() (current_thread_info()->task)
         |                        ~~~~~~~~~~~~~~~~~~~~~  ^
   sound/hda/core/hdmi_chmap.c:224:6: error: member reference type 'int' is not a pointer
     224 |         if (current < 0)
         |             ^~~~~~~
   include/asm-generic/current.h:9:17: note: expanded from macro 'current'
       9 | #define current get_current()
         |                 ^~~~~~~~~~~~~
   include/asm-generic/current.h:8:47: note: expanded from macro 'get_current'
       8 | #define get_current() (current_thread_info()->task)
         |                        ~~~~~~~~~~~~~~~~~~~~~  ^
   sound/hda/core/hdmi_chmap.c:227:13: error: member reference type 'int' is not a pointer
     227 |         if (chs != current)
         |                    ^~~~~~~
   include/asm-generic/current.h:9:17: note: expanded from macro 'current'
       9 | #define current get_current()
         |                 ^~~~~~~~~~~~~
   include/asm-generic/current.h:8:47: note: expanded from macro 'get_current'
       8 | #define get_current() (current_thread_info()->task)
         |                        ~~~~~~~~~~~~~~~~~~~~~  ^
   4 errors generated.


vim +221 sound/hda/core/hdmi_chmap.c

739ffee97ed550a sound/hda/hdmi_chmap.c      Subhransu S. Prusty 2016-03-04  217  
739ffee97ed550a sound/hda/hdmi_chmap.c      Subhransu S. Prusty 2016-03-04  218  static void hdmi_set_channel_count(struct hdac_device *codec,
739ffee97ed550a sound/hda/hdmi_chmap.c      Subhransu S. Prusty 2016-03-04  219  				   hda_nid_t cvt_nid, int chs)
739ffee97ed550a sound/hda/hdmi_chmap.c      Subhransu S. Prusty 2016-03-04  220  {
ff0a879067c2df2 sound/hda/core/hdmi_chmap.c Sreeraj S Kurup     2026-12-03 @221  	int current;
ff0a879067c2df2 sound/hda/core/hdmi_chmap.c Sreeraj S Kurup     2026-12-03  222  
ff0a879067c2df2 sound/hda/core/hdmi_chmap.c Sreeraj S Kurup     2026-12-03 @223  	current = hdmi_get_channel_count(codec, cvt_nid);
ff0a879067c2df2 sound/hda/core/hdmi_chmap.c Sreeraj S Kurup     2026-12-03  224  	if (current < 0)
ff0a879067c2df2 sound/hda/core/hdmi_chmap.c Sreeraj S Kurup     2026-12-03  225  		return;
ff0a879067c2df2 sound/hda/core/hdmi_chmap.c Sreeraj S Kurup     2026-12-03  226  
ff0a879067c2df2 sound/hda/core/hdmi_chmap.c Sreeraj S Kurup     2026-12-03  227  	if (chs != current)
739ffee97ed550a sound/hda/hdmi_chmap.c      Subhransu S. Prusty 2016-03-04  228  		snd_hdac_codec_write(codec, cvt_nid, 0,
739ffee97ed550a sound/hda/hdmi_chmap.c      Subhransu S. Prusty 2016-03-04  229  				    AC_VERB_SET_CVT_CHAN_COUNT, chs - 1);
739ffee97ed550a sound/hda/hdmi_chmap.c      Subhransu S. Prusty 2016-03-04  230  }
739ffee97ed550a sound/hda/hdmi_chmap.c      Subhransu S. Prusty 2016-03-04  231  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

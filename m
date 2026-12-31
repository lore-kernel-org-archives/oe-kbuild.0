Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798748542;
	b=oXYApo9Q0kwTKP9xbKxk6RyVYaRmtVNbaffZC7YjbHXu5mpgPzyLDwdYICdIseuklKBy
	 xVtUX1/0lSXsBVtktoO/RjeYu7EugOxIYUDzijX2T2SjFHq0a3wlV3+Ws/LTwIAcPzbT3
	 s0JBYkjE7SopQ+AQJCEV+9mcJCjt1RpQjiSJ9bx7lRsrl9ilPK6G8G0kfTQZnS6Uw05NP
	 kihvOco3HnvwWli67YiwhXwUyPpNIgcLrhI/w42LiuLOOsJOZ128RRd7fyRQ4TiHWoTyA
	 7ua3zfWbHb2z7y4rFj5QHj3XH2HO4rZMg4V1QdawrQ3JUu6L8RnXxWbZGtXWSdtTLaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798748542;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=IjnEoOuLDGOgMlEO7QseuHv9PlvHlT8b8kvrm9G6DvM=;
	b=k/19XzA803aghfaaKV6B2YzvGYwUbi0VaPpvy6yfqZiOoezez+Uj6qFhkPFlyThRkyci
	 kYwxAOy0bl2B2id8xRiEZLYcc71yfYkl+vxuKnQjg6w/sa49RBc1JTuheRgfjOD/rGoai
	 ROGMZpDUoqFqKuSB4bEfp3dNey0oIU+xUY6vnyslGpSn1QCFXbK/4dcqroJgs6zFVKNPS
	 GR0YlEbt52kxUz7KILrHw2nAKx8ofNJStdtrvu5idH4UPZPlshG/c3JQke2TCrQI+MmB6
	 zmt2NIjOC4cW1eLCbZ7em2vhbbKqSpym5C5OijAG12B67UJ0jADHnacw/wqpic0TwAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UtFkj0Sc;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61A8E606A31F
	for <oe-kbuild@lists.linux.dev>; Thu, 31 Dec 2026 20:22:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61A8E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UtFkj0Sc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798748542; x=1830284542;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=IjnEoOuLDGOgMlEO7QseuHv9PlvHlT8b8kvrm9G6DvM=;
  b=UtFkj0ScPlHjMRvvzrCFu2J5Je6xRNKtudGhkMEKE/9zZ+Nq68sWDCPX
   srQfE0PeAlDeIlPTu5Cxh51k3+6R00YcEN+YbUovyWpQcCjJ/lzNfkNvF
   JQtbJV6R9NZOOv3rakB7aaxP80jDJcJQC4hY0CxzHrephc37WuH8m/zPo
   uG6mf3wo5vjWMoj4jtRD1xiU8tp1h1ZLFoojltsNHwm6dnFW7VR1VV0ZJ
   H2Z/O4czOFLamlHa1w0eWjgeRfHKEEAAxlj9dYl0/sUqJfkV2fuXZhpi+
   ENQlxxVrOQqY2qeDxkAZw+KoV7u/ClwGXlWbEhR9fYyusE7U4K7PyYOcA
   w==;
X-CSE-ConnectionGUID: j3KC9BNDQrCs6d+kB11p0g==
X-CSE-MsgGUID: sd0ASzjnQQaDjkDxBs8Naw==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7550959"
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="7550959"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 12:22:21 -0800
X-CSE-ConnectionGUID: /JLTqMinQOW9WV6os8a2jQ==
X-CSE-MsgGUID: GmFSMJBnRRuCYBn8KHH/cg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="20808370"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 31 Dec 2026 12:22:20 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjMfB-000000000al-2KLV;
	Thu, 31 Dec 2026 20:22:17 +0000
Date: Thu, 31 Dec 2026 21:21:30 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:797:1-20:
 xe_gt_sriov_pf_config_set_fair_ggtt_locked() asserts
 xe_gt_sriov_pf_master_mutex(gt) is held but lacks
 __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or
 __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))...
Message-ID: <20261231211227.uJsUtZLK-lkp@intel.com>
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
TO: "Piotr Pi=C3=B3rkowski" <piotr.piorkowski@intel.com>
CC: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git =
master
head:   98540d5e5c12be07ea1ea735db8e9f76a9eb5b51
commit: 8d86b9bdedcb5337efab33bda16825d9277d651a drm/xe/pf: Add locked vari=
ant of the fair VFs provisioning
date:   7 weeks ago
:::::: branch date: 3 hours ago
:::::: commit date: 7 weeks ago
config: x86_64-randconfig-2100-20261228 (https://download.01.org/0day-ci/ar=
chive/20261231/20261231211227.uJsUtZLK-lkp@intel.com/config)
compiler: gcc-13 (Debian 13.3.0-16) 13.3.0

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Fixes: 8d86b9bdedcb ("drm/xe/pf: Add locked variant of the fair VFs provi=
sioning")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261231211227.uJsUtZLK-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:254:1-20: pf_pick_vf_config()=
 asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_g=
t_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mu=
tex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:427:1-20: pf_push_vf_cfg() as=
serts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_s=
riov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex=
(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:462:1-20: pf_get_spare_ggtt()=
 asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_g=
t_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mu=
tex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:474:1-20: pf_set_spare_ggtt()=
 asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_g=
t_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mu=
tex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:689:1-20: xe_gt_sriov_pf_conf=
ig_bulk_set_ggtt_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held b=
ut lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared=
(xe_gt_sriov_pf_master_mutex(gt)); check prototype
>> drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:797:1-20: xe_gt_sriov_pf_conf=
ig_set_fair_ggtt_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held b=
ut lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared=
(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:880:1-20: pf_get_spare_ctxs()=
 asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_g=
t_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mu=
tex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:891:1-20: pf_set_spare_ctxs()=
 asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_g=
t_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mu=
tex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:923:1-20: pf_release_config_c=
txs() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold=
(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_mast=
er_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1137:1-20: xe_gt_sriov_pf_con=
fig_bulk_set_ctxs_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held =
but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_share=
d(xe_gt_sriov_pf_master_mutex(gt)); check prototype
>> drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1228:1-20: xe_gt_sriov_pf_con=
fig_set_fair_ctxs_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held =
but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_share=
d(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1253:1-20: pf_get_spare_dbs()=
 asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_g=
t_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mu=
tex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1264:1-20: pf_set_spare_dbs()=
 asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_g=
t_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mu=
tex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1295:1-20: pf_release_config_=
dbs() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold=
(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_mast=
er_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1426:1-20: xe_gt_sriov_pf_con=
fig_bulk_set_dbs_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held b=
ut lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared=
(xe_gt_sriov_pf_master_mutex(gt)); check prototype
>> drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1511:1-20: xe_gt_sriov_pf_con=
fig_set_fair_dbs_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held b=
ut lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared=
(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1542:1-20: pf_get_spare_lmem(=
) asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_=
gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_m=
utex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1553:1-20: pf_set_spare_lmem(=
) asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_=
gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_m=
utex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1684:1-20: pf_release_vf_conf=
ig_lmem() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_=
hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_=
master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1827:1-20: xe_gt_sriov_pf_con=
fig_bulk_set_lmem_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held =
but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_share=
d(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1877:1-20: xe_gt_sriov_pf_con=
fig_get_lmem_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but l=
acks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_=
gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1896:1-20: xe_gt_sriov_pf_con=
fig_set_lmem_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but l=
acks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_=
gt_sriov_pf_master_mutex(gt)); check prototype
>> drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2091:1-20: xe_gt_sriov_pf_con=
fig_set_fair_lmem_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held =
but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_share=
d(xe_gt_sriov_pf_master_mutex(gt)); check prototype
>> drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2129:1-20: xe_gt_sriov_pf_con=
fig_set_fair_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but l=
acks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_=
gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2219:1-20: xe_gt_sriov_pf_con=
fig_set_exec_quantum_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is he=
ld but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_sh=
ared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2258:1-20: xe_gt_sriov_pf_con=
fig_get_exec_quantum_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is he=
ld but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_sh=
ared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2285:1-20: pf_bulk_set_exec_q=
uantum() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_h=
old(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_m=
aster_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2452:1-20: xe_gt_sriov_pf_con=
fig_set_preempt_timeout_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is=
 held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold=
_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2490:1-20: xe_gt_sriov_pf_con=
fig_get_preempt_timeout_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is=
 held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold=
_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2517:1-20: pf_bulk_set_preemp=
t_timeout() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __mus=
t_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_p=
f_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2672:1-20: xe_gt_sriov_pf_con=
fig_set_sched_priority_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is =
held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_=
shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2735:1-20: xe_gt_sriov_pf_con=
fig_force_sched_priority_locked() asserts xe_gt_sriov_pf_master_mutex(gt) i=
s held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hol=
d_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2751:1-20: pf_reset_config_sc=
hed() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold=
(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_mast=
er_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2837:1-20: xe_gt_sriov_pf_con=
fig_set_fair_sched_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held=
 but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shar=
ed(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2953:1-20: pf_reset_config_th=
resholds() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must=
_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf=
_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2999:1-20: xe_gt_sriov_pf_con=
fig_release_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but la=
cks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_g=
t_sriov_pf_master_mutex(gt)); check prototype

vim +797 drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c

e448372e8a8ed2 Michal Wajdeczko 2025-11-12  775 =20
ac6598aed1b36d Michal Wajdeczko 2024-04-15  776  /**
8d86b9bdedcb53 Piotr Pi=C3=B3rkowski 2026-10-27  777   * xe_gt_sriov_pf_con=
fig_set_fair_ggtt_locked - Provision many VFs with fair GGTT.
ac6598aed1b36d Michal Wajdeczko 2024-04-15  778   * @gt: the &xe_gt (can't =
be media)
ac6598aed1b36d Michal Wajdeczko 2024-04-15  779   * @vfid: starting VF iden=
tifier (can't be 0)
ac6598aed1b36d Michal Wajdeczko 2024-04-15  780   * @num_vfs: number of VFs=
 to provision
ac6598aed1b36d Michal Wajdeczko 2024-04-15  781   *
8d86b9bdedcb53 Piotr Pi=C3=B3rkowski 2026-10-27  782   * The caller must ho=
ld the master PF mutex.
ac6598aed1b36d Michal Wajdeczko 2024-04-15  783   * This function can only =
be called on PF.
ac6598aed1b36d Michal Wajdeczko 2024-04-15  784   *
ac6598aed1b36d Michal Wajdeczko 2024-04-15  785   * Return: 0 on success or=
 a negative error code on failure.
ac6598aed1b36d Michal Wajdeczko 2024-04-15  786   */
8d86b9bdedcb53 Piotr Pi=C3=B3rkowski 2026-10-27  787  int xe_gt_sriov_pf_co=
nfig_set_fair_ggtt_locked(struct xe_gt *gt, unsigned int vfid,
ac6598aed1b36d Michal Wajdeczko 2024-04-15  788  					       unsigned int n=
um_vfs)
ac6598aed1b36d Michal Wajdeczko 2024-04-15  789  {
e448372e8a8ed2 Michal Wajdeczko 2025-11-12  790  	u64 profile =3D pf_profil=
e_fair_ggtt(gt, num_vfs);
ac6598aed1b36d Michal Wajdeczko 2024-04-15  791  	u64 fair;
ac6598aed1b36d Michal Wajdeczko 2024-04-15  792 =20
ac6598aed1b36d Michal Wajdeczko 2024-04-15  793  	xe_gt_assert(gt, vfid);
ac6598aed1b36d Michal Wajdeczko 2024-04-15  794  	xe_gt_assert(gt, num_vfs);
ffab82b062a8e7 Michal Wajdeczko 2025-07-13  795  	xe_gt_assert(gt, xe_gt_is=
_main_type(gt));
ac6598aed1b36d Michal Wajdeczko 2024-04-15  796 =20
8d86b9bdedcb53 Piotr Pi=C3=B3rkowski 2026-10-27 @797  	lockdep_assert_held(=
xe_gt_sriov_pf_master_mutex(gt));
ac6598aed1b36d Michal Wajdeczko 2024-04-15  798 =20
196de4b20b6bf2 Michal Wajdeczko 2026-08-05  799  	fair =3D pf_estimate_fair=
_ggtt(gt, num_vfs);
ac6598aed1b36d Michal Wajdeczko 2024-04-15  800  	if (!fair)
ac6598aed1b36d Michal Wajdeczko 2024-04-15  801  		return -ENOSPC;
ac6598aed1b36d Michal Wajdeczko 2024-04-15  802 =20
e448372e8a8ed2 Michal Wajdeczko 2025-11-12  803  	fair =3D min(fair, profil=
e);
e448372e8a8ed2 Michal Wajdeczko 2025-11-12  804  	if (fair < profile)
e448372e8a8ed2 Michal Wajdeczko 2025-11-12  805  		xe_gt_sriov_info(gt, "Us=
ing non-profile provisioning (%s %llu vs %llu)\n",
e448372e8a8ed2 Michal Wajdeczko 2025-11-12  806  				 "GGTT", fair, profile=
);
e448372e8a8ed2 Michal Wajdeczko 2025-11-12  807 =20
196de4b20b6bf2 Michal Wajdeczko 2026-08-05  808  	return xe_gt_sriov_pf_con=
fig_bulk_set_ggtt_locked(gt, vfid, num_vfs, fair);
ac6598aed1b36d Michal Wajdeczko 2024-04-15  809  }
ac6598aed1b36d Michal Wajdeczko 2024-04-15  810 =20

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

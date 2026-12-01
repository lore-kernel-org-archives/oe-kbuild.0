Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796135713;
	b=fs5RU3P6wZNnRTEcv8AuX2uYrWmQyjTDaFEcR88zhCZcnsdoFmYzeDu4+1R8paINkKwS
	 x7lFdPQD3UmhsCTEzj3u+JJBKMgHEe7G6wJ0BLl2E8G9qoUDPa1ERi0LlPcGNR+WSCj27
	 QSvnzIWuV5R+zmZzBf50PJVBtrKgB4fYKL99+bN7rQ8ZOqZ+PUGZ5eNeeUFan1e/i5IjY
	 8TW8oli0BOh5ygGKeWxMx2FmxhUAAAVAUHAeX/1xtmLKWVboKrTIgH4gYJ321tEac9j/h
	 bsYiaNwx/NeQbudsm6efX4i+TFOGLx2S71+zIQUFDJfHcLtCt2y+AvTiMkzisBBTXnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796135713;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=X304NLC3bFY2GdsIYT6orvxf4x2VvEXS5tTwTzFNC8s=;
	b=g0USRFWkwcxBidpmEQ2pqJ6MgT94pqfgJzhd8cNh8FedwO0yMUUQOQg5WydoaWCUxyCW
	 w/7UYAn+5BjfdshIVmEyrAwiBRjc9ZfQYFZwJSb/0Iu7ISC+to421OwMUA2yy3eG3Ogtz
	 1WjW8Pff5mGe7ndn+SqvboeqiuyBYOuC5wKYqxXNT8Y+989PUD68LQacOfDfoXGxU5qV3
	 nrOEV+VjJUq3xPdyZLSddmFM/vZhKLSkKuAH18sqKI6rV/7MO4O07T60fsQkJFJ9LXCNU
	 z5BjPpqyeCnpKx7+d9jXk9nif46R2W+YiPwFG5djnTj/GI4z3t8oU0oJLucSmMgbjSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FhCclcqo;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2DA1606A320
	for <oe-kbuild@lists.linux.dev>; Tue,  1 Dec 2026 14:35:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2DA1606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FhCclcqo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796135712; x=1827671712;
  h=date:from:to:cc:subject:message-id;
  bh=X304NLC3bFY2GdsIYT6orvxf4x2VvEXS5tTwTzFNC8s=;
  b=FhCclcqofsyddq8MGDM6krmGrBdT85wsqnh5ih36htygEvj1VcSjYrLM
   6fXWPgZYZFeKgBk7zzLke16KgNXOHrugKZoJxQTJhmlnahrqWuzJ7OgBV
   UqaxpsfT1mad9vTzyVsJOldfUBGeF98Mrd8jQFPhtWuu+zbfD+l/OfgP/
   aFutanizTs+GRRZ+hTAQraCbIMl46ofjfehyMt55WTlATT7dsnoKSBwnm
   N1GpvpkWV4FvrHDVHLSCpdlInF3N/iteY8UQRTTbEYlt102MliCqopH6x
   R8qBsAuNtoHylHYw+h9Xwqw/Ysmiz7mVn/BOIfrtVfTaXK3kZ9AbNE+Cx
   Q==;
X-CSE-ConnectionGUID: fbxVR2/IRJyJwbTOuv6Jqg==
X-CSE-MsgGUID: Gy44fVroR6GDE4Md3AUrgw==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4923962"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4923962"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 06:35:11 -0800
X-CSE-ConnectionGUID: aZqK+YKIRpK16injPeOwyQ==
X-CSE-MsgGUID: uwtbCXSAR7eVxQAc+KLGKw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="13488580"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa003.fm.intel.com with ESMTP; 01 Dec 2026 06:35:10 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYOwm-000000001p4-0Y6o;
	Tue, 01 Dec 2026 14:35:08 +0000
Date: Tue, 01 Dec 2026 15:34:34 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [kkdwivedi:cancellations 13/107] kernel/bpf/pads.c:98:16:
 sparse: warning: Initializer entry defined twice
Message-ID: <20261201153024.Dp0O7w0v-lkp@intel.com>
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
:::::: Manual check reason: "low confidence static check warning: kernel/bpf/pads.c:98:16: sparse: warning: Initializer entry defined twice"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: Kumar Kartikeya Dwivedi <memxor@gmail.com>

tree:   https://github.com/kkdwivedi/linux cancellations
head:   f41378f2850991116cc192f6f0396ec1e7ef7125
commit: f3e6d1876d3eb7c408820c440236981fdfa90288 [13/107] bpf: Emit landing pads that leave RCU sections
:::::: branch date: 7 hours ago
:::::: commit date: 7 hours ago
config: i386-randconfig-r2309-20261201 (https://download.01.org/0day-ci/archive/20261201/20261201153024.Dp0O7w0v-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261201/20261201153024.Dp0O7w0v-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261201153024.Dp0O7w0v-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> kernel/bpf/pads.c:98:16: sparse: warning: Initializer entry defined twice
   kernel/bpf/pads.c:98:16: sparse:   also defined here

vim +98 kernel/bpf/pads.c

f3e6d1876d3eb7c Alexei Starovoitov 2026-11-12   88  
f3e6d1876d3eb7c Alexei Starovoitov 2026-11-12   89  /* Returns the record of the site, which is allocated empty if there is none, or NULL */
f3e6d1876d3eb7c Alexei Starovoitov 2026-11-12   90  struct bpf_pad_plan *bpf_pad_plan_get(struct bpf_verifier_env *env, int insn_idx,
f3e6d1876d3eb7c Alexei Starovoitov 2026-11-12   91  				      enum bpf_site_kind kind)
f3e6d1876d3eb7c Alexei Starovoitov 2026-11-12   92  {
f3e6d1876d3eb7c Alexei Starovoitov 2026-11-12   93  	struct bpf_insn_aux_data *aux = &env->insn_aux_data[insn_idx];
f3e6d1876d3eb7c Alexei Starovoitov 2026-11-12   94  	struct bpf_pad_plan *plan = bpf_pad_plan(aux, kind);
f3e6d1876d3eb7c Alexei Starovoitov 2026-11-12   95  
f3e6d1876d3eb7c Alexei Starovoitov 2026-11-12   96  	if (plan)
f3e6d1876d3eb7c Alexei Starovoitov 2026-11-12   97  		return plan;
f3e6d1876d3eb7c Alexei Starovoitov 2026-11-12  @98  	plan = kzalloc_obj(*plan, BPF_VERIFIER_GFP);
f3e6d1876d3eb7c Alexei Starovoitov 2026-11-12   99  	if (!plan)
f3e6d1876d3eb7c Alexei Starovoitov 2026-11-12  100  		return NULL;
f3e6d1876d3eb7c Alexei Starovoitov 2026-11-12  101  	plan->kind = kind;
f3e6d1876d3eb7c Alexei Starovoitov 2026-11-12  102  	plan->next = aux->pad_plans;
f3e6d1876d3eb7c Alexei Starovoitov 2026-11-12  103  	aux->pad_plans = plan;
f3e6d1876d3eb7c Alexei Starovoitov 2026-11-12  104  	return plan;
f3e6d1876d3eb7c Alexei Starovoitov 2026-11-12  105  }
f3e6d1876d3eb7c Alexei Starovoitov 2026-11-12  106  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798870207;
	b=GwQnihtQFFdLNwStdcs5ZRB+H0vhsLPwhHcHKx1qFJ/9vsdepYsVGfQjiajtRVj+JUtx
	 hXN66NRJDoA0gOm8IDvD3wACjo2A4VBpkWT/GDAxARnAFeaE1hg/xF0nn5Map1JkDKAPf
	 RUOskvacRvyNnZnrulwPP3+kU5cITsQa7Robs9CuQanjMBiIeimyMPSOQO5/HRjcEKPy/
	 3PPYVm/Q5jGyx1AiOjYljRbur4G0nIJDQppDNF8uoPrRg4K4vKqm871u6NTa+8eixn/IR
	 pQMVQo3LSVGrQYUs7zDNsQ6LqtXAKSx47ZnWT8sb+a+GyXH6QVfH2vjwk+qawCwJryw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798870207;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=xNLNHNsGKrqU54GbxVIpKvSp6PWWH/cWfah2EIC64uE=;
	b=sFCMjoCYWmJ9QMQVYPIB52uNSb2KnkRpPHAnFcb131ewujkcZEDyVXvzcBon8FIltHSD
	 mgCz+WlUs4iyd9pJWGuFqKggj3rVj84g+7VE6di7jQMr8n1rCsLh3bzIyA4Rw1iiYcBMD
	 dnDiajXtU31ht8uZ9zktFtxux+fJVcDSzTVGM9KYnZV5swY9Tv9yWfbcD3svRTn7TDjFP
	 zQr89ixP81jKo+B2HljDQEWpB0lpiOK0wnE9JMBCFOP7Bnp8VVQiCZosaFIrvP6sb1oUY
	 4g/IdQCYFYoY8BH6EpaRWzWeeBCQq2v2LXIW+xItrjjRQqaPLHvp4c7QrqDCLS8+Cpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ePuevCQb;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0C98606A31F
	for <oe-kbuild@lists.linux.dev>; Sat,  2 Jan 2027 06:10:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0C98606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ePuevCQb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798870206; x=1830406206;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=xNLNHNsGKrqU54GbxVIpKvSp6PWWH/cWfah2EIC64uE=;
  b=ePuevCQbrLV0v1YDH62+jdtIxPAiHZIFm9uBR/Q+sF8fEOn0ahEbNw0H
   0U5hS6EIJdT6mMQ4Erht4e7fTGitRP+ixt9q+JjvebDKya31oZ8vbOFfD
   wuyKVlrFpL9WYOD8IZU6Bl9LKVSs3q7vjywtYfOOlcwzkx+0iCD4jpKDC
   9fMdhGYPHvk8zeWsxlikCC9aQJ47d6nyW0V38krJ59aphwmvv6zXoIuuc
   DlGjZUHB93YE8jtAq9/+urmP9SusbA+OTNzB2uHX+Gx2G5xyCIP6810W+
   Z/lpxf/KK3HlGVW7CqKnIP0U/hzuVc5IxhCGZdqE0sVgdx7Qqm+vwP4ma
   w==;
X-CSE-ConnectionGUID: wq4OuNwUQr26b1WcLN2bOA==
X-CSE-MsgGUID: ewxp+yxfST6543JpqPviXA==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7701625"
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="7701625"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 22:10:06 -0800
X-CSE-ConnectionGUID: R2DdIY+9SL2H0vmd8H7Png==
X-CSE-MsgGUID: LrLFWlK+Tf6bR2QOmMHn9Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="21091911"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa008.fm.intel.com with ESMTP; 01 Jan 2027 22:10:04 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjsJV-0000000019n-1yMp;
	Sat, 02 Jan 2027 06:10:01 +0000
Date: Sat, 02 Jan 2027 07:09:10 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/gpu/drm/xe/xe_userptr.c:45:1-25:
 __xe_vm_userptr_needs_repin() asserts &vm->svm.gpusvm.notifier_lock is held
 but lacks __must_hold_shared(&vm->svm.gpusvm.notifier_lock); check prototype
Message-ID: <20270102070251.2cYwF4cH-lkp@intel.com>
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
TO: "Thomas Hellstr=C3=B6m" <thomas.hellstrom@linux.intel.com>
CC: Matthew Auld <matthew.auld@intel.com>

Hi Thomas,

First bad commit (maybe !=3D root cause):

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git =
master
head:   4282ca8931bb8199f569bb2bb46752b22b6b31f4
commit: bdcdf968be314b6fc8835b99fb4519e7619671e6 drm, drm/xe: Fix xe userpt=
r in the absence of CONFIG_DEVICE_PRIVATE
date:   12 months ago
:::::: branch date: 31 hours ago
:::::: commit date: 12 months ago
config: s390-randconfig-r2101-20261230 (https://download.01.org/0day-ci/arc=
hive/20270102/20270102070251.2cYwF4cH-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 680=
37a5bb333d0ecb0f62b846df2a4e34bf10160)

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Fixes: bdcdf968be31 ("drm, drm/xe: Fix xe userptr in the absence of CONFI=
G_DEVICE_PRIVATE")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20270102070251.2cYwF4cH-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/gpu/drm/xe/xe_userptr.c:45:1-25: __xe_vm_userptr_needs_repin() a=
sserts &vm->svm.gpusvm.notifier_lock is held but lacks __must_hold_shared(&=
vm->svm.gpusvm.notifier_lock); check prototype
>> drivers/gpu/drm/xe/xe_userptr.c:192:1-26: xe_vm_userptr_pin() asserts &v=
m->lock is held but lacks __must_hold(&vm->lock); check prototype

vim +45 drivers/gpu/drm/xe/xe_userptr.c

dd25b995a2711cb Matthew Auld  2025-08-28   31 =20
dd25b995a2711cb Matthew Auld  2025-08-28   32  /**
dd25b995a2711cb Matthew Auld  2025-08-28   33   * __xe_vm_userptr_needs_rep=
in() - Check whether the VM does have userptrs
dd25b995a2711cb Matthew Auld  2025-08-28   34   * that need repinning.
dd25b995a2711cb Matthew Auld  2025-08-28   35   * @vm: The VM.
dd25b995a2711cb Matthew Auld  2025-08-28   36   *
dd25b995a2711cb Matthew Auld  2025-08-28   37   * This function checks for =
whether the VM has userptrs that need repinning,
9e978741488261e Matthew Auld  2025-08-28   38   * and provides a release-ty=
pe barrier on the svm.gpusvm.notifier_lock after
dd25b995a2711cb Matthew Auld  2025-08-28   39   * checking.
dd25b995a2711cb Matthew Auld  2025-08-28   40   *
dd25b995a2711cb Matthew Auld  2025-08-28   41   * Return: 0 if there are no=
 userptrs needing repinning, -EAGAIN if there are.
dd25b995a2711cb Matthew Auld  2025-08-28   42   */
dd25b995a2711cb Matthew Auld  2025-08-28   43  int __xe_vm_userptr_needs_re=
pin(struct xe_vm *vm)
dd25b995a2711cb Matthew Auld  2025-08-28   44  {
9e978741488261e Matthew Auld  2025-08-28  @45  	lockdep_assert_held_read(&v=
m->svm.gpusvm.notifier_lock);
dd25b995a2711cb Matthew Auld  2025-08-28   46 =20
dd25b995a2711cb Matthew Auld  2025-08-28   47  	return (list_empty(&vm->use=
rptr.repin_list) &&
dd25b995a2711cb Matthew Auld  2025-08-28   48  		list_empty(&vm->userptr.in=
validated)) ? 0 : -EAGAIN;
dd25b995a2711cb Matthew Auld  2025-08-28   49  }
dd25b995a2711cb Matthew Auld  2025-08-28   50 =20
dd25b995a2711cb Matthew Auld  2025-08-28   51  int xe_vma_userptr_pin_pages=
(struct xe_userptr_vma *uvma)
dd25b995a2711cb Matthew Auld  2025-08-28   52  {
dd25b995a2711cb Matthew Auld  2025-08-28   53  	struct xe_vma *vma =3D &uvm=
a->vma;
dd25b995a2711cb Matthew Auld  2025-08-28   54  	struct xe_vm *vm =3D xe_vma=
_vm(vma);
dd25b995a2711cb Matthew Auld  2025-08-28   55  	struct xe_device *xe =3D vm=
->xe;
9e978741488261e Matthew Auld  2025-08-28   56  	struct drm_gpusvm_ctx ctx =
=3D {
9e978741488261e Matthew Auld  2025-08-28   57  		.read_only =3D xe_vma_read=
_only(vma),
bce13d6ecd6c0e6 Matthew Brost 2025-10-15   58  		.device_private_page_owner=
 =3D xe_svm_devm_owner(xe),
bce13d6ecd6c0e6 Matthew Brost 2025-10-15   59  		.allow_mixed =3D true,
9e978741488261e Matthew Auld  2025-08-28   60  	};
dd25b995a2711cb Matthew Auld  2025-08-28   61 =20
dd25b995a2711cb Matthew Auld  2025-08-28   62  	lockdep_assert_held(&vm->lo=
ck);
dd25b995a2711cb Matthew Auld  2025-08-28   63  	xe_assert(xe, xe_vma_is_use=
rptr(vma));
dd25b995a2711cb Matthew Auld  2025-08-28   64 =20
9e978741488261e Matthew Auld  2025-08-28   65  	if (vma->gpuva.flags & XE_V=
MA_DESTROYED)
9e978741488261e Matthew Auld  2025-08-28   66  		return 0;
9e978741488261e Matthew Auld  2025-08-28   67 =20
9e978741488261e Matthew Auld  2025-08-28   68  	return drm_gpusvm_get_pages=
(&vm->svm.gpusvm, &uvma->userptr.pages,
9e978741488261e Matthew Auld  2025-08-28   69  				    uvma->userptr.notifi=
er.mm,
9e978741488261e Matthew Auld  2025-08-28   70  				    &uvma->userptr.notif=
ier,
9e978741488261e Matthew Auld  2025-08-28   71  				    xe_vma_userptr(vma),
9e978741488261e Matthew Auld  2025-08-28   72  				    xe_vma_userptr(vma) =
+ xe_vma_size(vma),
9e978741488261e Matthew Auld  2025-08-28   73  				    &ctx);
dd25b995a2711cb Matthew Auld  2025-08-28   74  }
dd25b995a2711cb Matthew Auld  2025-08-28   75 =20
dd25b995a2711cb Matthew Auld  2025-08-28   76  static void __vma_userptr_in=
validate(struct xe_vm *vm, struct xe_userptr_vma *uvma)
dd25b995a2711cb Matthew Auld  2025-08-28   77  {
dd25b995a2711cb Matthew Auld  2025-08-28   78  	struct xe_userptr *userptr =
=3D &uvma->userptr;
dd25b995a2711cb Matthew Auld  2025-08-28   79  	struct xe_vma *vma =3D &uvm=
a->vma;
dd25b995a2711cb Matthew Auld  2025-08-28   80  	struct dma_resv_iter cursor;
dd25b995a2711cb Matthew Auld  2025-08-28   81  	struct dma_fence *fence;
9e978741488261e Matthew Auld  2025-08-28   82  	struct drm_gpusvm_ctx ctx =
=3D {
9e978741488261e Matthew Auld  2025-08-28   83  		.in_notifier =3D true,
9e978741488261e Matthew Auld  2025-08-28   84  		.read_only =3D xe_vma_read=
_only(vma),
9e978741488261e Matthew Auld  2025-08-28   85  	};
dd25b995a2711cb Matthew Auld  2025-08-28   86  	long err;
dd25b995a2711cb Matthew Auld  2025-08-28   87 =20
dd25b995a2711cb Matthew Auld  2025-08-28   88  	/*
dd25b995a2711cb Matthew Auld  2025-08-28   89  	 * Tell exec and rebind wor=
ker they need to repin and rebind this
dd25b995a2711cb Matthew Auld  2025-08-28   90  	 * userptr.
dd25b995a2711cb Matthew Auld  2025-08-28   91  	 */
dd25b995a2711cb Matthew Auld  2025-08-28   92  	if (!xe_vm_in_fault_mode(vm=
) &&
dd25b995a2711cb Matthew Auld  2025-08-28   93  	    !(vma->gpuva.flags & XE=
_VMA_DESTROYED)) {
dd25b995a2711cb Matthew Auld  2025-08-28   94  		spin_lock(&vm->userptr.inv=
alidated_lock);
dd25b995a2711cb Matthew Auld  2025-08-28   95  		list_move_tail(&userptr->i=
nvalidate_link,
dd25b995a2711cb Matthew Auld  2025-08-28   96  			       &vm->userptr.inval=
idated);
dd25b995a2711cb Matthew Auld  2025-08-28   97  		spin_unlock(&vm->userptr.i=
nvalidated_lock);
dd25b995a2711cb Matthew Auld  2025-08-28   98  	}
dd25b995a2711cb Matthew Auld  2025-08-28   99 =20
dd25b995a2711cb Matthew Auld  2025-08-28  100  	/*
dd25b995a2711cb Matthew Auld  2025-08-28  101  	 * Preempt fences turn into=
 schedule disables, pipeline these.
dd25b995a2711cb Matthew Auld  2025-08-28  102  	 * Note that even in fault =
mode, we need to wait for binds and
dd25b995a2711cb Matthew Auld  2025-08-28  103  	 * unbinds to complete, and=
 those are attached as BOOKMARK fences
dd25b995a2711cb Matthew Auld  2025-08-28  104  	 * to the vm.
dd25b995a2711cb Matthew Auld  2025-08-28  105  	 */
dd25b995a2711cb Matthew Auld  2025-08-28  106  	dma_resv_iter_begin(&cursor=
, xe_vm_resv(vm),
dd25b995a2711cb Matthew Auld  2025-08-28  107  			    DMA_RESV_USAGE_BOOKKE=
EP);
dd25b995a2711cb Matthew Auld  2025-08-28  108  	dma_resv_for_each_fence_unl=
ocked(&cursor, fence)
dd25b995a2711cb Matthew Auld  2025-08-28  109  		dma_fence_enable_sw_signal=
ing(fence);
dd25b995a2711cb Matthew Auld  2025-08-28  110  	dma_resv_iter_end(&cursor);
dd25b995a2711cb Matthew Auld  2025-08-28  111 =20
dd25b995a2711cb Matthew Auld  2025-08-28  112  	err =3D dma_resv_wait_timeo=
ut(xe_vm_resv(vm),
dd25b995a2711cb Matthew Auld  2025-08-28  113  				    DMA_RESV_USAGE_BOOKK=
EEP,
dd25b995a2711cb Matthew Auld  2025-08-28  114  				    false, MAX_SCHEDULE_=
TIMEOUT);
dd25b995a2711cb Matthew Auld  2025-08-28  115  	XE_WARN_ON(err <=3D 0);
dd25b995a2711cb Matthew Auld  2025-08-28  116 =20
dd25b995a2711cb Matthew Auld  2025-08-28  117  	if (xe_vm_in_fault_mode(vm)=
 && userptr->initial_bind) {
dd25b995a2711cb Matthew Auld  2025-08-28  118  		err =3D xe_vm_invalidate_v=
ma(vma);
dd25b995a2711cb Matthew Auld  2025-08-28  119  		XE_WARN_ON(err);
dd25b995a2711cb Matthew Auld  2025-08-28  120  	}
dd25b995a2711cb Matthew Auld  2025-08-28  121 =20
9e978741488261e Matthew Auld  2025-08-28  122  	drm_gpusvm_unmap_pages(&vm-=
>svm.gpusvm, &uvma->userptr.pages,
9e978741488261e Matthew Auld  2025-08-28  123  			       xe_vma_size(vma) >=
> PAGE_SHIFT, &ctx);
dd25b995a2711cb Matthew Auld  2025-08-28  124  }
dd25b995a2711cb Matthew Auld  2025-08-28  125 =20
dd25b995a2711cb Matthew Auld  2025-08-28  126  static bool vma_userptr_inva=
lidate(struct mmu_interval_notifier *mni,
dd25b995a2711cb Matthew Auld  2025-08-28  127  				   const struct mmu_noti=
fier_range *range,
dd25b995a2711cb Matthew Auld  2025-08-28  128  				   unsigned long cur_seq)
dd25b995a2711cb Matthew Auld  2025-08-28  129  {
dd25b995a2711cb Matthew Auld  2025-08-28  130  	struct xe_userptr_vma *uvma=
 =3D container_of(mni, typeof(*uvma), userptr.notifier);
dd25b995a2711cb Matthew Auld  2025-08-28  131  	struct xe_vma *vma =3D &uvm=
a->vma;
dd25b995a2711cb Matthew Auld  2025-08-28  132  	struct xe_vm *vm =3D xe_vma=
_vm(vma);
dd25b995a2711cb Matthew Auld  2025-08-28  133 =20
dd25b995a2711cb Matthew Auld  2025-08-28  134  	xe_assert(vm->xe, xe_vma_is=
_userptr(vma));
dd25b995a2711cb Matthew Auld  2025-08-28  135  	trace_xe_vma_userptr_invali=
date(vma);
dd25b995a2711cb Matthew Auld  2025-08-28  136 =20
dd25b995a2711cb Matthew Auld  2025-08-28  137  	if (!mmu_notifier_range_blo=
ckable(range))
dd25b995a2711cb Matthew Auld  2025-08-28  138  		return false;
dd25b995a2711cb Matthew Auld  2025-08-28  139 =20
dd25b995a2711cb Matthew Auld  2025-08-28  140  	vm_dbg(&xe_vma_vm(vma)->xe-=
>drm,
dd25b995a2711cb Matthew Auld  2025-08-28  141  	       "NOTIFIER: addr=3D0x=
%016llx, range=3D0x%016llx",
dd25b995a2711cb Matthew Auld  2025-08-28  142  		xe_vma_start(vma), xe_vma_=
size(vma));
dd25b995a2711cb Matthew Auld  2025-08-28  143 =20
9e978741488261e Matthew Auld  2025-08-28  144  	down_write(&vm->svm.gpusvm.=
notifier_lock);
dd25b995a2711cb Matthew Auld  2025-08-28  145  	mmu_interval_set_seq(mni, c=
ur_seq);
dd25b995a2711cb Matthew Auld  2025-08-28  146 =20
dd25b995a2711cb Matthew Auld  2025-08-28  147  	__vma_userptr_invalidate(vm=
, uvma);
9e978741488261e Matthew Auld  2025-08-28  148  	up_write(&vm->svm.gpusvm.no=
tifier_lock);
dd25b995a2711cb Matthew Auld  2025-08-28  149  	trace_xe_vma_userptr_invali=
date_complete(vma);
dd25b995a2711cb Matthew Auld  2025-08-28  150 =20
dd25b995a2711cb Matthew Auld  2025-08-28  151  	return true;
dd25b995a2711cb Matthew Auld  2025-08-28  152  }
dd25b995a2711cb Matthew Auld  2025-08-28  153 =20
dd25b995a2711cb Matthew Auld  2025-08-28  154  static const struct mmu_inte=
rval_notifier_ops vma_userptr_notifier_ops =3D {
dd25b995a2711cb Matthew Auld  2025-08-28  155  	.invalidate =3D vma_userptr=
_invalidate,
dd25b995a2711cb Matthew Auld  2025-08-28  156  };
dd25b995a2711cb Matthew Auld  2025-08-28  157 =20
dd25b995a2711cb Matthew Auld  2025-08-28  158  #if IS_ENABLED(CONFIG_DRM_XE=
_USERPTR_INVAL_INJECT)
dd25b995a2711cb Matthew Auld  2025-08-28  159  /**
dd25b995a2711cb Matthew Auld  2025-08-28  160   * xe_vma_userptr_force_inva=
lidate() - force invalidate a userptr
dd25b995a2711cb Matthew Auld  2025-08-28  161   * @uvma: The userptr vma to=
 invalidate
dd25b995a2711cb Matthew Auld  2025-08-28  162   *
dd25b995a2711cb Matthew Auld  2025-08-28  163   * Perform a forced userptr =
invalidation for testing purposes.
dd25b995a2711cb Matthew Auld  2025-08-28  164   */
dd25b995a2711cb Matthew Auld  2025-08-28  165  void xe_vma_userptr_force_in=
validate(struct xe_userptr_vma *uvma)
dd25b995a2711cb Matthew Auld  2025-08-28  166  {
dd25b995a2711cb Matthew Auld  2025-08-28  167  	struct xe_vm *vm =3D xe_vma=
_vm(&uvma->vma);
dd25b995a2711cb Matthew Auld  2025-08-28  168 =20
dd25b995a2711cb Matthew Auld  2025-08-28  169  	/* Protect against concurre=
nt userptr pinning */
dd25b995a2711cb Matthew Auld  2025-08-28  170  	lockdep_assert_held(&vm->lo=
ck);
dd25b995a2711cb Matthew Auld  2025-08-28  171  	/* Protect against concurre=
nt notifiers */
9e978741488261e Matthew Auld  2025-08-28  172  	lockdep_assert_held(&vm->sv=
m.gpusvm.notifier_lock);
dd25b995a2711cb Matthew Auld  2025-08-28  173  	/*
dd25b995a2711cb Matthew Auld  2025-08-28  174  	 * Protect against concurre=
nt instances of this function and
dd25b995a2711cb Matthew Auld  2025-08-28  175  	 * the critical exec sectio=
ns
dd25b995a2711cb Matthew Auld  2025-08-28  176  	 */
dd25b995a2711cb Matthew Auld  2025-08-28  177  	xe_vm_assert_held(vm);
dd25b995a2711cb Matthew Auld  2025-08-28  178 =20
dd25b995a2711cb Matthew Auld  2025-08-28  179  	if (!mmu_interval_read_retr=
y(&uvma->userptr.notifier,
9e978741488261e Matthew Auld  2025-08-28  180  				     uvma->userptr.pages=
.notifier_seq))
9e978741488261e Matthew Auld  2025-08-28  181  		uvma->userptr.pages.notifi=
er_seq -=3D 2;
dd25b995a2711cb Matthew Auld  2025-08-28  182  	__vma_userptr_invalidate(vm=
, uvma);
dd25b995a2711cb Matthew Auld  2025-08-28  183  }
dd25b995a2711cb Matthew Auld  2025-08-28  184  #endif
dd25b995a2711cb Matthew Auld  2025-08-28  185 =20
dd25b995a2711cb Matthew Auld  2025-08-28  186  int xe_vm_userptr_pin(struct=
 xe_vm *vm)
dd25b995a2711cb Matthew Auld  2025-08-28  187  {
dd25b995a2711cb Matthew Auld  2025-08-28  188  	struct xe_userptr_vma *uvma=
, *next;
dd25b995a2711cb Matthew Auld  2025-08-28  189  	int err =3D 0;
dd25b995a2711cb Matthew Auld  2025-08-28  190 =20
dd25b995a2711cb Matthew Auld  2025-08-28  191  	xe_assert(vm->xe, !xe_vm_in=
_fault_mode(vm));
dd25b995a2711cb Matthew Auld  2025-08-28 @192  	lockdep_assert_held_write(&=
vm->lock);
dd25b995a2711cb Matthew Auld  2025-08-28  193 =20
dd25b995a2711cb Matthew Auld  2025-08-28  194  	/* Collect invalidated user=
ptrs */
dd25b995a2711cb Matthew Auld  2025-08-28  195  	spin_lock(&vm->userptr.inva=
lidated_lock);
dd25b995a2711cb Matthew Auld  2025-08-28  196  	xe_assert(vm->xe, list_empt=
y(&vm->userptr.repin_list));
dd25b995a2711cb Matthew Auld  2025-08-28  197  	list_for_each_entry_safe(uv=
ma, next, &vm->userptr.invalidated,
dd25b995a2711cb Matthew Auld  2025-08-28  198  				 userptr.invalidate_link=
) {
dd25b995a2711cb Matthew Auld  2025-08-28  199  		list_del_init(&uvma->userp=
tr.invalidate_link);
dd25b995a2711cb Matthew Auld  2025-08-28  200  		list_add_tail(&uvma->userp=
tr.repin_link,
dd25b995a2711cb Matthew Auld  2025-08-28  201  			      &vm->userptr.repin_=
list);
dd25b995a2711cb Matthew Auld  2025-08-28  202  	}
dd25b995a2711cb Matthew Auld  2025-08-28  203  	spin_unlock(&vm->userptr.in=
validated_lock);
dd25b995a2711cb Matthew Auld  2025-08-28  204 =20
dd25b995a2711cb Matthew Auld  2025-08-28  205  	/* Pin and move to bind lis=
t */
dd25b995a2711cb Matthew Auld  2025-08-28  206  	list_for_each_entry_safe(uv=
ma, next, &vm->userptr.repin_list,
dd25b995a2711cb Matthew Auld  2025-08-28  207  				 userptr.repin_link) {
dd25b995a2711cb Matthew Auld  2025-08-28  208  		err =3D xe_vma_userptr_pin=
_pages(uvma);
dd25b995a2711cb Matthew Auld  2025-08-28  209  		if (err =3D=3D -EFAULT) {
dd25b995a2711cb Matthew Auld  2025-08-28  210  			list_del_init(&uvma->user=
ptr.repin_link);
dd25b995a2711cb Matthew Auld  2025-08-28  211  			/*
dd25b995a2711cb Matthew Auld  2025-08-28  212  			 * We might have already =
done the pin once already, but
dd25b995a2711cb Matthew Auld  2025-08-28  213  			 * then had to retry befo=
re the re-bind happened, due
dd25b995a2711cb Matthew Auld  2025-08-28  214  			 * some other condition i=
n the caller, but in the
dd25b995a2711cb Matthew Auld  2025-08-28  215  			 * meantime the userptr g=
ot dinged by the notifier such
dd25b995a2711cb Matthew Auld  2025-08-28  216  			 * that we need to revali=
date here, but this time we hit
dd25b995a2711cb Matthew Auld  2025-08-28  217  			 * the EFAULT. In such a =
case make sure we remove
dd25b995a2711cb Matthew Auld  2025-08-28  218  			 * ourselves from the reb=
ind list to avoid going down in
dd25b995a2711cb Matthew Auld  2025-08-28  219  			 * flames.
dd25b995a2711cb Matthew Auld  2025-08-28  220  			 */
dd25b995a2711cb Matthew Auld  2025-08-28  221  			if (!list_empty(&uvma->vm=
a.combined_links.rebind))
dd25b995a2711cb Matthew Auld  2025-08-28  222  				list_del_init(&uvma->vma=
.combined_links.rebind);
dd25b995a2711cb Matthew Auld  2025-08-28  223 =20
dd25b995a2711cb Matthew Auld  2025-08-28  224  			/* Wait for pending binds=
 */
dd25b995a2711cb Matthew Auld  2025-08-28  225  			xe_vm_lock(vm, false);
dd25b995a2711cb Matthew Auld  2025-08-28  226  			dma_resv_wait_timeout(xe_=
vm_resv(vm),
dd25b995a2711cb Matthew Auld  2025-08-28  227  					      DMA_RESV_USAGE_BO=
OKKEEP,
dd25b995a2711cb Matthew Auld  2025-08-28  228  					      false, MAX_SCHEDU=
LE_TIMEOUT);
dd25b995a2711cb Matthew Auld  2025-08-28  229 =20
9e978741488261e Matthew Auld  2025-08-28  230  			down_read(&vm->svm.gpusvm=
.notifier_lock);
dd25b995a2711cb Matthew Auld  2025-08-28  231  			err =3D xe_vm_invalidate_=
vma(&uvma->vma);
9e978741488261e Matthew Auld  2025-08-28  232  			up_read(&vm->svm.gpusvm.n=
otifier_lock);
dd25b995a2711cb Matthew Auld  2025-08-28  233  			xe_vm_unlock(vm);
dd25b995a2711cb Matthew Auld  2025-08-28  234  			if (err)
dd25b995a2711cb Matthew Auld  2025-08-28  235  				break;
dd25b995a2711cb Matthew Auld  2025-08-28  236  		} else {
dd25b995a2711cb Matthew Auld  2025-08-28  237  			if (err)
dd25b995a2711cb Matthew Auld  2025-08-28  238  				break;
dd25b995a2711cb Matthew Auld  2025-08-28  239 =20
dd25b995a2711cb Matthew Auld  2025-08-28  240  			list_del_init(&uvma->user=
ptr.repin_link);
dd25b995a2711cb Matthew Auld  2025-08-28  241  			list_move_tail(&uvma->vma=
.combined_links.rebind,
dd25b995a2711cb Matthew Auld  2025-08-28  242  				       &vm->rebind_list);
dd25b995a2711cb Matthew Auld  2025-08-28  243  		}
dd25b995a2711cb Matthew Auld  2025-08-28  244  	}
dd25b995a2711cb Matthew Auld  2025-08-28  245 =20
dd25b995a2711cb Matthew Auld  2025-08-28  246  	if (err) {
9e978741488261e Matthew Auld  2025-08-28  247  		down_write(&vm->svm.gpusvm=
.notifier_lock);
dd25b995a2711cb Matthew Auld  2025-08-28  248  		spin_lock(&vm->userptr.inv=
alidated_lock);
dd25b995a2711cb Matthew Auld  2025-08-28  249  		list_for_each_entry_safe(u=
vma, next, &vm->userptr.repin_list,
dd25b995a2711cb Matthew Auld  2025-08-28  250  					 userptr.repin_link) {
dd25b995a2711cb Matthew Auld  2025-08-28  251  			list_del_init(&uvma->user=
ptr.repin_link);
dd25b995a2711cb Matthew Auld  2025-08-28  252  			list_move_tail(&uvma->use=
rptr.invalidate_link,
dd25b995a2711cb Matthew Auld  2025-08-28  253  				       &vm->userptr.inva=
lidated);
dd25b995a2711cb Matthew Auld  2025-08-28  254  		}
dd25b995a2711cb Matthew Auld  2025-08-28  255  		spin_unlock(&vm->userptr.i=
nvalidated_lock);
9e978741488261e Matthew Auld  2025-08-28  256  		up_write(&vm->svm.gpusvm.n=
otifier_lock);
dd25b995a2711cb Matthew Auld  2025-08-28  257  	}
dd25b995a2711cb Matthew Auld  2025-08-28  258  	return err;
dd25b995a2711cb Matthew Auld  2025-08-28  259  }
dd25b995a2711cb Matthew Auld  2025-08-28  260 =20

:::::: The code at line 45 was first introduced by commit
:::::: 9e978741488261e117bb50e5dfcf8e4080990958 drm/xe/userptr: replace xe_=
hmm with gpusvm

:::::: TO: Matthew Auld <matthew.auld@intel.com>
:::::: CC: Matthew Auld <matthew.auld@intel.com>

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

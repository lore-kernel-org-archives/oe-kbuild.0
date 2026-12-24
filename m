Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798076151;
	b=ANWDt7iR+FV84zXDDHSjxqQiCku+oCLyfiiMWHWdX9s7IRU/gagEFSdJrTE0SLUlA3JS
	 48lCnRJePIzp/JUMjQPar/eTcWzEdQF/VECx4i5v8pfHVrqZzWvfSQLn0vi1fUK/2Ootw
	 gFblhnqdwfEfR2pudasLP5/9IXc+tPqdD6EXlaz/cJHsDwDqQXvZ7zo0PDElHtlT7zA8t
	 e5ujIq1Mk2LdhkXadfUwm/eemkuuJhoZhf1UuKOKV+ntsoYhMUOYOBLl8q0Szh23VvWWe
	 BH++DNvI08yRmeegkKZ26O4YWrQJ/P0g9yQZ9Tgntb0BF7Mmw4SGwx8AdzSUOn/XuMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798076151;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=kB6gP4dUeQg+IAujy0rFCtmIkLSIazHCdcQi0/fIUGs=;
	b=ZmAVawXk4TEAvPKtPel2Sk/CxLDg2Cuy7YfUD8U+divXD+d9cdbayNt89J7+0H0WAff5
	 eUiznmUikvt9G0Y+XjAqmotMeXJEoUv68WRYV8IeZ4THxiJWM5ViEz6LPAd96pDSxGWP+
	 egFxVW5XeH5+Fd8xjIMuAovmfTCyPmvasKsvO0j0Rn5vtWNrmoEHoW+k1XMbUp3rtI3Kx
	 WFJt8bC+sbjJdNuLqROTuyedd+zXnnzVVd+S72QrotX/3aUfqVTkrjY12laiDrezkYXDT
	 j8+G13uuZ7ndgdhqo47px9WC3KSUPhH0x3hRdautVMZeqje8ag3vEBLI218dvRdNOew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YiA0AIUH;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40179606A68C
	for <oe-kbuild@lists.linux.dev>; Thu, 24 Dec 2026 01:35:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40179606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YiA0AIUH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798076151; x=1829612151;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=kB6gP4dUeQg+IAujy0rFCtmIkLSIazHCdcQi0/fIUGs=;
  b=YiA0AIUHev4o/gKjas4x0dGKTLT8ZEQq0TRaHgn+zBJ3SlkGF5XpeLQ9
   gCIV+Ml7uNWqXVV/dJQ87S25ysLbTX6AGPuers0r6JDFL2bmS9MJBw8t/
   /WVmr876GatQvLZRgFt2KCoz3W9SaGQlXwrodhhfVaiwi45PexLT9j9m/
   UzEI9hRkoVNH/rlMUxUS0ztvCQZ0pvNOePhMrFJDu/yjFJiJSMOkkEVfU
   tt4+iMb2KT7au4rWEkgJSasFea4p01WHXfobVvZ+BOeqZpUoJZYkxqGva
   BUcI5L7QvZU/SeGDS4JduxoHisYLZJVdFCSTfAPw1bALET/zqfzl7z8ca
   w==;
X-CSE-ConnectionGUID: 2wus7jbtSeKzx/KdFk2AsQ==
X-CSE-MsgGUID: N9xFtNSKQOSmTO0fQGjFvQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7212646"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="7212646"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 17:35:50 -0800
X-CSE-ConnectionGUID: YXGd6SbwQnW+QTNQxFP6fw==
X-CSE-MsgGUID: tm/TWeokQF6HeUbKnGtf+Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="19519176"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa002.jf.intel.com with ESMTP; 23 Dec 2026 17:35:48 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgXk9-000000001ch-3N6L;
	Thu, 24 Dec 2026 01:35:45 +0000
Date: Thu, 24 Dec 2026 02:35:43 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c:2830:38-45: ERROR:
 invalid reference to the index variable of the iterator on line 2810
Message-ID: <20261224022905.HM8xsfYN-lkp@intel.com>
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
TO: Harry Wentland <harry.wentland@amd.com>
CC: Alex Deucher <alexander.deucher@amd.com>
CC: Alex Hung <alex.hung@amd.com>

Hi Harry,

First bad commit (maybe !=3D root cause):

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git =
master
head:   82b2a2eebcde98efd5791b269cb9b037b57da4f9
commit: af3f2f5db2659a13c256d2fb096c473eb50412ef drm/amdgpu: Remove UML bui=
ld exclusion from Kconfig
date:   7 months ago
:::::: branch date: 2 hours ago
:::::: commit date: 7 months ago
config: um-randconfig-r2103-20261223 (https://download.01.org/0day-ci/archi=
ve/20261224/20261224022905.HM8xsfYN-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 64c=
41754d504403311cc333e8aa322736fb3e8c3)

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Fixes: af3f2f5db265 ("drm/amdgpu: Remove UML build exclusion from Kconfig=
")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261224022905.HM8xsfYN-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c:2830:38-45: ERROR: invalid refere=
nce to the index variable of the iterator on line 2810

vim +2830 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c

74ef9527bd87ead Yunxiang Li                 2024-12-19  2775 =20
d38ceaf99ed015f Alex Deucher                2015-04-20  2776  /**
d38ceaf99ed015f Alex Deucher                2015-04-20  2777   * amdgpu_vm_=
fini - tear down a vm instance
d38ceaf99ed015f Alex Deucher                2015-04-20  2778   *
d38ceaf99ed015f Alex Deucher                2015-04-20  2779   * @adev: amd=
gpu_device pointer
d38ceaf99ed015f Alex Deucher                2015-04-20  2780   * @vm: reque=
sted vm
d38ceaf99ed015f Alex Deucher                2015-04-20  2781   *
8843dbbbf346031 Christian K=C3=B6nig             2016-01-26  2782   * Tear =
down @vm.
d38ceaf99ed015f Alex Deucher                2015-04-20  2783   * Unbind the=
 VM and remove all bos from the vm bo list
d38ceaf99ed015f Alex Deucher                2015-04-20  2784   */
d38ceaf99ed015f Alex Deucher                2015-04-20  2785  void amdgpu_v=
m_fini(struct amdgpu_device *adev, struct amdgpu_vm *vm)
d38ceaf99ed015f Alex Deucher                2015-04-20  2786  {
d38ceaf99ed015f Alex Deucher                2015-04-20  2787  	struct amdgp=
u_bo_va_mapping *mapping, *tmp;
132f34e4b558488 Christian K=C3=B6nig             2018-01-12  2788  	bool pr=
t_fini_needed =3D !!adev->gmc.gmc_funcs->set_prt;
2642cf110d08a40 Christian K=C3=B6nig             2017-10-13  2789  	struct =
amdgpu_bo *root;
7c703a7d3f2b50a xinhui pan                  2022-04-12  2790  	unsigned lon=
g flags;
b65709a92156b85 Christian K=C3=B6nig             2019-07-17  2791  	int i;
d38ceaf99ed015f Alex Deucher                2015-04-20  2792 =20
ede0dd86f45adf2 Felix Kuehling              2018-03-15  2793  	amdgpu_amdkf=
d_gpuvm_destroy_cb(adev, vm);
ede0dd86f45adf2 Felix Kuehling              2018-03-15  2794 =20
391629bdfcb9014 Nirmoy Das                  2021-06-15  2795  	root =3D amd=
gpu_bo_ref(vm->root.bo);
b65709a92156b85 Christian K=C3=B6nig             2019-07-17  2796  	amdgpu_=
bo_reserve(root, true);
b809ca91a5b7ecc Jesse.Zhang                 2025-09-25  2797  	/* Remove PA=
SID mapping before destroying VM */
b809ca91a5b7ecc Jesse.Zhang                 2025-09-25  2798  	if (vm->pasi=
d !=3D 0) {
b809ca91a5b7ecc Jesse.Zhang                 2025-09-25  2799  		xa_erase_ir=
q(&adev->vm_manager.pasids, vm->pasid);
b809ca91a5b7ecc Jesse.Zhang                 2025-09-25  2800  		vm->pasid =
=3D 0;
b809ca91a5b7ecc Jesse.Zhang                 2025-09-25  2801  	}
9c466bcbda68d73 Christian K=C3=B6nig             2020-04-07  2802  	dma_fen=
ce_wait(vm->last_unlocked, false);
9c466bcbda68d73 Christian K=C3=B6nig             2020-04-07  2803  	dma_fen=
ce_put(vm->last_unlocked);
7c703a7d3f2b50a xinhui pan                  2022-04-12  2804  	dma_fence_wa=
it(vm->last_tlb_flush, false);
7c703a7d3f2b50a xinhui pan                  2022-04-12  2805  	/* Make sure=
 that all fence callbacks have completed */
3e5067931b5df66 Christian K=C3=B6nig             2025-10-09  2806  	dma_fen=
ce_lock_irqsave(vm->last_tlb_flush, flags);
3e5067931b5df66 Christian K=C3=B6nig             2025-10-09  2807  	dma_fen=
ce_unlock_irqrestore(vm->last_tlb_flush, flags);
7c703a7d3f2b50a xinhui pan                  2022-04-12  2808  	dma_fence_pu=
t(vm->last_tlb_flush);
90b69cdc5f159be Christian K=C3=B6nig             2019-11-29  2809 =20
ee8bcc2333cc9e2 Pelloux-prayer, Pierre-eric 2019-10-23 @2810  	list_for_eac=
h_entry_safe(mapping, tmp, &vm->freed, list) {
6716a823d18d422 Christian K=C3=B6nig             2025-06-06  2811  		if (ma=
pping->flags & AMDGPU_VM_PAGE_PRT && prt_fini_needed) {
ee8bcc2333cc9e2 Pelloux-prayer, Pierre-eric 2019-10-23  2812  			amdgpu_vm_=
prt_fini(adev, vm);
ee8bcc2333cc9e2 Pelloux-prayer, Pierre-eric 2019-10-23  2813  			prt_fini_n=
eeded =3D false;
ee8bcc2333cc9e2 Pelloux-prayer, Pierre-eric 2019-10-23  2814  		}
ee8bcc2333cc9e2 Pelloux-prayer, Pierre-eric 2019-10-23  2815 =20
ee8bcc2333cc9e2 Pelloux-prayer, Pierre-eric 2019-10-23  2816  		list_del(&m=
apping->list);
ee8bcc2333cc9e2 Pelloux-prayer, Pierre-eric 2019-10-23  2817  		amdgpu_vm_f=
ree_mapping(adev, vm, mapping, NULL);
ee8bcc2333cc9e2 Pelloux-prayer, Pierre-eric 2019-10-23  2818  	}
ee8bcc2333cc9e2 Pelloux-prayer, Pierre-eric 2019-10-23  2819 =20
184a69ca4d4125e Christian K=C3=B6nig             2022-03-15  2820  	amdgpu_=
vm_pt_free_root(adev, vm);
b65709a92156b85 Christian K=C3=B6nig             2019-07-17  2821  	amdgpu_=
bo_unreserve(root);
b65709a92156b85 Christian K=C3=B6nig             2019-07-17  2822  	amdgpu_=
bo_unref(&root);
391629bdfcb9014 Nirmoy Das                  2021-06-15  2823  	WARN_ON(vm->=
root.bo);
b65709a92156b85 Christian K=C3=B6nig             2019-07-17  2824 =20
55bf196f60dfc89 Christian K=C3=B6nig             2023-04-18  2825  	amdgpu_=
vm_fini_entities(vm);
2bd9ccfa75e96ba Christian K=C3=B6nig             2016-02-01  2826 =20
f808c13fd373894 Davidlohr Bueso             2017-09-08  2827  	if (!RB_EMPT=
Y_ROOT(&vm->va.rb_root)) {
d38ceaf99ed015f Alex Deucher                2015-04-20  2828  		dev_err(ade=
v->dev, "still active bo inside vm\n");
d38ceaf99ed015f Alex Deucher                2015-04-20  2829  	}
f808c13fd373894 Davidlohr Bueso             2017-09-08 @2830  	rbtree_posto=
rder_for_each_entry_safe(mapping, tmp,
f808c13fd373894 Davidlohr Bueso             2017-09-08  2831  					     &vm=
->va.rb_root, rb) {
0af5c656fdb797f Christian K=C3=B6nig             2018-10-18  2832  		/* Don=
't remove the mapping here, we don't want to trigger a
0af5c656fdb797f Christian K=C3=B6nig             2018-10-18  2833  		 * reb=
alance and the tree is about to be destroyed anyway.
0af5c656fdb797f Christian K=C3=B6nig             2018-10-18  2834  		 */
d38ceaf99ed015f Alex Deucher                2015-04-20  2835  		list_del(&m=
apping->list);
d38ceaf99ed015f Alex Deucher                2015-04-20  2836  		kfree(mappi=
ng);
d38ceaf99ed015f Alex Deucher                2015-04-20  2837  	}
d38ceaf99ed015f Alex Deucher                2015-04-20  2838 =20
d5884513a31df07 Christian K=C3=B6nig             2017-09-08  2839  	dma_fen=
ce_put(vm->last_update);
80e709ee6ecc9eb Chong Li                    2023-06-07  2840 =20
80e709ee6ecc9eb Chong Li                    2023-06-07  2841  	for (i =3D 0=
; i < AMDGPU_MAX_VMHUBS; i++) {
90e09ea4cfd4aaa Christian K=C3=B6nig             2025-09-19  2842  		amdgpu=
_vmid_free_reserved(adev, vm, i);
80e709ee6ecc9eb Chong Li                    2023-06-07  2843  	}
80e709ee6ecc9eb Chong Li                    2023-06-07  2844 =20
4c44f89c5daee95 Thomas Hellstr=C3=B6m            2024-07-05  2845  	ttm_lru=
_bulk_move_fini(&adev->mman.bdev, &vm->lru_bulk_move);
74ef9527bd87ead Yunxiang Li                 2024-12-19  2846 =20
74ef9527bd87ead Yunxiang Li                 2024-12-19  2847  	if (!amdgpu_=
vm_stats_is_zero(vm)) {
74ef9527bd87ead Yunxiang Li                 2024-12-19  2848  		struct amdg=
pu_task_info *ti =3D vm->task_info;
74ef9527bd87ead Yunxiang Li                 2024-12-19  2849 =20
74ef9527bd87ead Yunxiang Li                 2024-12-19  2850  		dev_warn(ad=
ev->dev,
74ef9527bd87ead Yunxiang Li                 2024-12-19  2851  			 "VM memor=
y stats for proc %s(%d) task %s(%d) is non-zero when fini\n",
35dc4ce200623fe Andr=C3=A9 Almeida               2025-06-17  2852  			 ti->=
process_name, ti->task.pid, ti->task.comm, ti->tgid);
74ef9527bd87ead Yunxiang Li                 2024-12-19  2853  	}
74ef9527bd87ead Yunxiang Li                 2024-12-19  2854 =20
74ef9527bd87ead Yunxiang Li                 2024-12-19  2855  	amdgpu_vm_pu=
t_task_info(vm->task_info);
d38ceaf99ed015f Alex Deucher                2015-04-20  2856  }
ea89f8c9e8ba8a7 Christian K=C3=B6nig             2015-11-15  2857 =20

:::::: The code at line 2830 was first introduced by commit
:::::: f808c13fd3738948e10196496959871130612b61 lib/interval_tree: fast ove=
rlap detection

:::::: TO: Davidlohr Bueso <dave@stgolabs.net>
:::::: CC: Linus Torvalds <torvalds@linux-foundation.org>

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

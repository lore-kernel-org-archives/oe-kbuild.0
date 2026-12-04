Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796362622;
	b=MKn7xF7NRETlQILKfoeN1U4yGkDsvnDjbmlwdjtA7rvlzuURVZa/Fs1R3KKCWLEn21Hr
	 R7O2sKjPkkOgblxtmhnn4UHR6fDdWvG8EajuA0xklNGGOY3baiEDSpVMEAmK/9lHO90CE
	 pYaNvOo2fW/1vRF65xFVJR7H1L9sMeAyFYveZMgplWbmhs40RBhBOKPDUOXQi7eAkJxgz
	 gsHEdszdSA3Je0W1ZPRZlsMulbd19xgpeLUO7QH+yirSKgbGuSf6mfBlkRicZv6SLqu2h
	 GgEhLPSc9+cV1s3goW7NkmTsBEsYWtn1bDNO0/cgCwBriLaCMzaE46nuOPHZwWOBC+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796362622;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=xsTwJd5uU5lu4/EiQ2M7Qs7fBArs+wR23Kj10f/drK8=;
	b=cyug1XnPdGLrPqrJryj/p/zRRzRDHgZfc2hzZktWh8JxTelQgesBcwccbQr5lDQ6Kg56
	 f/UZokCF+FHKKaIHb+0ZVVrdqRtf57nCxrv0K3cyF+BIVlXLC+8m7CYFeknyIdyWO6hRW
	 PwIGffMnOAJhBn274jHp2KT+uRCgDTH/SZB1hxcraBzQjywjBG4HsMJHvS89NPVVPWFTj
	 KWSrgUvDPH5qwmljoA2/tEcdi8uGTo5WKAMOuiT1PaJcr6A1x+LCxRkpvGNa7DNFFEF+C
	 7ZV+cQWOh7MARHgGKce/7nQeO65E1pXfoYg91Cemr7TrY9lMOaQmJ4EaCtvG6AcefXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vyHZ0dGE;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2801F606A32C
	for <oe-kbuild@lists.linux.dev>; Fri,  4 Dec 2026 05:37:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2801F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vyHZ0dGE
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4a357b1c649so268457f8f.3
        for <oe-kbuild@lists.linux.dev>; Thu, 03 Dec 2026 21:37:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796362620; x=1796967420; darn=lists.linux.dev;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xsTwJd5uU5lu4/EiQ2M7Qs7fBArs+wR23Kj10f/drK8=;
        b=vyHZ0dGEPRmx52I3dnzvVL3iSWSqYso5ReS7Vkl/GGkrW4Gdra9N1zfixkmsc1Cp0R
         UGa4zM9fX4ylPEdKZQlpAeXXbZzTYiHwllDIXYCyZh+zS5Ttr4oLal1e2ZmoshI5BJsM
         56M5ULpScRQmbh4yaFxSO+uZ2FlC5hGoABMmEO4fcjNaGOaULFAJZjlFK2nzptKxVd4K
         m46XAashPGJYGVQpE0QUGBno0plZPK45iQUspKnEyuPJMMFY5u10s3bYITQIDN2xBDpS
         TCweyWDyNxW+lqvkLctynBg1ZCqvJnII359OzIFImUyKkWKB/gLHCN59dafG9BQIHmNw
         G/1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796362620; x=1796967420;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xsTwJd5uU5lu4/EiQ2M7Qs7fBArs+wR23Kj10f/drK8=;
        b=havYv8439I1POaFOxKhijHOjruhPDryg/VmFiFxk7HNu9K4gQ4lNssl7sNtkbyiwE2
         pvLSw6DCeX6sb6S36c0uWlNXS/8L1x679wjKtTEXiMu//4rhOq4ND+MIwNGvpLvB5BtB
         wu+MoN2NjAXuXzQ/TAjGo+c3w6l7I2S1++ymHDtxJzI0sMtIa80FS+LJVBsnMyPnV8Ib
         pJIjtM/F3fdGTC5alNh6zqxwsNRyTP+iII26BTXl4nMyaF+4NhgJ2pCIXWd++P6Aejo8
         l/Zp+UvcDs0Sq+IQsvUqJYLI5rA5vm+3gGwxCTD8UGdR5XhNa1zn0rGVd5KbajiwphQr
         ZvlA==
X-Gm-Message-State: APuU4Z8hugDHAi1D3O/dEt/u/YUVdYBMQ05lS1ADSuIP3hKNj7IMUAKl
	cin3dfCdcBKZ+ZFytT4PZxUTHstN65Nmnml9/TwLNneUHKwRybgRskOgDHVQN7PW5F9wjH5F
X-Gm-Gg: AZFdTZcRjhpMGlOzwVnJTjGevkD3djGlkbLOL32n/tSn1mwcbR+fzFxNhIAvAamAgXa
	sw4VLJ3AiTXuOkRk0fs9GdV4O6hBtqILLdi4UiNUxRiYjR1y6BHD2r9iVmJjz+MpTKB3qc8xI7j
	LkqBjL67lmmUmkjxyVgwTcGHURR5CWNNmmS4r71YbOKXGJTb56nV5C/AdKKzLQLN9x1OCrVFXzr
	klpR7Uz2/6dn5bUEyJoQ68sm+aEc1c3Lt3mi9t8yCmlwFrFGkaCHt19QqMCofaV16xhUlDGokrC
	O9wU9LzhvHZ6YiEhd+kjG0v2DG0qeDWyIZf3PWrIDQoaPeDgEIYPO7bO2xOkoMORWoGROKsU2Mh
	qLMTBMK1NZbn4qOKn/CF+T7v/H7C6ggnHDOkNseB20s47GzB9GeA5MZkXnWnux+3oUC/m+ff66n
	RZmvOmWL015/hoBCVILAKoFdQcy4/wUnIRlTQ9TprqW6lBkI4HH2tkYhz1JBS+QL+cMud1plsMv
	gWOxvPYcOJ8wYZzNja/jvOORIYRYauqEMFVP1ctBL3LiTW0/mLCRgpHJPQqf+qwXodNIC6uAmeV
	CMQam0RDRROvaD2u0U1J+S1YiAPpE24+2VrgHhfoP7TTI/V5w1kWQDUsl8VRy4rq0x3IctoDEMI
	Yo0siLwYV+1iWxouynKpipp2YLZM5X+nLymiksMXdfdei3z+6VRpWrFqXB0LEPhg5cA==
X-Received: by 2002:a05:600c:4f84:b0:49f:ce78:356d with SMTP id 5b1f17b1804b1-4bbeb8f719amr13567205e9.30.1796362620388;
        Thu, 03 Dec 2026 21:37:00 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172e41d76sm3210045f8f.23.2026.12.03.21.36.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 21:36:59 -0800 (PST)
Date: Fri, 4 Dec 2026 08:36:56 +0300
From: Dan Carpenter <error27@gmail.com>
To: oe-kbuild@lists.linux.dev, Kunwu Chan <kunwu.chan@gmail.com>
Cc: lkp@intel.com, oe-kbuild-all@lists.linux.dev,
	"Paul E. McKenney" <paulmck@kernel.org>
Subject: [paulmckrcu:dev 25/45] kernel/rcu/srcutree.c:1032 __srcu_gp_end()
 warn: mixing irqsave and irq
Message-ID: <20261204044744.g723gsTX-lkp@intel.com>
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
Message-ID: <20261204053656.lYMGEKn9ePzZqi27Lcakh52CX05aF_KHMWTrFDrmbx4@z>

tree:   https://github.com/paulmckrcu/linux dev
head:   bd3077e798e3587ef9aa91c6d8122ca2f0e08064
commit: 27d78ee5235ad852ea1dd497ba01b5884d76d405 [25/45] srcu: Move callback mutex acquisition to the GP end wrapper
config: s390-randconfig-2200-20261204 (https://download.01.org/0day-ci/archive/20261204/20261204044744.g723gsTX-lkp@intel.com/config)
compiler: s390-linux-gcc (GCC) 8.5.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261204044744.g723gsTX-lkp@intel.com/

smatch warnings:
kernel/rcu/srcutree.c:1032 __srcu_gp_end() warn: mixing irqsave and irq

vim +1032 kernel/rcu/srcutree.c

27d78ee5235ad8 Kunwu Chan       2026-12-02   986  static void __srcu_gp_end(struct srcu_struct *ssp, bool is_atomic)
da915ad5cf25b5 Paul E. McKenney 2017-04-05   987  {
4f2bfd9494a072 Neeraj Upadhyay  2022-07-01   988  	unsigned long cbdelay = 1;
da915ad5cf25b5 Paul E. McKenney 2017-04-05   989  	bool cbs;
8ddbd8832d2546 Ildar Ismagilov  2018-01-31   990  	bool last_lvl;
c350c008297643 Paul E. McKenney 2017-05-03   991  	int cpu;
13fbbaefb0ac4e Kunwu Chan       2026-09-14   992  	unsigned long flags;
da915ad5cf25b5 Paul E. McKenney 2017-04-05   993  	unsigned long gpseq;
da915ad5cf25b5 Paul E. McKenney 2017-04-05   994  	int idx;
c7e88067c1ae89 Paul E. McKenney 2017-04-18   995  	unsigned long mask;
c350c008297643 Paul E. McKenney 2017-05-03   996  	struct srcu_data *sdp;
cbdc98e93efa7b Paul E. McKenney 2022-01-26   997  	unsigned long sgsne;
da915ad5cf25b5 Paul E. McKenney 2017-04-05   998  	struct srcu_node *snp;
e2f638365dd628 Paul E. McKenney 2022-01-24   999  	int ss_state;
6c366522e10f2b Paul E. McKenney 2023-03-18  1000  	struct srcu_usage *sup = ssp->srcu_sup;
da915ad5cf25b5 Paul E. McKenney 2017-04-05  1001  
27d78ee5235ad8 Kunwu Chan       2026-12-02  1002  	if (!is_atomic) {
27d78ee5235ad8 Kunwu Chan       2026-12-02  1003  		lockdep_assert_held(&sup->srcu_gp_mutex);
27d78ee5235ad8 Kunwu Chan       2026-12-02  1004  		lockdep_assert_held(&sup->srcu_cb_mutex);
27d78ee5235ad8 Kunwu Chan       2026-12-02  1005  	}
da915ad5cf25b5 Paul E. McKenney 2017-04-05  1006  
da915ad5cf25b5 Paul E. McKenney 2017-04-05  1007  	/* End the current grace period. */
13fbbaefb0ac4e Kunwu Chan       2026-09-14  1008  	raw_spin_lock_irqsave_rcu_node(sup, flags);

irqsave here

6c366522e10f2b Paul E. McKenney 2023-03-18  1009  	idx = rcu_seq_state(sup->srcu_gp_seq);
da915ad5cf25b5 Paul E. McKenney 2017-04-05  1010  	WARN_ON_ONCE(idx != SRCU_STATE_SCAN2);
e3d67186776286 Paul E. McKenney 2024-10-15  1011  	if (srcu_gp_is_expedited(ssp))
4f2bfd9494a072 Neeraj Upadhyay  2022-07-01  1012  		cbdelay = 0;
4f2bfd9494a072 Neeraj Upadhyay  2022-07-01  1013  
6c366522e10f2b Paul E. McKenney 2023-03-18  1014  	WRITE_ONCE(sup->srcu_last_gp_end, ktime_get_mono_fast_ns());
6c366522e10f2b Paul E. McKenney 2023-03-18  1015  	rcu_seq_end(&sup->srcu_gp_seq);
6c366522e10f2b Paul E. McKenney 2023-03-18  1016  	gpseq = rcu_seq_current(&sup->srcu_gp_seq);
6c366522e10f2b Paul E. McKenney 2023-03-18  1017  	if (ULONG_CMP_LT(sup->srcu_gp_seq_needed_exp, gpseq))
6c366522e10f2b Paul E. McKenney 2023-03-18  1018  		WRITE_ONCE(sup->srcu_gp_seq_needed_exp, gpseq);
13fbbaefb0ac4e Kunwu Chan       2026-09-14  1019  	raw_spin_unlock_irqrestore_rcu_node(sup, flags);
60df507b60919b Paul E. McKenney 2026-08-18  1020  	if (!is_atomic)
6c366522e10f2b Paul E. McKenney 2023-03-18  1021  		mutex_unlock(&sup->srcu_gp_mutex);
da915ad5cf25b5 Paul E. McKenney 2017-04-05  1022  	/* A new grace period can start at this point.  But only one. */
da915ad5cf25b5 Paul E. McKenney 2017-04-05  1023  
da915ad5cf25b5 Paul E. McKenney 2017-04-05  1024  	/* Initiate callback invocation as needed. */
6c366522e10f2b Paul E. McKenney 2023-03-18  1025  	ss_state = smp_load_acquire(&sup->srcu_size_state);
41f899f18d0e1f Kunwu Chan       2026-09-07  1026  	if (!is_atomic && ss_state < SRCU_SIZE_WAIT_BARRIER) {
7f24626d6dd844 Pingfan Liu      2022-10-31  1027  		srcu_schedule_cbs_sdp(per_cpu_ptr(ssp->sda, get_boot_cpu_id()),
7f24626d6dd844 Pingfan Liu      2022-10-31  1028  					cbdelay);
41f899f18d0e1f Kunwu Chan       2026-09-07  1029  	} else if (!is_atomic) {
da915ad5cf25b5 Paul E. McKenney 2017-04-05  1030  		idx = rcu_seq_ctr(gpseq) % ARRAY_SIZE(snp->srcu_have_cbs);
aacb5d91ab1bfb Paul E. McKenney 2018-10-28  1031  		srcu_for_each_node_breadth_first(ssp, snp) {
175b45ed343a9c Paul E. McKenney 2026-03-14 @1032  			raw_spin_lock_irq_rcu_node(snp);
da915ad5cf25b5 Paul E. McKenney 2017-04-05  1033  			cbs = false;
6c366522e10f2b Paul E. McKenney 2023-03-18  1034  			last_lvl = snp >= sup->level[rcu_num_lvls - 1];
8ddbd8832d2546 Ildar Ismagilov  2018-01-31  1035  			if (last_lvl)
c69a00a12e26cf Paul E. McKenney 2022-01-25  1036  				cbs = ss_state < SRCU_SIZE_BIG || snp->srcu_have_cbs[idx] == gpseq;
da915ad5cf25b5 Paul E. McKenney 2017-04-05  1037  			snp->srcu_have_cbs[idx] = gpseq;
da915ad5cf25b5 Paul E. McKenney 2017-04-05  1038  			rcu_seq_set_state(&snp->srcu_have_cbs[idx], 1);
cbdc98e93efa7b Paul E. McKenney 2022-01-26  1039  			sgsne = snp->srcu_gp_seq_needed_exp;
cbdc98e93efa7b Paul E. McKenney 2022-01-26  1040  			if (srcu_invl_snp_seq(sgsne) || ULONG_CMP_LT(sgsne, gpseq))
7ff8b4502bc0f5 Paul E. McKenney 2019-12-22  1041  				WRITE_ONCE(snp->srcu_gp_seq_needed_exp, gpseq);
c69a00a12e26cf Paul E. McKenney 2022-01-25  1042  			if (ss_state < SRCU_SIZE_BIG)
c69a00a12e26cf Paul E. McKenney 2022-01-25  1043  				mask = ~0;
c69a00a12e26cf Paul E. McKenney 2022-01-25  1044  			else
c7e88067c1ae89 Paul E. McKenney 2017-04-18  1045  				mask = snp->srcu_data_have_cbs[idx];
c7e88067c1ae89 Paul E. McKenney 2017-04-18  1046  			snp->srcu_data_have_cbs[idx] = 0;
175b45ed343a9c Paul E. McKenney 2026-03-14  1047  			raw_spin_unlock_irq_rcu_node(snp);

Enabled unconditionally here.  Should this be irqrestore or should
the other callers change?

a3883df3935e10 Paul E. McKenney 2017-05-09  1048  			if (cbs)
aacb5d91ab1bfb Paul E. McKenney 2018-10-28  1049  				srcu_schedule_cbs_snp(ssp, snp, mask, cbdelay);
994f706872e6ce Paul E. McKenney 2022-01-24  1050  		}
994f706872e6ce Paul E. McKenney 2022-01-24  1051  	}
c350c008297643 Paul E. McKenney 2017-05-03  1052  
c350c008297643 Paul E. McKenney 2017-05-03  1053  	/* Occasionally prevent srcu_data counter wrap. */
994f706872e6ce Paul E. McKenney 2022-01-24  1054  	if (!(gpseq & counter_wrap_check))
994f706872e6ce Paul E. McKenney 2022-01-24  1055  		for_each_possible_cpu(cpu) {
aacb5d91ab1bfb Paul E. McKenney 2018-10-28  1056  			sdp = per_cpu_ptr(ssp->sda, cpu);
13fbbaefb0ac4e Kunwu Chan       2026-09-14  1057  			raw_spin_lock_irqsave_rcu_node(sdp, flags);
994f706872e6ce Paul E. McKenney 2022-01-24  1058  			if (ULONG_CMP_GE(gpseq, sdp->srcu_gp_seq_needed + 100))
c350c008297643 Paul E. McKenney 2017-05-03  1059  				sdp->srcu_gp_seq_needed = gpseq;
994f706872e6ce Paul E. McKenney 2022-01-24  1060  			if (ULONG_CMP_GE(gpseq, sdp->srcu_gp_seq_needed_exp + 100))
a35d13ec368661 Ildar Ismagilov  2018-01-31  1061  				sdp->srcu_gp_seq_needed_exp = gpseq;
13fbbaefb0ac4e Kunwu Chan       2026-09-14  1062  			raw_spin_unlock_irqrestore_rcu_node(sdp, flags);
c350c008297643 Paul E. McKenney 2017-05-03  1063  		}
da915ad5cf25b5 Paul E. McKenney 2017-04-05  1064  
da915ad5cf25b5 Paul E. McKenney 2017-04-05  1065  	/* Callback initiation done, allow grace periods after next. */
60df507b60919b Paul E. McKenney 2026-08-18  1066  	if (!is_atomic)
6c366522e10f2b Paul E. McKenney 2023-03-18  1067  		mutex_unlock(&sup->srcu_cb_mutex);
da915ad5cf25b5 Paul E. McKenney 2017-04-05  1068  
da915ad5cf25b5 Paul E. McKenney 2017-04-05  1069  	/* Start a new grace period if needed. */
13fbbaefb0ac4e Kunwu Chan       2026-09-14  1070  	raw_spin_lock_irqsave_rcu_node(sup, flags);
6c366522e10f2b Paul E. McKenney 2023-03-18  1071  	gpseq = rcu_seq_current(&sup->srcu_gp_seq);
da915ad5cf25b5 Paul E. McKenney 2017-04-05  1072  	if (!rcu_seq_state(gpseq) &&
6c366522e10f2b Paul E. McKenney 2023-03-18  1073  	    ULONG_CMP_LT(gpseq, sup->srcu_gp_seq_needed)) {
60df507b60919b Paul E. McKenney 2026-08-18  1074  		WARN_ON_ONCE(ssp->srcu_reader_flavor & SRCU_READ_FLAVOR_ATOMIC);
aacb5d91ab1bfb Paul E. McKenney 2018-10-28  1075  		srcu_gp_start(ssp);
13fbbaefb0ac4e Kunwu Chan       2026-09-14  1076  		raw_spin_unlock_irqrestore_rcu_node(sup, flags);
aacb5d91ab1bfb Paul E. McKenney 2018-10-28  1077  		srcu_reschedule(ssp, 0);
da915ad5cf25b5 Paul E. McKenney 2017-04-05  1078  	} else {
13fbbaefb0ac4e Kunwu Chan       2026-09-14  1079  		raw_spin_unlock_irqrestore_rcu_node(sup, flags);
da915ad5cf25b5 Paul E. McKenney 2017-04-05  1080  	}
e2f638365dd628 Paul E. McKenney 2022-01-24  1081  
378ee30c813edf Kunwu Chan       2026-09-11  1082  	/* Transition to big if needed, but never for atomic SRCU. */
378ee30c813edf Kunwu Chan       2026-09-11  1083  	if (ssp->srcu_reader_flavor == SRCU_READ_FLAVOR_ATOMIC && ss_state != SRCU_SIZE_SMALL) {
378ee30c813edf Kunwu Chan       2026-09-11  1084  		WARN_ON_ONCE(1);
378ee30c813edf Kunwu Chan       2026-09-11  1085  	} else if (ss_state != SRCU_SIZE_SMALL && ss_state != SRCU_SIZE_BIG) {
e2f638365dd628 Paul E. McKenney 2022-01-24  1086  		if (ss_state == SRCU_SIZE_ALLOC)
c69a00a12e26cf Paul E. McKenney 2022-01-25  1087  			init_srcu_struct_nodes(ssp, GFP_KERNEL);
e2f638365dd628 Paul E. McKenney 2022-01-24  1088  		else
6c366522e10f2b Paul E. McKenney 2023-03-18  1089  			smp_store_release(&sup->srcu_size_state, ss_state + 1);
e2f638365dd628 Paul E. McKenney 2022-01-24  1090  	}
da915ad5cf25b5 Paul E. McKenney 2017-04-05  1091  }

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki


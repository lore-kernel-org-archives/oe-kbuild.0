Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798826895;
	b=mRAX3/ImXz2msHprHvW2vBhNmXTGzc8Qwi/j/eIvSun9cZrDGF09aEZrzqmfCUSHG+bP
	 qZkQuo7qqnXBEZdz2q1vWu622OgGEwB/hF2GgnwJYSp8KHUsirKtOItPpz/IMrFMnnrSA
	 WM67xiZKLQc8VEispQu0Agdk4jG850DqIlod5wSNfwTaDXiNOTBb0EyNqfuZS1tCnep3O
	 TcKuhh8JTCtMoX9m2eHiNXtwnCZY39O67gEXntw9d+v+3GTMX6j9JKEH4MqMgwf9k+D5z
	 LUL3rYERskAZ+lkML0NPPgi1XeTUJTfNaO5KJG6nMsU+roxggvK4GmAZPdtjLNVm7Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798826895;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=xI9rShIBIPU+59xffva9aH7VP9/mXi8VkDds8vtDYzE=;
	b=BCUAcDMxrDBbrpQNDJfNS93lBtqrAWghdTk1NSIOUNB/GlU5LGZIyrVj+vFa5HPsszdu
	 74WL6NDD7r+VTC6JzVmP8A6jrvAAno8zoBwU7hwbkF8LrevajMDfX8Wq2tojLNbHkLbYk
	 f8l4HMuxQr/VVPNK7OVOtlTguLdiZstpI9ZtsO1XZoeR9qlGcEEk20VuSfoctmFiOqGYd
	 49l6JJ83PFu50K0oqnxqHmXH0algSSOu/412U15Zf8riGlbkmDoXsxck7jDvfPd5xU5g/
	 A5VjBgGzO/q3aMFm/Xmu2bb7SRZMJhhtxqnrz94iv/qsahTOEj+2MSl+FJy56bPdP1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XiPs6TlB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E545606A31F;
	Fri,  1 Jan 2027 18:08:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XiPs6TlB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 873ED1F000C4;
	Fri,  1 Jan 2027 18:08:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798826894;
	bh=xI9rShIBIPU+59xffva9aH7VP9/mXi8VkDds8vtDYzE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XiPs6TlBt7mVbVRuAF5LShGiCjRlG9aZYWCn7WIKb65l6RaOxXXYlnDMXUW9Ljpyo
	 dpSoq05Zpvq6RaIJ5Xv3omV+oVSLVWkZkUrddG8rvfQOh/V4uB66X7GzE7d9Z+6fpG
	 9FJDfJZcKEJn9rq68trcZdQh1m5ziRG6YgPfSR9545xORJ9HJN8NJwYaYgpPw7fAR3
	 Z0KdJm5JdT3Y93ZgvSlqdF23Pm2hnDXDCjgCj3K1VX+hAmk9Zmm1RYdYO0Y9JE/txk
	 2ecsVHJHY2E406QIHwee8fIfIgEvMJ8qfNeJ+woGV8DS0uTB4AY52oHcLxhyyC+Bg9
	 MbpEyQMxIBGmg==
From: SJ Park <sj@kernel.org>
To: Dan Carpenter <error27@gmail.com>
Cc: SJ Park <sj@kernel.org>,
	oe-kbuild@lists.linux.dev,
	lkp@intel.com,
	oe-kbuild-all@lists.linux.dev,
	damon@lists.linux.dev
Subject: Re: [sj:damon-hack 230/249] mm/damon/sysfs.c:3262 damon_report_disable_cpu_cycle_sampling() warn: inconsistent returns 'global &damon_report_cpu_cycle_lock'.
Date: Fri,  1 Jan 2027 10:08:01 -0800
Message-ID: <20270101180802.65303-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20270101105920.GTikF40_ULS0llpAajd6eHgF8rb1qUb7Q4ZBncWEbzs@z>
References: 
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hello Dan,

On Fri, 1 Jan 2027 13:59:20 +0300 Dan Carpenter <error27@gmail.com> wrote:

> tree:   https://git.kernel.org/pub/scm/linux/kernel/git/sj/linux.git damon-hack
> head:   8f058a6810c28c0cfc08054f93ce4ba8691e60ba
> commit: 75fb6ebcfb39a7c1f21b7e7cb3b542c201ffc500 [230/249] mm/damon: move perf event handling from core to sysfs
> config: hexagon-randconfig-2200-20270101 (https://download.01.org/0day-ci/archive/20270101/20270101114737.mePkopcS-lkp@intel.com/config)
> compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
> smatch: v0.5.0-9187-g5189e3fb
> 
> If you fix the issue in a separate patch/commit (i.e. not just a new version of
> the same patch/commit), kindly add following tags
> | Reported-by: kernel test robot <lkp@intel.com>
> | Reported-by: Dan Carpenter <error27@gmail.com>
> | Closes: https://lore.kernel.org/r/20270101114737.mePkopcS-lkp@intel.com/
> 
> smatch warnings:
> mm/damon/sysfs.c:3262 damon_report_disable_cpu_cycle_sampling() warn: inconsistent returns 'global &damon_report_cpu_cycle_lock'.
> 
> vim +3262 mm/damon/sysfs.c
> 
> 75fb6ebcfb39a7c SJ Park 2026-12-27  3246  static __maybe_unused void damon_report_disable_cpu_cycle_sampling(void)
> 75fb6ebcfb39a7c SJ Park 2026-12-27  3247  {
> 75fb6ebcfb39a7c SJ Park 2026-12-27  3248  	struct perf_event *event;
> 75fb6ebcfb39a7c SJ Park 2026-12-27  3249  	unsigned int i;
> 75fb6ebcfb39a7c SJ Park 2026-12-27  3250  
> 75fb6ebcfb39a7c SJ Park 2026-12-27  3251  	mutex_lock(&damon_report_cpu_cycle_lock);
> 75fb6ebcfb39a7c SJ Park 2026-12-27  3252  	if (!damon_report_nr_cpu_cycle_perf_events)
> 75fb6ebcfb39a7c SJ Park 2026-12-27  3253  		return;
> 
> unlock before returning?

Thank you for reporting, I will do unlock before the return.


Thanks,
SJ

[...]

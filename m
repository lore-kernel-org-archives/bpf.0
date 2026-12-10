Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796876501;
	b=VaaaYkWE0eX0X1Z2EarMAjYHUuV/sdvtVGOSeO1eFPchmIyGbWboPY26RD1L0IiNFGoX
	 Voc+aLxaJ6z3hanh14Cmk4Q3bp+ehq8aM1QV7cRkm5Fff1zUnCEuLDD1d7RaV7KWny6JF
	 3iM+TlVcU4zFbEqZuvmfhJi2DMDseXEJwQTKLJmoWjJPbAIC00TvJX9Zs1WBvnwi0Qjgg
	 7jpRCq/3QoSgK9m00MKtUtV3GrYH6twRZvlpghobtbTnAx1SW1NE7XdtC+7LRZ4wzwpL0
	 7D/GF/+oc9zRj/cqIHVlBxuKHE2TxshSkJUD1jw7KtuwL1eH6KKJWLc6DFk6uCNh1LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796876501;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=m2xRVZL1UOqHI01/eIPRHm87qsePmKfnYS/VPaPGi5I=;
	b=ZcAP2uvOOYCgvDYI/8W8pTueaqSgapEr5q7JmA2BfW8JSpgJdT28IhZAtOWcCCir107+
	 Ewz87RNK6bIb9KOo9+7SgY+a/q03McNJ2Y0wTVzxgaNyjIe2viHbRkQV2ev+AoC4gASyn
	 6gya85VlcAvdQOvv5oaFEtw79yOYC/4p1g7gyMpfERjOOVfs5Hf2qQBpdIjSPYX1BbXQJ
	 Xx6gSqtiPDmMDdDYJzKox5WLaZ/ufCTFX84g9t8BO3V12KiUANeXpKZe5X4MoaA+u5MAF
	 N3cYXplUhFZbBwv9TgS9gyZHoijf6M2+Or5Q1UwRFVPsc0D2sWz50modUXB2VUQMkUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P9OZqPRd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8BE0606A31A
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 04:21:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P9OZqPRd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B4F11F00936;
	Thu, 10 Dec 2026 04:21:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796876501;
	bh=m2xRVZL1UOqHI01/eIPRHm87qsePmKfnYS/VPaPGi5I=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=P9OZqPRdel/wJiMM6/1y4cEojzIQJvHPl/Vh2Fj62uZvtk2BKtnF2R9eQb2NWTQSp
	 dTioisEFv32yr9KEOgPMrP7mhT5Q588WhaByI6EKoreJgGRz+CWXepxx0XERHPH08z
	 L3Ml3vzHRYQlmBoefIGQHUhco3zyHU10UF9POC7x222Vb0kO1mjUByLc1tX1HpTKeM
	 J6zj9LbgYZ31un0dmBG+v76bC0fj32C0ikEfXjsfHQCVdJ9ccq/s678jG/3Ij07q2X
	 ZRhOOoutn50oisqZP6FK+k3Hhi8Y8G5ZMN9DWvgsyEDmMe6BLs357lXHh+T1P1Cwio
	 NbOTBVvFhXZuA==
Content-Type: multipart/mixed; boundary="===============5122579474547177994=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <ec094801e44a16f2c3ce016a45c159a86715d1c675d585fb53963d9e048fbf5a@mail.kernel.org>
In-Reply-To: <20261210034842.2983439-2-sanghyun.park.cnu@gmail.com>
References: <20261210034842.2983439-2-sanghyun.park.cnu@gmail.com>
Subject: Re: [PATCH bpf-next v2] bpf: Do not trust arguments of post-callback tracepoints
From: bot+bpf-ci@kernel.org
To: sanghyun.park.cnu@gmail.com,ast@kernel.org,daniel@iogearbox.net,bpf@vger.kernel.org
Cc: sanghyun.park.cnu@gmail.com,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,davem@davemloft.net,cong.wang@bytedance.com,qitao.xu@bytedance.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Thu, 10 Dec 2026 04:21:41 +0000 (UTC)

--===============5122579474547177994==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Do not trust arguments of post-callback tracepoints

TL;DR: Possibly incomplete fix: sched_kthread_work_execute_end is not marked
untrusted, so a tp_btf program may still do a plain load from freed memory
after the callback frees the work.

> diff --git a/kernel/bpf/btf.c b/kernel/bpf/btf.c
> index 3597ba1b5594..12d03ad13de4 100644
> --- a/kernel/bpf/btf.c
> +++ b/kernel/bpf/btf.c
> @@ -7501,6 +7501,12 @@ static const struct bpf_raw_tp_null_args raw_tp_null_args[] = {
>  	{ "neigh_update", 0x10 },
>  	/* snd_firewire_lib */
>  	{ "amdtp_packet", 0x100 },
> +	/* These fire after a callback that can free the argument */
> +	{ "qdisc_enqueue", 0x400 },
> +	{ "net_dev_xmit", 0x4 },
> +	{ "workqueue_execute_end", 0x4 },
> +	{ "timer_expire_exit", 0x4 },
> +	{ "hrtimer_expire_exit", 0x4 },
>  };

Is sched_kthread_work_execute_end missing from this list?

It has the same post-callback pattern as workqueue_execute_end.  In
kthread_worker_fn():

	trace_sched_kthread_work_execute_start(work);
	work->func(work);
	/*
	 * Avoid dereferencing work after this point.  The trace
	 * event only cares about the address.
	 */
	trace_sched_kthread_work_execute_end(work, func);

The prototype is TP_PROTO(struct kthread_work *work, kthread_work_func_t
function), so work is arg0.

In-tree callbacks do free the object containing the work.  For example,
tcpm_pd_rx_handler() in drivers/usb/typec/tcpm/tcpm.c does
container_of(work, struct pd_rx_event, work) and ends with kfree(event).
tcpm_queue_vdm_work() behaves the same way.

Without an entry for it, btf_ctx_access() still types arg0 as
PTR_TO_BTF_ID | PTR_TRUSTED, so bpf_may_fault_on_deref() is false and loads
are not converted to BPF_PROBE_MEM.  Can a tp_btf/sched_kthread_work_execute_end
program that reads work->func or work->worker then perform a plain load from
freed memory?

Would { "sched_kthread_work_execute_end", 0x4 } be needed here as well?  The
commit message lists the work and timer tracepoints but does not mention
kthread work.


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/48468675374
--===============5122579474547177994==--

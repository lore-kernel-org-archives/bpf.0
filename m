Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797411318;
	b=Aiv41T4rdrwq5SjGxBAIbk/of/vH9ii3ZFMZdvgZtuagFKUnMrFluONL+iLG1KFDmCSn
	 VCs/pqWZUSkTXM2GU099I4lRg/0kVrdOBr1i3OfAJkpesGIZ+sag2ikVs5svgOI+5iRgu
	 9Ocs4uQkZxzSF/3QTdwfiR7b0IMRvYG9Iiwn+UkG89KLIW/8sNsadXov+pPupNar9Vc9j
	 m+C8VToumMy3NnS4e8TRQpeoE0xoCychIo5t/ebBI30bpLaeAESbebfmZZTiDo0TWVyDw
	 LFG+Hvum59TeLym3OoYC/nlxua0af18ZzGqiJLNNDRUzjGusQqyG3PeueBNWytGiZ1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411318;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Subject:From:To:Cc:X-Mailer:References:In-Reply-To;
	bh=T1Z46j7rgjf3Vbrckws7oL4mmccH02MJ83ovEZbzlA8=;
	b=tjFDKpb2atZKH8d2qLn5GAeJF55n54gTvurZdxS/5vZZwTZRcRg2535fHs0CA2UQz4id
	 yd+KFU7AoTLk0ZZeDTVc1wUfPqJDARSj3sQyOYhrFXUELs2IUrB64MHxFFEJU1JC21LDe
	 th/jPZKzH85LMGRZxT9X0CEL1bp1Bk5H5zWYzWRDvSPKmL0RERV7hNKiV9OAiy2kHuWK0
	 +GgZdIFlCAqbqTCHk2q6j8lIjrFvpx8yzyQDepNGt2Y6x6IKN66JMjgW61MME2eQKJqiF
	 mY1icMOFgA1UsIbQCh2lfpASoRbXf+9vFEC3xZcvqeahPvXSRq5lCvTpBsG5GrwkLnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LwiBOHBH;
	arc=none smtp.remote-ip=74.125.230.139
Received: from mail-qv2-f11.google.com (mail-qv2-f11.google.com [74.125.230.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80916606A333
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 08:55:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80916606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LwiBOHBH
Received: by mail-qv2-f11.google.com with SMTP id 6a1803df08f44-923f355c8e6so9038616d6.0
        for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 00:55:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797411316; x=1798016116; darn=vger.kernel.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=T1Z46j7rgjf3Vbrckws7oL4mmccH02MJ83ovEZbzlA8=;
        b=LwiBOHBHlQMRwMNwytrdSFJtFK3Nxcq+EIWsvYfmLm+2W0n4yiBySR2Dp5BPPz1k81
         lfv4UubPGzWCIIMF/0wYPWW28KyeMbi21yE+J+rHSoytypcU6hpnQgA0BBjzdelqqiyd
         lr2jVPo2fHrSZFskk/uzUVlo07UxjQqN60OZKXix85WsifR1ZemgE7vjXsg41xWDaov0
         /GmG7EXtwTp4KIRssHbO3p0Q6+dpf0eA1hKfdtwP3sOkW1ZUYgzzzkY0SWeZKt04rggL
         vk9XXQGr1owgacySplZnldpUtI5V1YYKCTXs+Q53O9Uwy6EOgedBFNaafJKAhJ0PN/pU
         sVfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797411316; x=1798016116;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T1Z46j7rgjf3Vbrckws7oL4mmccH02MJ83ovEZbzlA8=;
        b=Z10bO2OzRBqGogRmI2A0H+BMScFLSLOW5he/mquNGdMhvrr/5XqLd7nDYxoQUIt95T
         z3aB9J1xsaaEoi/cdcUzW2fSFTglneduSOtdYe3vcmRbLyPmdxoa/ndlqY0Ip4eRg4xK
         P1AUUD0E4+tPIxwBhboRi13iodutAi4FVp5ryiJ1/S5QP5+d8XfftxFON/D/qui2P4Hs
         57XBbiu/FUqoy9NonSIZK/EebV/r+JnrS+XEpi4QO1Ir1l83tMlCCyFJvgDbSGD8SN6I
         NQ2sH5QBD+g+r4j7e+GRIw6bXMe6FOCf3h93/bUD5CRebVqMtU0lScrtrAvI/xih/qTV
         4GjA==
X-Forwarded-Encrypted: i=1; AL+hErH1ffiNYj3lputXQXFNhhLp+XVNdLotZojB0v9/ElxdzkIuw2UHvtsc8Qz7qgSAv0a8jIA=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+o8JuTtPm6cj4G2fp9LqXmPBkMjQpE8gq3TUuPzNErC+0rEos
	7YMiOQUqmUYE03A26mg3rtFUUnwbfxOP3maow9uoLUkjORAzhc7CbA/j
X-Gm-Gg: AZFdTZctfg1Bv0dh80m14B1XyN2CWofUjrvlF0x180VU+XZdaLrfgZ7Vo/6YyD6LEkg
	aGrxfuBrP5OkNjAsULEGeYc6cK0veo6eO/32CMdBPhAADBMiHMAUeQQ7Q0GB2ST0AR1eZGXVr9H
	DgLFWaWTmSSy3n/gEmK17MG2HrQPVAbXr/YxR0O7Ks9T5qV+vWb2VbUkBVxdQts+dA33cYGNY75
	XUOoFtIz3CcpbEGuJk67WvKPK9QhqqObD1jh5IRi/YFyGTOb2VC0tAbLqB/yFzwnVYYzUr6YBDz
	6Xg5I+av4L13yw1UH1t1vI0X8rjytpmm1z7lffGlfMcQNYxZSBCOiptd/WeOXqqP6Xl/E6c+2Hw
	3v1iyAfsApFtwKEyNGqjZOyAi+MBkmfNFjCgMf27pnuR9FBUS6552rwWzbaMoubIprELhpHitI4
	cat9GpVfJkSTHNjU4VG/g3mVCRxDXHL84YNbaLtJEk/GNW4xXjF7rKJNETfTe8Ve1upPmFW0N19
	5WrjPeO9tJZSBUWeo7iAc/N1cp6QJ7KuquAU7TPiiZJ10PT2TZpjNz1dRfDJjSL1dzdRAdQI+mG
	Hj/hMHamYj8G9akV0kDC06UWky9du53lZ5XUjdTdc7LVBo6z4yqQVLKEnKSXc/1oLXt3EEwM8kP
	figUHe8j2CSTVUDT1j7DyfUuW6YF0VjibLLo6pDoaaG94T7u5Aw7wkNxuZkMAjHvl163yZJl70l
	m01vw=
X-Received: by 2002:a05:620a:414d:b0:94a:96e:82b with SMTP id af79cd13be357-94d485ae24fmr364563385a.51.1797411316400;
        Wed, 16 Dec 2026 00:55:16 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:73::])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d82361c3csm88263285a.39.2026.12.16.00.55.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 00:55:15 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 16 Dec 2026 09:55:14 +0100
Message-Id: <DNM14UH7JKGE.1887S3BQ503S2@gmail.com>
Subject: Re: [PATCH 12/13] bpf: Add the css_proc iterator and drop
 CSS_TASK_ITER_PROCS from css_task
From: "Kumar Kartikeya Dwivedi" <memxor@gmail.com>
To: "Tejun Heo" <tj@kernel.org>, "Johannes Weiner" <hannes@cmpxchg.org>,
 =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>
Cc: <cgroups@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux-mm@kvack.org>, <bpf@vger.kernel.org>,
 <linux-fsdevel@vger.kernel.org>, "Oleg Nesterov" <oleg@redhat.com>, "Zhan
 Xusheng" <zhanxusheng@xiaomi.com>, "Zhan Xusheng"
 <zhanxusheng1024@gmail.com>, "Alexei Starovoitov" <ast@kernel.org>, "Daniel
 Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>,
 "Eduard Zingerman" <eddyz87@gmail.com>, "Chuyi Zhou"
 <zhouchuyi@bytedance.com>
X-Mailer: aerc 0.22.0
References: <20261215205342.1042564-1-tj@kernel.org>
 <20261215205342.1042564-13-tj@kernel.org>
In-Reply-To: <20261215205342.1042564-13-tj@kernel.org>

On Tue Dec 15, 2026 at 9:53 PM CET, Tejun Heo wrote:
> A walk of a css's tasks with CSS_TASK_ITER_PROCS returns the thread group
> leaders in it, and that is how cgroup.procs and the memcg OOM killer list=
ed
> processes. It is wrong for a process which is migrated while its leader i=
s
> exiting. The leader is left behind, so the process is found in the old
> cgroup and not where its threads run.
>
> cgroup now tracks which css_set a process belongs to through its
> signal_struct, and the kernel users walk processes with css_proc_iter.
> CSS_TASK_ITER_PROCS is going away, and the following patch removes it. Th=
e
> css_task BPF iterator takes the flag, has the same problem, and is its la=
st
> user. Keeping it would also mean keeping css_set->dying_tasks, which hold=
s
> exited tasks only so that a walk can find a dead leader with live threads=
.
>
> Add the css_proc open-coded iterator on top of css_proc_iter. It yields t=
he
> signal_struct of each process, as the leader may be gone, and
> bpf_task_from_signal() returns the leader of one if it is still there. Th=
e
> iterator takes css_set_lock like css_task does and is allowed in the same
> program types.
>
> The css_task iterator no longer takes any flags. bpf_for_each() ignores a
> failing constructor, so a loop which passes CSS_TASK_ITER_PROCS would
> silently run zero times if the flag were only rejected at run time. Have =
the
> verifier reject it so that such a program fails to load with a message wh=
ich
> points to css_proc. The selftests are the only users in the tree and are
> converted.
>
> v2: Mark the flags precise so that state pruning can't skip the check.
>
> Signed-off-by: Tejun Heo <tj@kernel.org>
> Tested-by: Zhan Xusheng <zhanxusheng@xiaomi.com>
> Cc: Oleg Nesterov <oleg@redhat.com>
> Cc: Alexei Starovoitov <ast@kernel.org>
> Cc: Daniel Borkmann <daniel@iogearbox.net>
> Cc: Andrii Nakryiko <andrii@kernel.org>
> Cc: Eduard Zingerman <eddyz87@gmail.com>
> Cc: Kumar Kartikeya Dwivedi <memxor@gmail.com>
> Cc: Chuyi Zhou <zhouchuyi@bytedance.com>
> ---
> [...]
>
>  	return func_id =3D=3D special_kfunc_list[KF_bpf_obj_new] ||
> @@ -14884,19 +14895,38 @@ static int process_kf_arg_ptr_to_rbtree_node(st=
ruct bpf_verifier_env *env,
>   * Any sleepable progs are also safe since bpf_check_attach_target() enf=
orce
>   * them can only be attached to some specific hook points.
>   */
> -static bool check_css_task_iter_allowlist(struct bpf_verifier_env *env)
> +static int check_css_task_iter_allowlist(struct bpf_verifier_env *env,
> +					 struct bpf_call_arg_meta *meta)
>  {
>  	enum bpf_prog_type prog_type =3D resolve_prog_type(env->prog);
> +	bool is_task =3D is_bpf_iter_css_task_new_kfunc(meta);
> +	int err;
> +
> +	/* bpf_for_each() ignores a failing constructor, deny the flags here */
> +	if (is_task) {
> +		if (!tnum_equals_const(cur_regs(env)[BPF_REG_3].var_off, 0)) {
> +			verbose(env, "css_task_iter no longer supports CSS_TASK_ITER_PROCS an=
d CSS_TASK_ITER_THREADED, use css_proc_iter\n");
> +			return -EINVAL;
> +		}

I think here additionally, need to check that R3 is a scalar, otherwise
mark_chain_precision() will hit WARNING.

Instead of tnum_equals_const(), we can do:
if (!bpf_register_is_null(&cur_regs(env)[BPF_REG_3])) {

After fixing that, you can add:

Acked-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>

> +		/* the check relied on the value, keep pruning from losing it */
> +		err =3D mark_chain_precision(env, BPF_REG_3);
> +		if (err)
> +			return err;
> +	}
>
> [...]

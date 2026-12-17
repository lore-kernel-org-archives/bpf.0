Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797551609;
	b=O1Z7rYBKGlU+/dzjbx7vDSJPlrX022A2p4RpHgzqFjS0COM+nn/Je3XH5HETOewQYNfC
	 Iq3JYpv0GtkWvhWAHvnHQgossGr3LsiEbQuydw07jPZhVi161LPDyBzLX9GemOMVs0BI2
	 IN+UvCRrR54URwaM675Hx38mS3dhLx4oO6NmQuKDfLrHU1NVvTAtxlt2INJYGXcjC29f8
	 QzF2A2cbZixpc3GPoykEU2AsW5P5dQiuo99BLH0qWS2V0EY0E2Z5MUwNQ4RxTdtsWSZOL
	 PhZrEBod5XO0LFQr4nOFApDtURlyZAPoet/SBfotD02mWEnm4MkfNJ0flEmyTCcx04g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551609;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=M1CLUJCsGq7r57JRwobyRhLhX5dIC311nK5qB0PtvzE=;
	b=D6qXEFz8rTSLG1OboknWmIPYyubJ8ENHykAW6jjgSvCxEZ1IQcGKM098ocpP5RvHaECd
	 EldX8qCBpJKhRArKoZhJMJcHtOOCPJBAbgKQpB4Qpet2CKa093v38FZ3N9IGSeW6g7KZL
	 B+2bi7ApbDMlUN4PFbxU030Wou3JIHBxmPIOVBfmci5h1l1IQTyRTleOKwDKy1I25n4+c
	 HlmLYRfVS3kNAEVEcWZ5+bX+jahbh+24VfTEm3yqtREjboR4+WwAIQt5QMkaR/42g8IZ7
	 3CHSLogK8QkgygUw8n68+tYhIaqZm30GzT9jaaA+YALJ33e0+nKPCIzbAjaWyzLnvHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mPvUzg6L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BEF2606A6A5
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 23:53:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mPvUzg6L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D5851F000DC;
	Thu, 17 Dec 2026 23:53:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797551609;
	bh=M1CLUJCsGq7r57JRwobyRhLhX5dIC311nK5qB0PtvzE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mPvUzg6LxQSHRUL728TzpTiwP8p1zO5tYt6lClD4Spt/GHjJi+wTLQyCiOfQAAZDM
	 OdWj++P2Py8U5LRWZqRugxtz00RTfm2NUierfdIlapd0582ZSQtQ7JdUrUfJcSyULJ
	 K98kmlzzPcraGXyfzjHlwJZGbQyXTpmmUPfRkzkM/jXpH2ecF+eZYICRAc7XGidGLl
	 YJZLx+AXDWEuQqCw7ydkax+FFuhSyEPANxWVNIa3+R6f6aixUH5h+WSjOr/7fTa+Uy
	 LiufeUP7HN+Ls0fWAa4WpQKEqgLpNrxSG0ZF9uopvgBQ2oy5Y4MjELHPn37CFg1lln
	 KbEd0aYgYZ8IA==
Message-ID: <sashiko-outbox-276426@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v6 05/36] mm, bpf: introduce BPF OOM struct ops
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ben Gardon" <bgardon@google.com>, "Alexei Starovoitov" <ast@kernel.org>, "Daniel
 Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Johannes Weiner" <hannes@cmpxchg.org>, "Michal
 Hocko" <mhocko@kernel.org>, "Shakeel Butt" <shakeel.butt@linux.dev>, "Roman
 Gushchin" <roman.gushchin@linux.dev>, "Tejun Heo" <tj@kernel.org>, "Lian
 Wang" <lianux.mm@gmail.com>
Cc: "JP Kobryn" <jp.kobryn@linux.dev>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Song
 Liu" <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>, "Jiri
 Olsa" <jolsa@kernel.org>, "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>, "Muchun Song" <muchun.song@linux.dev>, "David
 Rientjes" <rientjes@google.com>, "Suren Baghdasaryan" <surenb@google.com>, "Josh
 Don" <joshdon@google.com>, "Sweet Tea Dorminy" <sweettea-kernel@dorminy.me>, "Chuyi
 Zhou" <zhouchuyi@bytedance.com>, "Yafang Shao" <laoar.shao@gmail.com>, "Chris
 Down" <chris@chrisdown.name>, "Peter Zijlstra" <peterz@infradead.org>, "Steven
 Rostedt" <rostedt@goodmis.org>, "Masami Hiramatsu" <mhiramat@kernel.org>, "Mathieu
 Desnoyers" <mathieu.desnoyers@efficios.com>, "Ingo Molnar" <mingo@redhat.com>, benbwgardon@gmail.com, bpf@vger.kernel.org, linux-mm@kvack.org, mkoutny@suse.com
In-Reply-To: <e3b366771e24d944a0945bdbe59d0a5059bed895.1797549893.git.bgardon@google.com>
References: <cover.1797549893.git.bgardon@google.com>
 <e3b366771e24d944a0945bdbe59d0a5059bed895.1797549893.git.bgardon@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 23:53:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm, bpf: bpf_handle_oom() runs under oom_lock in allocating
  task context
--

commit f8c1a037459cd6fb9929bece34691d37f0ca3618
Author: Roman Gushchin <roman.gushchin@linux.dev>

mm, bpf: introduce BPF OOM struct ops

This commit introduces the bpf_oom_ops cgroup struct_ops (CGROUP_OOM_OPS)
and invokes attached BPF OOM policies from out_of_memory() before falling
back to the in-kernel OOM selector.

> diff --git a/mm/bpf_oom.c b/mm/bpf_oom.c
> new file mode 100644
> index 0000000000000..947fa39aa4ef2
> --- /dev/null
> +++ b/mm/bpf_oom.c
> @@ -0,0 +1,214 @@

[ ... ]

> +bool bpf_handle_oom(struct oom_control *oc)
> +{
> +	const struct bpf_prog_array_item *item;
> +	struct bpf_oom_ops *bpf_oom_ops;
> +	struct cgroup *cgrp;
> +	int ret =3D 0;
> +
> +	lockdep_assert_held(&oom_lock);
> +
> +	if (!cgroup_bpf_enabled(CGROUP_OOM_OPS))
> +		return false;
> +
> +	cgrp =3D bpf_oom_cgroup(oc->memcg);
> +
> +	bpf_cgroup_struct_ops_lock_sleepable();
> +	while (cgrp && !(READ_ONCE(cgrp->self.flags) & CSS_ONLINE))
> +		cgrp =3D cgroup_parent(cgrp);
> +	if (!cgrp)
> +		goto out_unlock;
> +
> +	bpf_cgroup_struct_ops_foreach(bpf_oom_ops, item, cgrp, CGROUP_OOM_OPS) {
> +		ret =3D bpf_ops_handle_oom(bpf_oom_ops, item->cgroup, oc);
> +		if (ret > 0)
> +			break;
> +	}
> +
> +out_unlock:
> +	bpf_cgroup_struct_ops_unlock_sleepable();
> +
> +	return ret > 0;
> +}

[Severity: Medium]
As reported by Shakeel Butt on v4 [1], should BPF OOM handlers still run
synchronously under oom_lock in the allocating task's context?

out_of_memory() invokes bpf_handle_oom() directly in whichever task hit
the OOM while holding the global sleeping mutex oom_lock and allowing
sleepable callbacks.  Under heavy memory pressure and CPU contention, a
low-priority or CPU-throttled allocating task can delay OOM handling and
contend on oom_lock.

Running BPF OOM handling from a dedicated high-priority non-blocking
context with memory reserves, while keeping the synchronous OOM killer as
a last resort, would avoid these scheduling and lock delays.

[1] https://lore.kernel.org/r/axXpDb8UmPWEXZAm@linux.dev

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797549893.gi=
t.bgardon@google.com?part=3D5

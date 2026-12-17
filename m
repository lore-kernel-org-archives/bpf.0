Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797551923;
	b=PJBFtH8Di1TXeGw3R4UQ1cnk6CgLuSjAYlPmHdd9Wote8+f5Y4nfOzZ5hUvOtZq3AKgX
	 IFgc1RrjnlBtYxasmvq+PrRE5Wqm0xbwspvux8pHREnn9KPv46EdjHGb8vcaEr/Rj2eNY
	 tWyWf49uklHSbVCsi6lwHju3nWQDRAr51yx7C16SmMqe9y/kqgDeGWYe0hbO93NJHiPlL
	 h0cIMhH2zZ2iB0lGvcXCWMNAdrUjewAldjiON2v2KXpjMsXaqArAph5xBZi62s30hNpyw
	 Z5oW580sEwd6fx9+/M3L9DrdEbFiTnq1bbGUN0riHTsfVgtD3m64u0qIHJadbj4uUdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551923;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1b/Ly1oQHtLmoYZYpCpjqhki/ZLuBEJXiBwjKr+hd0o=;
	b=tGFYq9W6xcHNhoMpzi6kEOepADU6bFdr4ksvkbCdhE9/uCPJw7sBhx3BedBhKXa0vxj+
	 7BPi0p+aRMc+JezYePNx6kBJtiQKtjhrEQJ+04C6QpdyDsRtLrtTcAHtvAF7PnwaLVWfb
	 UgoOYWuMvk/JxhlrHG6pX9fFYOG1d+fVKXuiGAKkP2nlDgsEQgRxymVX7wrNBjswPR88F
	 snecYiztm7poz+td6KBlGQEQZkLoRvnxAmWWsBHy8yZVR5pyezCf5Yqt4cnpbbOF1tWMQ
	 INTcQWYmw6ZmEWHcuVfupcfw6peyWWzxauiycCtXdQe3GVaaqNjwejeiIFMgSy0yF5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dUo31yKl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0567606A31D
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 23:58:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dUo31yKl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7F9A1F000D9;
	Thu, 17 Dec 2026 23:58:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797551923;
	bh=1b/Ly1oQHtLmoYZYpCpjqhki/ZLuBEJXiBwjKr+hd0o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dUo31yKlRs0NCnmtU3iFdYjojX3Q9OQr1uiq8s0Ys2sJNBGF6sIFLomcGGU1QqDjj
	 s4zHu/D6gfFxlcsjdxduevYbdtIfsSJa2IoNV6HrelocjqcCdYnB1dUfd+ujcB36gz
	 gNzK6EsGZ1p2R6AgxdwyCWN/ZvbIG+DTOatsrKziKrNZn6fVOs2oQmRN2iqoGrXAXq
	 WhivItvigvOANVBFn7Ck9Yw0u7LU0mRZgvorHi00+MkcX7XWTbbJXQBIDmWaZwjxvU
	 0BEEt/KIvsA14bqZ2nFC/5cAcU48dajU08Uy+3L2NnHpALxORrlvKJvn5220i0j+Qj
	 CBv5HX8OBCWYg==
Message-ID: <sashiko-outbox-276440@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v6 32/36] bpf, preload, oomd: add
 bpf_preload_oomd_psi boot loader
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
In-Reply-To: <d9e14dcc0702a7a7765f25a0a21e5537665a7349.1797549893.git.bgardon@google.com>
References: <cover.1797549893.git.bgardon@google.com>
 <d9e14dcc0702a7a7765f25a0a21e5537665a7349.1797549893.git.bgardon@google.com>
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
Date: Thu, 17 Dec 2026 23:58:41 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] bpf: missing psi_disabled check in
  bpf_preload_oomd_psi_init()
--

commit 0c5b5a344c476a9f5148ccc3c9238fef3b56a0a7
Author: Ben Gardon <bgardon@google.com>

bpf, preload, oomd: add bpf_preload_oomd_psi boot loader

This commit adds CONFIG_BPF_PRELOAD_OOMD_PSI to load and attach the
precompiled BPF OOMd proactive PSI trigger to tp_btf/psi_avgs_work_tp
during late_initcall_sync() and register its four configuration and stats
maps for bpffs pinning.

> diff --git a/kernel/bpf/preload/bpf_preload_oomd_psi.c b/kernel/bpf/prelo=
ad/bpf_preload_oomd_psi.c
> new file mode 100644
> index 0000000000000..f7878877c7a88
> --- /dev/null
> +++ b/kernel/bpf/preload/bpf_preload_oomd_psi.c
> @@ -0,0 +1,137 @@

[ ... ]

> +static int __init bpf_preload_oomd_psi_init(void)
> +{
> +	struct oomd_psi_bpf *skel;
> +	struct bpf_link *tp_link =3D NULL;
> +	int tp_fd =3D -1;
> +	int err;
> +
> +	if (!enabled || mem_cgroup_disabled()) {
> +		enabled =3D false;
> +		return 0;
> +	}

[Severity: Medium]
Should this also check static_branch_unlikely(&psi_disabled)?

When the kernel is built with CONFIG_PSI_DEFAULT_DISABLED=3Dy or booted with
psi=3D0, psi_init() permanently enables psi_disabled and leaves psi_system
uninitialized, so trace_psi_avgs_work_tp() can never fire.

Without that check, bpf_preload_oomd_psi_init() still loads and JITs the
program, attaches to the inert tracepoint, permanently retains all six BPF
maps (including the preallocated 4096-entry cooldown_state LRU hash map),
pins the four oomd_psi_* maps in bpffs, and leaves
/sys/module/bpf_preload_oomd_psi/parameters/enabled reporting Y.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797549893.gi=
t.bgardon@google.com?part=3D32

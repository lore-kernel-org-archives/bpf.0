Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796842163;
	b=M4ULWnEa4ojpFwol+LVxNRuvtH4zXBpy7zA/LL8PNWX7nM8FB82bttxLci21qcOZNUQm
	 QNJJvP3T3w7V39assMNq3h0vxP7o/ksPQGZCgbjCAwnWfoPJJ+/qYsxFQ5JxnKev33VBn
	 YXBXwoAvlK73tJG1Ip8fjbtUmXTa/z4N65HP9HapW2s5dZ+zvyPIc86neIN8w0KTvg20J
	 bmsIuRvx60sBol30IykjBKyCuR3odAuD8VlUeTD4GsxDHIBFYkJxCmISjThEjbG7dqCt+
	 YP+m1XkYW6CP0F+Q6N5qwrMJAz6gqanN4U3V8DHt3+KycqWkPgqPTVKIm+LZO2qn0iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796842163;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IQ+QZt//H6TZu3RovIe5cQdoMeCt4QKFuG0K0HLZLoI=;
	b=dbMFhD4lF40qQ603wzL7zmVQTTrsdkw78rRspM1OcOJAM1xUs28hAZs7GqrgYy83O8Yu
	 GIBml9JJt+lT5gcgYWGzoLH6IkjQRIJCwPUstcPGDDsp+Yb1UmtaFZr9FEruFSR8WyCE6
	 o3d5rJjUdK075kLbzs6Y7p6jwg0GkkfHxhhYwxGIWDj7C7lUm1NiP1gcX889iBEWTYyiH
	 HPMCLroIomjLkZGJGOeXGrc4H27c2z7Bdx4dbD9zUdY4wXp8+bDeQOHhb0HhWMOtH4IHr
	 rLB8j7h41D2s2JGsri672G4USF83Hq7vwJ/Ig1SYjuzzBscQcf8e5x4YUofEYmV0BUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S18EFTn6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74B56606A31A
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 18:49:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S18EFTn6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D74DD1F0092B;
	Wed,  9 Dec 2026 18:49:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796842163;
	bh=IQ+QZt//H6TZu3RovIe5cQdoMeCt4QKFuG0K0HLZLoI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=S18EFTn6pSlLfq966VCdfN2X8e1WXLn7z4fMBCaj2YvUr1XfjJIunIjzrWfEGb2ra
	 725bBUuwBzqyrVx11DvHY5hjwvJLZ0k5tQUu0nP695zeB+yuZ5tQtF8Ckr22zTfdRZ
	 CdSYk0O51ZbBUmqlk95BMA21SxfC2wBws6NKaPCKeEVBAwE0myheCzBQ9qUL1gJ2BP
	 ylxRNmvOsn24VupH2W6A2sphhiyicruR2azgOmTR/riCQW+FunoN7ibZxtsYXDBJtt
	 rpY7TQU8dBL9u/KCmVi0Et/DS5I29HUpjoR0dANb15MyOF0XkRF6uDFOHsxqU4/iMR
	 UXmXAEL9N6DFw==
Message-ID: <sashiko-outbox-259387@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v5 05/13] mm, bpf: introduce
 bpf_oom_kill_process() BPF kfunc
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ben Gardon" <bgardon@google.com>, "Alexei Starovoitov" <ast@kernel.org>, "Daniel
 Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Johannes Weiner" <hannes@cmpxchg.org>, "Michal
 Hocko" <mhocko@kernel.org>, "Shakeel Butt" <shakeel.butt@linux.dev>, "Roman
 Gushchin" <roman.gushchin@linux.dev>, "Tejun Heo" <tj@kernel.org>
Cc: "JP Kobryn" <jp.kobryn@linux.dev>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Song
 Liu" <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>, "Jiri
 Olsa" <jolsa@kernel.org>, "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>, "David Rientjes" <rientjes@google.com>, "Suren
 Baghdasaryan" <surenb@google.com>, "Josh Don" <joshdon@google.com>, "Sweet
 Tea Dorminy" <sweettea-kernel@dorminy.me>, "Chuyi Zhou" <zhouchuyi@bytedance.com>, "Yafang
 Shao" <laoar.shao@gmail.com>, "Lian Wang" <lianux.mm@gmail.com>, benbwgardon@gmail.com, bpf@vger.kernel.org, linux-mm@kvack.org, mkoutny@suse.com
In-Reply-To: <20261209183232.2129429-6-bgardon@google.com>
References: <20261209183232.2129429-1-bgardon@google.com>
 <20261209183232.2129429-6-bgardon@google.com>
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
Date: Wed, 09 Dec 2026 18:49:21 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm, bpf: bpf_oom_kill_process() omits in_vfork() -EBUSY from
  kernel-doc
--

commit 151a00eab179dcb6a720926b3db3aa1e09389f86
Author: Roman Gushchin <roman.gushchin@linux.dev>

mm, bpf: introduce bpf_oom_kill_process() BPF kfunc

This commit introduces the bpf_oom_kill_process() kfunc for bpf_oom_ops
programs to terminate a selected process through oom_kill_process() while
enforcing kernel safety checks.

> diff --git a/mm/oom_kill.c b/mm/oom_kill.c
> index fa9088c965b63..3d1d11a690b16 100644
> --- a/mm/oom_kill.c
> +++ b/mm/oom_kill.c
> @@ -1258,3 +1258,110 @@ SYSCALL_DEFINE2(process_mrelease, int, pidfd, uns=
igned int, flags)

[ ... ]

> + * Kernel-enforced safety constraints:
> + * - Tasks exempt via oom_unkillable_task() (init and kernel threads) are
> + *   rejected with -EPERM.
> + * - Tasks with oom_score_adj =3D=3D OOM_SCORE_ADJ_MIN (-1000), or tasks
> + *   outside @oc->memcg's subtree during a memcg-scoped OOM, are rejected
> + *   with -EINVAL.
> + * - Tasks with no live mm or with MMF_OOM_SKIP set return -ESRCH.
> + *
> + * Return: 0 on success, or a negative errno on failure.
> + */

[ ... ]

> +	if (in_vfork(p)) {
> +		task_unlock(p);
> +		return -EBUSY;
> +	}

[Severity: Low]
Should the bpf_oom_kill_process() kernel-doc constraint list (and the
commit message) also mention that in_vfork() tasks are rejected with
-EBUSY?  All the other safety checks and return codes are listed there, so
callers reading the kernel-doc will miss the -EBUSY case.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209183232.2129=
429-1-bgardon@google.com?part=3D5

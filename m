Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797224505;
	b=fnaMTd06Lng55zh3aTOMBBCdOXIgMSsXm2t/xR8XuJvJ5ayw5OgyLLDUfo523yiJs6CW
	 +chDf0yUhJnudVVH+YFKliqAl9PV+KiV5kSqRh07J9IH/W7XiY4RhvVma3wV+cc4tX+nT
	 1FGdDTTtNM/IVFEUmWrFSQzKf/8rO2qU6+6L/wdFIdd3cp7a6wlEajmGC0pEWPqZdFgUk
	 2iVtKmrCdSHTQBT7u+XzxkWzSfVSzJComb/z5gNvBSkxsNb8hFyUv49WQnLkhlLYDzP6s
	 NKzMKhRgeKdctTiAo012jwbWC6Bmb3GrOB54qh6CrlUlAUXZwX67Uh0yffWt9m/mfSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797224505;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=SZ5V/mCnDe26FGrIJ3/VKsXIamU+e3ZWpqOpMh1hdA4=;
	b=vk6UZe0FshWMJoyM8fITgeJfNQPjWh05fJTS5qrVTj9em32LD3N44LKDbuo83lDiKe+V
	 9t5vwSpSx7jw94ppdNzaf5aMlwsMmwj7ZQzD9HaHKgdhrmJAy3b3I6qSO/Di8BuRjUl0H
	 x3uD664F++WlStvPWHPe6utBqqfVcdbVQkqUknXRjbsY74W1JwyqCQDAhCvNxDpseCqTV
	 F+SsVQUIXKaznbuxdMTQNnQBtUaQnGnJn0HDrkOWHI9VsjifFSP31wEma8F1uc77oyNIZ
	 LVsfasm8VKkJ/SzGsCQr4eXNlKnDuJJChVdMAfmbhAJV5fHxTobxfjS7gp8NvRh6vSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OeFrHEuv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84E49606A31D;
	Mon, 14 Dec 2026 05:01:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OeFrHEuv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 009051F00936;
	Mon, 14 Dec 2026 05:01:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797224505;
	bh=SZ5V/mCnDe26FGrIJ3/VKsXIamU+e3ZWpqOpMh1hdA4=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=OeFrHEuvWef3JJvJIdUhdvmI7g3vKIaUGVQimD931CIvmUj+Ki3nGm5iNB59yQtlH
	 470EjPQfmLvktXUlysjv8NN9hbXoDiJqN42nxMk9d3omzmi+oCKhcExMcSVhk7YNO6
	 95SCeoKedgNsnxQHeZ4inkGp7CInjdWEn3Po61YjRmZim2sQ6qzf3joa++w7Mi336R
	 X2rzm2VefFOzxHeJh+xaw4veCz0x7FN8+V81T2xjHN/SkHqXzieGZLOr1RSdiaa3k5
	 XPK+yBWxzodbxi2eVTUkXJfSOdHpKVho41JvnUgVj7D3PBhHiUkUsSh4aDP+OMbhan
	 YsWBPD+gXY6OA==
Content-Type: multipart/mixed; boundary="===============5786063030197236877=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <4e7cb8ec070224c89d1f14913a8f564894f1d510182bd20ff82b5e6af2dafff5@mail.kernel.org>
In-Reply-To: <20261214042005.3319-1-adityamerchant08@gmail.com>
References: <20261214042005.3319-1-adityamerchant08@gmail.com>
Subject: Re: [PATCH bpf-next] bpf: Account the map owner allocation to its caller
From: bot+bpf-ci@kernel.org
To: adityamerchant08@gmail.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org
Cc: eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,john.fastabend@gmail.com,surenb@google.com,bpf@vger.kernel.org,linux-kernel@vger.kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Mon, 14 Dec 2026 05:01:42 +0000 (UTC)

--===============5786063030197236877==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Account the map owner allocation to its caller

TL;DR: Commit message only: the paragraph about compiling bpf.h on its own is
hard to follow and could be clarified or dropped, and the tags lack a
separating blank line. No code issues.

> bpf: Account the map owner allocation to its caller
>
> [ ... ]
>
> This was noticed during development, when compiling bpf.h on its own,
> without the per-file KBUILD_MODNAME, failed in this function: the
> allocation tag records the module name. It was confirmed, and the fix
> checked, by booting x86_64 defconfig with BPF_SYSCALL and
> MEM_ALLOC_PROFILING in QEMU and loading a socket filter program that
> refers to a program array map; the lines above are from those two
> runs.
>
> [ ... ]

This isn't a bug, but could the paragraph about compiling bpf.h on its own
be clarified or dropped, since the allocinfo output already shows the
mis-attribution?

The paragraph is hard to follow: "compiling bpf.h on its own, without the
per-file KBUILD_MODNAME, failed in this function" describes how the problem
was noticed rather than the problem or the fix.

Also, the Fixes: and other tags directly follow the body without a blank
line separating them.


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/49213723661
--===============5786063030197236877==--

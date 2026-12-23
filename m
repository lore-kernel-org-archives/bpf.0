Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798006195;
	b=mQzQO7VtDmSIgpQSzEa81VAhF1kl5m3+56HdMj48yQYyLS0J4z9mCFTOdnpQWLpLFcpq
	 umS9lXi9/cH4MpuHMXBy4nZYjG4O5PK2eJKwND9QU5tbmpHRE+gaHlsr6hGHrL6Yx23ZR
	 Bn5oTvVw7nCv2AAtIjCgEhZYkff/FnN7jyl3WEAE64r35++xMJEqgZAZQg2mo1xmL0GKk
	 ceCF6SWW59TTkPpV/56cB3wc+HOUDuHmofVeiROhnWzmhZjk7CF5DzFFkSB115C6easio
	 qN8rLhkQ9NRxxcUJnG0PAHvMPOJEA8lXEMcQKY+8zpkTLYlyZ/yqYb+BbPRXbDA8yOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798006195;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=Si29eQdEUd5rvrGWMbQ5vbBahbIC5enBJPxaS01XHaE=;
	b=GWQuhuZEfsya4UHmJTi9PD1AA3t1A7vWUuShknITd/6ka3gv++Q+IyI5QLZZp2qR40XK
	 6AAbBpRh/6Drbf/XTqBl5iWqrpFzmoi4T3VSrEePplpIvIhHf3o0Seq7zMZGE6YYOhFWb
	 O7xG9+WbKxBGmOv0HYP4i5U5pMiHz4vo67azyYUubLnaJqzfLFsElEu6AhvTXGL0BXVMR
	 4jgXQZzuYzvCbGwNJNaBs8e2Kq31yW5p4hCqRdlTRSljEUirSeD+waLgkD1hKj9JgZSB9
	 3w6VsOdA6bSIQR0A7jFoM3avaTZjH7boru76Mpsxt0L1EX8onFKs4KQLSMoHIEzJlQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=crXuCsKO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6443D606A333;
	Wed, 23 Dec 2026 06:09:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=crXuCsKO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D4E821F000D9;
	Wed, 23 Dec 2026 06:09:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798006195;
	bh=Si29eQdEUd5rvrGWMbQ5vbBahbIC5enBJPxaS01XHaE=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=crXuCsKO9KbH31Eky6kBL519zXD9NhkpS3u+wCWCgwP5AtActT9qZDqUXSRFdjzPi
	 EjDJLItsHN7g6PVfkAR+MHO9QkOFLgZPtwh8Vc9oDt4EIWaDPkJX5BMtL1aXncCe3m
	 J1kjzM5MZDhMJUtFqB6bClF+mej4A0q0HYToYNvyrk92cdjriV+yDBgkg8/eY+ZVOi
	 s2oV4zsbvAwZBxpVuS1WNZX3UHf6CSLjevpv370xugT3hXmAoHynSXF54pTAVdsIgc
	 qyzuWy9x+wG0KvCYaXG/AJ0C6V8KFZaJcEauRGUhSasJ8yj/8q9gEDLyQV99eSNwfZ
	 DikySpYkxq8KA==
Content-Type: multipart/mixed; boundary="===============6873855911482505385=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <1122504da6e9b70ccd4b48172525e3b6ffb599a32b48dbff09256b337c653098@mail.kernel.org>
In-Reply-To: <b86b258107ba0508254bf137ba6aeb0ad09e4c41.1798001241.git.jorgeekratos@gmail.com>
References: <b86b258107ba0508254bf137ba6aeb0ad09e4c41.1798001241.git.jorgeekratos@gmail.com>
Subject: Re: [RFC PATCH bpf-next v2 2/6] bpf: Reuse sealed images across verifier rewrites
From: bot+bpf-ci@kernel.org
To: jorgeekratos@gmail.com,bpf@vger.kernel.org
Cc: linux-riscv@lists.infradead.org,linux-kselftest@vger.kernel.org,bjorn@kernel.org,pulehui@huawei.com,shuah@kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Wed, 23 Dec 2026 06:09:53 +0000 (UTC)

--===============6873855911482505385==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Reuse sealed images across verifier rewrites

TL;DR: Commit message only: it could explain why sealed images need reuse,
note that the new paths stay dormant until CONFIG_BPF_PROG_INSN_RO is enabled,
and clarify the "scratch queue" sentence.

> bpf: Reuse sealed images across verifier rewrites
>
> Compute branch targets and the final layout before emitting a
> replacement image. Keep the old image intact until allocation and
> copying succeed. Transfer the auxiliary data and statistics at
> installation.
>
> Retain the previous allocation for the next rewrite of the same size.
> This lets a sequence of passes alternate between two sealed allocations.
> Constant blinding keeps the original for fallback. Pending changes use
> the verifier's existing scratch queue. A zero-growth edit at the
> instruction limit can replace the last queued instruction.
>
> Signed-off-by: nullKratos <jorgeekratos@gmail.com>

This isn't a bug, but could the changelog say why the sealed images need
to be reused, for example the cost of a fresh vmalloc plus set_memory_ro
per pass?

It could also mention that the spare, keep_prog and split-layout blinding
paths stay dormant until CONFIG_BPF_PROG_INSN_RO can be enabled later in
the series, since bpf_prog_headroom() returns 0 until then.

The sentence "Pending changes use the verifier's existing scratch queue" is
also hard to map to a change in the diff.  Which part of the patch does it
describe?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/51256755395
--===============6873855911482505385==--

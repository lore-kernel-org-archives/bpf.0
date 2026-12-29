Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798575180;
	b=3J3dGwCBosgChF52jZtCr5aUJznviKxx93U2KsxOCRmlOI22u9IJc40v0A9Omv/47S9R
	 JgFnGxqodAh45DZWkCChUCkCP2XpzT75kKlIDOfZCq4zHYGIPcH9MyCzkvTf0+kyqJ+DI
	 CJcZPo6DAyK+5+AydZO0ZAe/31M2CYHTl+IkT3f8ChQe22hJTYS4a6Nus6WvZcYEsiMru
	 7oHFyhJwXd8SJ3/69bht29ywNTfhZf1+0gQAx0yn17rOz37pz5y66gU/KDSkcPyln5As+
	 kAE0mGICiToRNqjnYU9DsQpo6Zsa4/0UcLyoAbWiyI3RMeAgDEliP9sI9wPzpsr5rSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575180;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=huENFQ4VTVr/nhNWcH1zssl00KBLQofzHMcOQj/U5v4=;
	b=gsl9hpq+tEoJu6qPTlYhajNQIjS00VTx5wSImq6XOQnTVe9sVwcMoKGDltitYv+UKGpT
	 f/jfzLOgHLmEXJY5+hLk5G1kWQMYt5mHluRC0Ix34aeakjU54+J4pXQUdnq2cM5YKId/U
	 d0k2aGT7243hsXRTpoNLNLFb/n+IXoaM0npa63QkVC18SjK2Z3nyOu6nGpa9LlZwE6+Eh
	 hvQ1AJJAzJSvvP49nS2s19YHiP8r6CzLRLqxdztkkTii/uEUm5fFGPSGRGCWd1/uYXxf6
	 D9AaBzJ1MRXq9SLbw7Qa6MhVkwKb2yMgGETGD9+P+8WNV8LBO4GjVz7lY9F4UgPfNXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H1EZi0B5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3CB0606A31F;
	Tue, 29 Dec 2026 20:12:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H1EZi0B5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E90901F000DA;
	Tue, 29 Dec 2026 20:12:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798575179;
	bh=huENFQ4VTVr/nhNWcH1zssl00KBLQofzHMcOQj/U5v4=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=H1EZi0B57cZwKYzHhzNi8gQlHVYT4X0sBKPAT+CKIhzCy8CkhYESjED5y0+LeDH9d
	 SPVhinNpPxQifgDLHILX2HTnhjMCh91MbhA8BSge5O0LLlrcSz5zeW45obQXWiS2L2
	 jlnRrvf3ESpZ1LQrjGV/kfwsBgH0a04OWjPAMdfmJgNEHl9KHv2rI7wWTfCCit0iY7
	 B3bO2xpUR9zfDiZjzmGSKO1uMM5czMDd6cQ+4d9ZiAtxZou92xhiIu2/UAEw8baCIy
	 QCtBVIVw4PHcx72c0m9FRR2mJWA8uOfI/9iF5EU/Z8fijpneNDBmK35uVSCRfNZzTt
	 zRjXXzPi2fDJw==
Content-Type: multipart/mixed; boundary="===============1766171929518245853=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <152a00df76ec740f1c63249182e6ed914107f2a169429c17e59acaf96c767a31@mail.kernel.org>
In-Reply-To: <20261229193316.1130140-1-utkuerol71@gmail.com>
References: <20261229193316.1130140-1-utkuerol71@gmail.com>
Subject: Re: [PATCH bpf] mips, bpf: Do not count untaken tail calls in the MIPS64 JIT
From: bot+bpf-ci@kernel.org
To: utkuerol71@gmail.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com,johan.almbladh@anyfinetworks.com,paulburton@kernel.org,tsbogend@alpha.franken.de
Cc: martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,bpf@vger.kernel.org,linux-mips@vger.kernel.org,utkuerol71@gmail.com,stable@vger.kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Tue, 29 Dec 2026 20:12:56 +0000 (UTC)

--===============1766171929518245853==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> mips, bpf: Do not count untaken tail calls in the MIPS64 JIT

TL;DR: Nit only: the new comment in emit_tail_call() in the MIPS64 JIT could
drop its last sentence about the old delay-slot decrement, since the commit
message already covers it.

> diff --git a/arch/mips/net/bpf_jit_comp64.c b/arch/mips/net/bpf_jit_comp64.c
> --- a/arch/mips/net/bpf_jit_comp64.c
> +++ b/arch/mips/net/bpf_jit_comp64.c

[ ... ]

> @@ -574,9 +574,18 @@ static int emit_tail_call(struct jit_context *ctx)
> +	/*
> +	 * if (TCC <= 0) goto out;
> +	 *
> +	 * Only check the counter here; it is decremented below once the
> +	 * target program is known to be non-NULL, so that a tail call to an
> +	 * empty slot or an out-of-bounds index does not consume the counter
> +	 * (matching the interpreter).  The decrement used to sit in the delay
> +	 * slot of the bounds-check branch above, so the counter was consumed
> +	 * even for an out-of-bounds index.
> +	 */

This isn't a bug, but could the last sentence of this comment ("The
decrement used to sit in the delay slot of the bounds-check branch above
...") be dropped?  The commit message already records that history, and the
other comments in emit_tail_call() are short one-line pseudo-C descriptions
such as "/* if (prog == 0) goto out */".


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/52600905117
--===============1766171929518245853==--

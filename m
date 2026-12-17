Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530611;
	b=qQ29OHSU5u/fJM+3Nv1/Kkzffo+2V/B7XSRznUJgFDojKinQMEXA0yl/cevj5NEr/ko0
	 aeI/exXX3lV9lGakYJFmyxaYBW6liDKX3/4DDe9QYUyDViUuQkxIRzQScc9qYpUCF4lZJ
	 NTdrpeqXyODGagXjTi9x4O2UnuM+nKXPUpFSfQhFCgfbvrNJyJdx7r9YGBgNeeX3aBnkS
	 6lB3lqRpTSLFP7m6M3FzpdpJYH+Z1odQKC+F5JLpD3OvSGMsUd0sd32YqjlCoFoBvjFRP
	 BBJirf45AqZNNrxTxd0FVCQL5tx2R+OOybViQ3eBSthJrmjqu75VmE3+IOh9+NTG3TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530611;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=bF4acuDShL94plzAqZ4RaTwWKpnq+x753ssnSDAUWFw=;
	b=cdGgab9YCKljxSxe/O5zmIzqKNocUGN1YiE7navWZon1Boop4Aa6Vqj+ipWyQXCeUF7D
	 oqL5iSNq1JaB7AAV1PfGIj3WBdXk/Hbjih17HZhOOAYYMqinQVXpLOL+74mEP+Q8PRRZo
	 WC0OnXiCDJNABNvY8T10FrMqs6eHzfwNs6hTfPShJRVDsdtT8fRzEYUrBFwlG1m0hkGIG
	 eITZMlgDzB+AjuDK+7ig2uMcrtiSo7Efjv2+WKdUpm6gpXG8OUygMVYkR7UArdhMdHVL+
	 gIulU6xzMw0j2kOaYh91gqN3vXu0AMPqUCmYKvZqFLfdjzVy0/g4WcanCZNfwwBINJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DgcinB+4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67886606A6A5
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 18:03:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DgcinB+4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A90FE1F000DC;
	Thu, 17 Dec 2026 18:03:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797530611;
	bh=bF4acuDShL94plzAqZ4RaTwWKpnq+x753ssnSDAUWFw=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=DgcinB+4/KfdClHOVkGGakj4EvQFzWa7h7/bRVP+wIQS2deafelLaHNwCjMEcvszq
	 QWfwftOiBeF6M/ATVHHVZSO6fQp0Dm1GmjBPYuofCPp2U/co+M+kmB/sVYlCINdY0S
	 NUbUCv/mM20+YtVFboMwXdGWq+4vlIhAKiKeEQWk5FEce5TkBbU16wWUzjyqCOyOUB
	 cnnyW6fkUOJhKLkt7HPnnUN2iIYtrCoSOVtAD6yoe2AlPyMo70l5xkcvUEkEQoCWHo
	 XC8QSb2F10P9RVbup46GLRDP/BWS2S0pYXFq5Au+1/8H+LxNt4GnGjcJuBBht0cyxT
	 kUefgejPerbYw==
Content-Type: multipart/mixed; boundary="===============2083888807612119950=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <26554a27e4cf35d32c14aea37d1c177dfea81885c21e00019f7013624183d32c@mail.kernel.org>
In-Reply-To: <8eadf527e098f0b2602291fca5fee9fa2fd9b84d.1797527075.git.memxor@gmail.com>
References: <8eadf527e098f0b2602291fca5fee9fa2fd9b84d.1797527075.git.memxor@gmail.com>
Subject: Re: [PATCH bpf-next v1 07/36] bpf, arm64: Return to the landing pad of a call that faulted in arena
From: bot+bpf-ci@kernel.org
To: memxor@gmail.com,bpf@vger.kernel.org
Cc: ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,eddyz87@gmail.com,emil@etsalapatis.com,ihor.solodrai@linux.dev,kkd@meta.com,kernel-team@meta.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Thu, 17 Dec 2026 18:03:29 +0000 (UTC)

--===============2083888807612119950==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf, arm64: Return to the landing pad of a call that faulted in arena

TL;DR: Design question, not a bug: arm64 bpf_ret_scs_new() duplicates the
pointer-signing and shadow-call-stack logic in bpf_unwind_leave(), with
differing clang 21.0 handling. Could they be shared?

> diff --git a/arch/arm64/net/bpf_jit_comp.c b/arch/arm64/net/bpf_jit_comp.c
> --- a/arch/arm64/net/bpf_jit_comp.c
> +++ b/arch/arm64/net/bpf_jit_comp.c

[ ... ]

> @@ -2188,6 +2208,188 @@ static notrace long bpf_cancel_fixup(u64 lr)
> + * The called function signed the return address @old in its frame record and
> + * pushed a copy of it, @copy, to the shadow call stack. When the frame record
> + * gets @new, which is @target signed, return what the copy has to get, or 0 if
> + * that is not certain.
> + *
> + * gcc and clang from 21.1 on sign x30 before they push it, so the copy is the
> + * signed word of the frame record. Older clang pushes x30 first and returns to
> + * the unsigned copy. A clang 21.0 snapshot can do either: there the old copy
> + * shows which, unless signing left the address unchanged.
> + */
> +static unsigned long bpf_ret_scs_new(unsigned long copy, unsigned long old,
> +				     unsigned long new, unsigned long target)
> +{
> +	unsigned long plain = ptrauth_strip_kernel_insn_pac(old);
> +	bool signs_first = IS_ENABLED(CONFIG_CC_IS_GCC) || CONFIG_CLANG_VERSION >= 210100;
> +
> +	if (IS_ENABLED(CONFIG_CC_IS_CLANG) && CONFIG_CLANG_VERSION / 100 == 2100) {
> +		if (old == plain && new != target)
> +			return 0;
> +		signs_first = copy == old;
> +	}
> +	if (copy != (signs_first ? old : plain))
> +		return 0;
> +	return signs_first ? new : target;
> +}
> +

[ ... ]

this isn't a bug, but bpf_unwind_leave() in include/linux/bpf_unwind.h
already signs a new return address with the same pacia1716 sequence and
already decides which form of the address to write to the shadow call
stack.

The two copies of that decision describe the compiler behaviour
differently.  bpf_unwind_leave() says "gcc and clang from 21 on sign
first" and picks the form at run time with "copy == old ? sig : to".
bpf_ret_scs_new() says "gcc and clang from 21.1 on", treats a clang 21.0
snapshot as ambiguous, and picks the form by compiler version.

Could bpf_ret_sign() and bpf_ret_scs_new() be shared with
bpf_unwind_leave(), so that the pacia1716 signing and the rules about
which compiler pushes which form live in one place?  If clang 21.0 really
can push either form, does bpf_unwind_leave() need the same handling?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/50113659715
--===============2083888807612119950==--

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798294329;
	b=Zm+OzPTklO8RBmiP9H1B5ajjadW40PDm6TLHWJXcueYrIUscOA5DA7i9mXcPTgjxjuWx
	 F62qaPOUX9hjeA0ayYm0VxkEUv3L+J9ZH3y89xS/9LoOiWYpz32cNl9kDCVJAfA3A45S+
	 rJ58DjAI709u3hFqpTbaem/q+08jLzF9c2MmQof1HrDNwN1v1gnw9TKUuK+7M/4ZQ7Ojl
	 LPQzKjJj2E98IGXjcsZApBq3XxHwePOxEDk8LtyHkyPQ3aFi4FDRiG9YqPvNPb/DYnT+z
	 P9Zhx8fi0CDKBD2v6HGt9X7AbUqJo7gxqIwfkvO2brFhQxaD360Op05ktc2ri5izYrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798294329;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=9KXgcc9rLU9pfOXb59zrdQ1Eq8xCdX6mgHzXt4P9fRk=;
	b=04GE/QP4dOKFsOmAuY7g3TiZazXOj+/dbPev0Tfp3hWqtVt4hGa538l5MrabL9D5qdEF
	 lLQymFTIyZPYnrU1+RJG1A3GOftg5Rfuls/8cJ7eLCFD/+kXAKBpw2M37B8SArKb8JqH1
	 7H6LYFyhO5jIZ/KnjWigYiAidJgf1jxNaCxH6R7H6E65DhNDtCakAnN/0o3hQk+CR1yKe
	 wDv/XZSdN8NrylPqUaWywZUfrxfElgM4HjowWdssWWbQYyWCP3pRPcdE3FrEp6uZku42U
	 WJIZ9OrFZbftW5pNDLf3wh4/TrysF/IkbO+NRzOnjdO2cxsqYKjFnPBXpNxlVm9h+tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SxzlQUFL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B294B606A31A;
	Sat, 26 Dec 2026 14:12:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SxzlQUFL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 940DE1F000D9;
	Sat, 26 Dec 2026 14:12:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798294329;
	bh=9KXgcc9rLU9pfOXb59zrdQ1Eq8xCdX6mgHzXt4P9fRk=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=SxzlQUFLZgM+5OplmgZMGUrxhvrXT7Ar2u3hkU/WE6Fseg0VBMQfZDwSi9WjZRIG5
	 AEHTdhRFloLGUh2eOBCTjU218dTIFpJNQP/UC/ITkilXYj6kv7ZX5igWuy6Kq6OWPY
	 x1Crj+WRzDvsAyYNSjwY+BY+624m2X7f3E9imDTO9nDHCirxQuvdjXRou1Jhv+11re
	 YML4onvhp1JmoBJRCzBvwTJevK1aQwD2gTRMo8CdFIfsHP53h1T1VW0uUmb4O90I9a
	 IYCQf001YpoYrD8HhKfbZz127vhjlSIlW74xkGK0skuoMvQQRssPCfXyW8G8RwgJis
	 K+4JJNQp7ttCA==
Content-Type: multipart/mixed; boundary="===============6469118965451922772=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <0a976276ba7dddc61b5276e1808e76636764fa843ca5fda423cb53432223890f@mail.kernel.org>
In-Reply-To: <20261226132126.95296-16-sebastian@sebastiandrazsky.com>
References: <20261226132126.95296-16-sebastian@sebastiandrazsky.com>
Subject: Re: [PATCH bpf-next v2 15/15] bpf, docs: Describe the length of the packet in the equations
From: bot+bpf-ci@kernel.org
To: sebastian@sebastiandrazsky.com,bpf@vger.kernel.org
Cc: ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,sebastian@sebastiandrazsky.com,linux-doc@vger.kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Sat, 26 Dec 2026 14:12:07 +0000 (UTC)

--===============6469118965451922772==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf, docs: Describe the length of the packet in the equations

TL;DR: Documentation only: the verifier.rst text says the packet length is
always at most MAX_PKT_LEN and tracked with CAP_PERFMON. It is tracked only if
one allocation cannot exceed MAX_PKT_LEN, so the text may be inaccurate.

> diff --git a/Documentation/bpf/verifier.rst b/Documentation/bpf/verifier.rst
> --- a/Documentation/bpf/verifier.rst
> +++ b/Documentation/bpf/verifier.rst

[ ... ]

> +The linear data of a packet is one allocation, so the length is at most
> +``MAX_PKT_LEN``. It is never below 0. The verifier relies on both limits, so code
> +that sets ``data`` and ``data_end`` for a program has to keep to them. Native XDP
> +drivers trust the length that the device reports.

Is this limit unconditional?  bpf_pkt_len_is_tracked() only tracks the
length when one allocation cannot exceed MAX_PKT_LEN:

  bool bpf_pkt_len_is_tracked(const struct bpf_verifier_env *env)
  {
          return env->bypass_spec_v1 && MAX_PKT_LEN >= KMALLOC_MAX_SIZE - 1;
  }

With a larger ARCH_FORCE_MAX_ORDER (for example LoongArch or MIPS with 64K
pages and a bigger 'Maximum zone order') a packet can be longer than
MAX_PKT_LEN.  Then bpf_find_var_bounds() returns NULL for BPF_XREG_PKT_LEN,
no pkt_len equation is made, and join_range() and pkt_range_falls() take the
paths for an untracked length.

The new text names only CAP_PERFMON as a condition for tracking the length,
and "The verifier relies on both limits" is true only when the length is
tracked.  Could the text say that the length is tracked only if one
allocation cannot exceed MAX_PKT_LEN?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/51955526300
--===============6469118965451922772==--

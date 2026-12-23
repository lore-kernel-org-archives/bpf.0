Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798006198;
	b=NVQe7MdV/du73Mp1SXRNv26may8r82nHPgI1e0ONv6Y9o7iPk7Yd+oY6VufXF1Tv+EYw
	 XXgC2uO/3wMjIumQO9hVF0EgpLYBxptIfaQ+D8NPrFvotCNQ7pAt+XA+509qyqoY1t2j9
	 /cbifJb0BtMiG0BYbDrXyK2uYmjlcAbxCKYvp8Rn46JZ8EjA/A9xSz5+ZW2hUzzyYeghW
	 Z0yO4iGZpNhGa6Z4KPqtG2OS8tI1EtyPiYQSUemCT6//Pmf6huRWGyv/JhrIfPXaLK2qm
	 r3Flc3wbgH/UEc2zg90Nvpsoe+YLNHPhqUbqmPBtySjB82N1/GM45GkizaO0JWMBjjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798006198;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=SbUfPZ3WNiRNaVE7LYYTSUz2qpJTNcbZOAseaWQg94c=;
	b=FdxoP9XDOkk4SUi2KjFkIEmWNmYrH9zFAGdMy4uVSejH4btHEiHxPc9miJVTCXc9Bmcu
	 hBdZFnqnXZInizolC9DIpn/qa1Nvg98ZixsZD5crovO3Zi2ZQ/ttkhE5Y+K0f0durymw0
	 O9oq2nh/ilq0dziDMkgIoyt3eHQSB58K+B5rB65wRIOXhLVtISziGonPnE3tdE+nsr4vp
	 6H4pLmE76fTuA/C6547HR4dPhQQ7eYlyk/lVCuwHbsilBQiKDn2f1M+CrUcTx0yVfyjpU
	 eaC5mboXqOIkAPreJUnGlmfQrvfx+3SrTy5LYzmT9hl9GDrfxKa4LozxsjMSfPanZPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iic+1ZP5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB6C2606A31A;
	Wed, 23 Dec 2026 06:09:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iic+1ZP5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 16C961F000D9;
	Wed, 23 Dec 2026 06:09:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798006198;
	bh=SbUfPZ3WNiRNaVE7LYYTSUz2qpJTNcbZOAseaWQg94c=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=iic+1ZP5COy1MN0P1FBoP37IoZNG62gk2YmNLjHTJY8rvZahyUFx8eOrgHoDpIj3M
	 6Rfemnnhl+B0xihOFvLcBjRt+bKbS9AaLrJYKEzaU2xaeHuluRXGbmiGH2Y8mbb2V6
	 K+ns8RZ3jTKDUOXx/b0hK6VUCOq80IBBwW0znNMkhrFKq95BorejDNse4E/X4ppVXu
	 DEtwV7B373VWYs87YvREzvkmlDi35NGyHF9WrL7oazh8iivabRTpSDuL5bLOxLPm1j
	 E861+OidT7wy9q3hMz3KHdEjz5V8HQyGgfBpnPVn/AvEWYEnRLxh/EM8+Napaqz/4b
	 aqRukz7awPA4g==
Content-Type: multipart/mixed; boundary="===============3771682279699869383=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <71bfb9595ea22b47527e3d5e5e73f7301858af72d3d39b8e9cb3eb3b084fe030@mail.kernel.org>
In-Reply-To: <c7c57b57436c4e7be7a345655a2637a4e0b60bdb.1798001241.git.jorgeekratos@gmail.com>
References: <c7c57b57436c4e7be7a345655a2637a4e0b60bdb.1798001241.git.jorgeekratos@gmail.com>
Subject: Re: [RFC PATCH bpf-next v2 4/6] bpf: Protect loaded instruction pages before verification
From: bot+bpf-ci@kernel.org
To: jorgeekratos@gmail.com,bpf@vger.kernel.org
Cc: linux-riscv@lists.infradead.org,linux-kselftest@vger.kernel.org,bjorn@kernel.org,pulehui@huawei.com,shuah@kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Wed, 23 Dec 2026 06:09:57 +0000 (UTC)

--===============3771682279699869383==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Protect loaded instruction pages before verification

TL;DR: Nit only: bpf_alloc_subprog_pack() open-codes the same per-function
page count in three loops; a small helper would keep them in agreement.

> diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
> --- a/kernel/bpf/core.c
> +++ b/kernel/bpf/core.c

[ ... ]

> +int bpf_alloc_subprog_pack(struct bpf_verifier_env *env, struct bpf_prog **func)
> +{

[ ... ]

> +	for (i = 0; i < nr; i++) {
> +		u32 len = sub[i + 1].start - sub[i].start;
> +		u32 count = DIV_ROUND_UP(len, PAGE_SIZE / sizeof(struct bpf_insn));

[ ... ]

> +	for (i = 0, pos = nr; i < nr; i++) {
> +		u32 len = sub[i + 1].start - sub[i].start;
> +		void *dst = pack->base + (unsigned long)pos * PAGE_SIZE;
> +
> +		err = bpf_prepare_subprog(env, dst, sub[i].start, len);
> +		if (err)
> +			goto out;
> +		pos += DIV_ROUND_UP(len, PAGE_SIZE / sizeof(struct bpf_insn));
> +	}

[ ... ]

> +	for (i = 0, pos = nr; i < nr; i++) {
> +		u32 len = sub[i + 1].start - sub[i].start;
> +		u32 count = DIV_ROUND_UP(len, PAGE_SIZE / sizeof(struct bpf_insn));

This isn't a bug, but could the per-function page count go in a small
helper, used by all three loops in bpf_alloc_subprog_pack()?

The sizing, copy and mapping passes each open-code the same
DIV_ROUND_UP(len, PAGE_SIZE / sizeof(struct bpf_insn)) and have to agree
for the pos and area->pages[pos] indexing to line up.


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/51256755395
--===============3771682279699869383==--

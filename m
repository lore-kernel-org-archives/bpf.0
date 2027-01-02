Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798896030;
	b=XW8ggG+buUFF8OMqIpfGrh1oLjQsPwISUjwHx+cMVbR++9jg1YVWhQb6Qw1oSJqRQbsI
	 MfivvX6DDziGxtMboGXwOsQi58W/aisOSU/p/OQbr5mDkr/2CJprGTdQ+IoLFpLZCVS+g
	 l/dvb2jufR45yfgbHEc3eA5zEr2jdf4/wojqGjz2zMGz+b43RHlwJG229oefEcBonPxY+
	 fkeDHzjeHBrvrlY85joj5BaQt5kx0a7K1Owh76YYUlzTI+6jMYlp+NUmtANQfqs5Fx/2w
	 I7nO4mAwgsJ3HzC3IhJV1jMaGgqKMGPrFSx7Ezz9TB3wfTgVsL6AWdLZwM265FMbclw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798896030;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ckur4hVbocrvcRNset1kfP+G6RjH2Z0bnj+iNl7ecHc=;
	b=WojBeFYFvtdIznFyJ0YcGD+EbSQO+9SBqTMCVDjohB0R06Fmi/pcnZcOQOCkd09rbAlT
	 MCN0GBCdsy8MNUEmHPq17G0zbAI6UstKFvyvszrM221jLjr8jRhNw+CnRR3DxaYgK26TT
	 8zhempmy6uwyCeLWfb5vHia4o34CQGUzv+Xyl3iGfu16RqsomndLLqHwZPZKf2LkAkFN6
	 7bBEWmckWP/nxzc3ubeqRIvEGEHJtwWmeGvudNHPhthmjDNJ/hdL7/MsXE2rwOaDq6mki
	 r/hpwun9J4lXmhw8BZRx+kD5TzEkNz1FMl8NpuWq+P+FNRb1QzU06qAjwsiPtVSWN3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fbST1SlV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1DA6606A31F
	for <bpf@vger.kernel.org>; Sat,  2 Jan 2027 13:20:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fbST1SlV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7466B1F000CA;
	Sat,  2 Jan 2027 13:20:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798896030;
	bh=Ckur4hVbocrvcRNset1kfP+G6RjH2Z0bnj+iNl7ecHc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fbST1SlVDwTsO+24HKYrfiJkFRrTdPPRiBIfxoo/vxWOa8530fCJ0w/8b+DKp22FT
	 /VIbQAYmwDUIhl44BaIBjIOFrsuuwaEixU3U+0j/oWqFR3pIWPkPKd1u52rvAKuqqn
	 iuaVwKMAg0Y+A8ZnPZkVRwdvjEwwq5E+WKNPXMi7qIakjWA5VVff3E3HkIh0bDlehm
	 wxXNQW82l35GZxuEJ/mQQnhHwtg+Swt2jav5p5uoinSAOV6n1/VHx+TVRrTv4u5ijs
	 IDgEdBi9K1g10ve37BbWJNC6zmlCQX8ixKSKaaKgOcztj48gK/adrbrv8h6sSKfba7
	 pOCM9apxDMaQg==
Message-ID: <sashiko-outbox-295448@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH bpf-next 2/7] resolve_btfids: Recognize comparisons
 with constants in registers
Reply-To: sashiko-reviews@lists.linux.dev
To: "George Guo" <dongtai.guo@linux.dev>
Cc: bpf@vger.kernel.org
In-Reply-To: <20270102130601.362621-3-dongtai.guo@linux.dev>
References: <20270102130601.362621-1-dongtai.guo@linux.dev>
 <20270102130601.362621-3-dongtai.guo@linux.dev>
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
Date: Sat, 02 Jan 2027 13:20:30 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] bpf: text_flow_fold() folds constants across branch targets
  and noreturn
--

commit d373572645b8bba8bf34c0b839cc1f24375850f3
Author: George Guo <guodongtai@kylinos.cn>

resolve_btfids: Recognize comparisons with constants in registers

This commit tracks register comparisons and conditional branches in text_mc
and folds known register constants in text_flow_fold(), so IS_ERR() checks
comparing against a register limit are recognized.

> diff --git a/tools/bpf/resolve_btfids/text_flow.c b/tools/bpf/resolve_btf=
ids/text_flow.c
> index 921ee6bb4462a..cadd12d43113e 100644
> --- a/tools/bpf/resolve_btfids/text_flow.c
> +++ b/tools/bpf/resolve_btfids/text_flow.c

[ ... ]

> @@ -74,6 +124,8 @@ void text_flow_fold(struct text_flow *flow)
>  			insn->imm2 =3D alu(insn, flow->insns[def[insn->src]].imm2);
>  			insn->imm =3D alu(insn, flow->insns[def[insn->src]].imm);
>  		}
> +		if (insn->kind =3D=3D TEXT_CMP || insn->kind =3D=3D TEXT_COND_BRANCH)
> +			fold_cmp(flow, insn, def);
>  		if (insn->kind =3D=3D TEXT_BRANCH || insn->kind =3D=3D TEXT_RETURN)
>  			defs =3D TEXT_ALL_REGS;
>  		else if (insn->kind =3D=3D TEXT_CALL)

[Severity: Medium]
Can fold_cmp() fold a stale constant from def[] across a branch target?

text_flow_fold() only clears def[] at function boundaries and after
TEXT_BRANCH or TEXT_RETURN, not when the current instruction is an incoming
branch target.

If one branch arm loads -MAX_ERRNO (also PAGE_MASK on 4KB-page kernels) and
falls through to a join point with a TEXT_CMP or TEXT_COND_BRANCH, fold_cmp=
()
sets insn->imm2 even though the constant does not hold on other paths.
transfer() then kills BIT(insn->src) on all incoming paths and silently dro=
ps
valid returned errnos from bpf_fmodret_retval BTF tags.

Similarly, a TEXT_CALL with insn->noreturn set only clears
flow->arch->caller_saved, letting callee-saved constants leak into the
unrelated basic block immediately after the call.

Since analyze_func() runs text_flow_resolve_branches() and populates
insn->noreturn before calling text_flow_fold(), def[] can be cleared at
branch targets and after noreturn calls.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102130601.3626=
21-1-dongtai.guo@linux.dev?part=3D2

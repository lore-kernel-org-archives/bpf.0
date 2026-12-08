Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796767782;
	b=BVRrH4wy9GafEYEXvAByFn2anGRT30lgYc2fLxicxmINlE3Gc7y03WPotpmn8TZDewqt
	 zIbCHbHvZehDB7F8qC/aRvYb7bDDXZkN6S2c7CQn/FMtWOusZcdlC+1UkC4lNRGoBo+2q
	 VB59P0xgeFGaP2n+9hwI0z9rLrgXx3zW361BBvyw4Bx8h+pOw0RxdJ53LN3mE2v6FR2Xe
	 uMpsxlrDCB3BksweEekFkH2TEnL/LdpR+BtkpuhJxyb3KIYmRG8YcvSKHstgRZCrfa576
	 RWKPjhDadEEOsbEQpuHwWMjemHD/JCYmYZOvHo1zTJhP4dP9BEOaKvYTU4eacM66EpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796767782;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=1MQU2UCPFHYimG3zr2LZ8fTPhX9PTuwz6ETXfPVjaVE=;
	b=pwLDVw08KiUQwJP6NZUfFHSsSRlf3/FX5EB9m84xCOp1KyzaAZK3S7EyUqzUfea72heC
	 A6giP3w0d+3abQyF+4tt+Pxtxt8o7aYxKSvkF1FsN66M8h7FkWluB5kDNugn8g80A9f+A
	 5v1Oqla733w3rrXHh/0AFuvMkGK4zR1ayr1pCR5xmaRrFwnOdh1T6tk1lTDbi1hAG04Ig
	 GgRBEk6NF+ldiBDEfRUYxq1LtsXAnbD32YUbp/iEfwD63DvQLBfjqN9HtPFOJj7XUCKsf
	 WoYZeb2WuNyop8OQ08UrTTF900IlVJTV2TzdoLkncFI4mxKeLoaFFHRbiMhSw556Obg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a0PxqszL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2F13606A31D
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 22:09:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a0PxqszL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D07A1F0092B;
	Tue,  8 Dec 2026 22:09:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796767781;
	bh=1MQU2UCPFHYimG3zr2LZ8fTPhX9PTuwz6ETXfPVjaVE=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=a0PxqszLapYupExuQDi4s0zPi1DN/hZXXZS0+nQms6fm09hDnp5uGot3+ewqb5WHC
	 TLk6h1F4Kf14icefSjxto7YQOzr8QsEL9o0HHM/uZrHPRHaaE86vUEvOUdl1PDu86g
	 CqdjHj3b8cIRfPidw+hix5z3jZxTPYffO2iueH4Lbv//C+D9mooWLSHk29Cdr6Fedd
	 HxGGFMSmRqFheb1szHOamK23XXoAGhPUcrfS62OFVYXpxzL7wvFa6Di9QQvxuWy83x
	 tt5JcvG+y/cCkWbduU+0Ko9yEj12s4JeuC9sRvESmpNGQqezvifjdFdKWjd49XhjeV
	 ie2BM+b3CToEw==
Content-Type: multipart/mixed; boundary="===============3757091882551145127=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <84e5dd1cbaf7e19e4532ac0d189501a427195259a77d9bf8e427e11c4daab0fc@mail.kernel.org>
In-Reply-To: <20261208212621.1900721-3-andrey.grodzovsky@crowdstrike.com>
References: <20261208212621.1900721-3-andrey.grodzovsky@crowdstrike.com>
Subject: Re: [PATCH bpf-next 2/5] libbpf: BPF map create strategy enum
From: bot+bpf-ci@kernel.org
To: andrey.grodzovsky@crowdstrike.com,bpf@vger.kernel.org
Cc: andrii@kernel.org,ast@kernel.org,slava.imameev@crowdstrike.com,martin.kelly@crowdstrike.com,linux-open-source@crowdstrike.com,jp.kobryn@crowdstrike.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Tue,  8 Dec 2026 22:09:41 +0000 (UTC)

--===============3757091882551145127==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> libbpf: BPF map create strategy enum

TL;DR: Doc comment in libbpf.h for the new DISABLED map create strategy says
the verifier rejects any program accessing the map. That may be inaccurate:
only reachable references fail, dead code still loads.

> diff --git a/tools/lib/bpf/libbpf.h b/tools/lib/bpf/libbpf.h
> --- a/tools/lib/bpf/libbpf.h
> +++ b/tools/lib/bpf/libbpf.h

[ ... ]

> @@ -1176,6 +1176,35 @@ bpf_object__next_map(const struct bpf_object *obj, const struct bpf_map *map);
> +/**
> + * The map create strategy:
> + *
> + * - BPF_MAP_CREATE_STRATEGY_DISABLED: the map is never created. The verifier
> + *   rejects any program accessing a disabled map.
> + * - BPF_MAP_CREATE_STRATEGY_AUTO: the map is created when the bpf_object is
> + *   prepared.

Is it accurate to say the verifier rejects any program accessing a disabled
map?

For a map that is not AUTO, bpf_object__relocate_data() calls
poison_map_ldimm64(), which rewrites the ldimm64 into invalid helper calls.
Its comment says "if this instruction is reachable (not a dead code),
verifier will complain".

A program whose reference to the disabled map sits in code the verifier
proves dead (for example behind a .rodata or .kconfig constant) still loads.

The bpf_map__set_autocreate() documentation in the same header describes
this correctly: the user is responsible for making sure BPF-side code using
the missing map is recognized as dead code, otherwise the verifier rejects
the program.  Since bpf_map__set_autocreate(map, false) is documented here
as equivalent to setting DISABLED, should the enum documentation say that a
reachable reference fails verification instead?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/48169146868
--===============3757091882551145127==--

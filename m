Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796767783;
	b=o8CcgfX6P6YvcQ3+GmG6BfikMRKLqIi3YqaZGuM5NqmNtLBrMwMZH84qwVY2vrQDWv0/
	 XthhQWc3NRx904pOFQ5BRsndmFc8ZbWclP0Dalu5bV1tR9u2KvxwWRWYZyor493/cHuzs
	 6FQEAc/oeGOKO4j7YtKXFE3/DfVGImHCB5sl5vsFzqjuGnn2TKMneOqIatUMz2xKcNyYh
	 4A88Nci3Rkk0Z8ezywqG30Bb6qLuZRryv7JhYaE6MxCfOp6loXQnFuop2ky7shXd2oURe
	 Op8gNSBOP7QR/YuB8a4jM5ERYjRkwnyfM+aB9lhYaiY4zGu8P3MyblQkg4Qde0werrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796767783;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=S/W1mF2K1X5ola46XimB0bk9e9t3ypPK0r9ZPOkMQmg=;
	b=0uqWFyuUXTXBEE6DPTcORWcjcUlgglgacx3ko3Ws0qhYHDeXkYn8klHl3ttLol2ivHDS
	 u9ikBeT/LrKuFMXBxY/Uzf3Q5ajDRdrDH5REV47ocppC519kWqhQzXfVM9tAw1HDTHZgb
	 5WtY+j6hPlQLZ3gag2R+0oDUuZb0JTwKFp6l/1V8txWJpWTka/+Qn3pQLmRDGLHOIP+1W
	 71IQ5zdq8fqb/EGyoDexa4cuxnmnTrSpKBu31QMGdLOW/IzBlhDocsidN6QRvIMVa96Ck
	 utSdCone18qSRrsGCZ2oF7Ty+zDqsmXk67pdqEMxVmyMcpgF8uQzkfHes78yvzFDVzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HA3Yz27o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9F95606A31D
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 22:09:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HA3Yz27o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 623471F0092B;
	Tue,  8 Dec 2026 22:09:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796767783;
	bh=S/W1mF2K1X5ola46XimB0bk9e9t3ypPK0r9ZPOkMQmg=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=HA3Yz27o+n8v716e9LJrtmIrI+iG2kyALW1TNvWmB1Wdanlf2tyyAR/yCd3ciFt+R
	 /nnH7RW3nYWYy5QLDcj2BD4amQasBidXQLDU4OKXbrNWD2jodXfeX6qZQZZhYswlEZ
	 i8UTupK2WEtFG6WohVG3vIoHX8ATQk+2Pls8ECUe9vCkOGhj432nC6Suf/A4Re/d84
	 hi1jFeIvmcIAL0ZQFAAaLxSR1/TTS9Hh08XHVVMXBhujKZ5NHTshQ8E2/M4Kl4yPTd
	 Lijg7921syykcT9xyI8kq4ulGdgPqn1ieoQ/ssDwv72bszy/LPAfrPuZ6BoEjK9qFP
	 TfHvFQdJc+jXw==
Content-Type: multipart/mixed; boundary="===============2757647211634817695=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <11e7e61335d5a6be3cf56c264c0894367a283b6bd20295d6590ee0dbaa30a0b2@mail.kernel.org>
In-Reply-To: <20261208212621.1900721-5-andrey.grodzovsky@crowdstrike.com>
References: <20261208212621.1900721-5-andrey.grodzovsky@crowdstrike.com>
Subject: Re: [PATCH bpf-next 4/5] libbpf: BPF maps manual creation
From: bot+bpf-ci@kernel.org
To: andrey.grodzovsky@crowdstrike.com,bpf@vger.kernel.org
Cc: andrii@kernel.org,ast@kernel.org,slava.imameev@crowdstrike.com,martin.kelly@crowdstrike.com,linux-open-source@crowdstrike.com,jp.kobryn@crowdstrike.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Tue,  8 Dec 2026 22:09:43 +0000 (UTC)

--===============2757647211634817695==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> libbpf: BPF maps manual creation

TL;DR: Doc nit in libbpf.h: the MANUAL map strategy docs omit that
bpf_program__clone() and bpf_object__pin_maps()/pin() also create MANUAL maps,
so the list looks complete but isn't.

> diff --git a/tools/lib/bpf/libbpf.h b/tools/lib/bpf/libbpf.h
> --- a/tools/lib/bpf/libbpf.h
> +++ b/tools/lib/bpf/libbpf.h

[ ... ]

> @@ -1183,13 +1186,21 @@ bpf_object__prev_map(const struct bpf_object *obj, const struct bpf_map *map);
>   *   rejects any program accessing a disabled map.
>   * - BPF_MAP_CREATE_STRATEGY_AUTO: the map is created when the bpf_object is
>   *   prepared.
> + * - BPF_MAP_CREATE_STRATEGY_MANUAL: the map is created when a program that
> + *   references it is loaded manually, with **bpf_program__load()**, or on
> + *   demand with **bpf_map__create()**. If an AUTO program references it, or it
> + *   is a static slot target of an AUTO map-in-map, libbpf promotes it to AUTO
> + *   and creates it when the bpf_object is prepared.

This isn't a bug, but the MANUAL bullet lists only bpf_program__load() and
bpf_map__create(), while the code creates MANUAL maps in two more places.

bpf_program__clone() calls bpf_program_create_maps(prog) before
bpf_prog_load(), and the commit message itself names this case:

  "It creates the map when a program that references it is loaded with
  bpf_program__load() or bpf_program__clone(), or when the caller asks
  with bpf_map__create()"

bpf_object__pin_maps() also creates every non-DISABLED map it pins that
is not created yet:

    /* The caller asks for the map to be pinned, so it has to exist. */
    if (!bpf_map__created(map)) {
        err = bpf_map__create(map);

With a non-NULL path, or through bpf_object__pin(), this creates every
MANUAL map in the object, which spends the kernel memory MANUAL is meant to
save.

The docs for bpf_program__clone() and bpf_object__pin_maps() each mention
their own side effect, but this bullet reads as a complete list.

Could the MANUAL bullet also name bpf_program__clone() and
bpf_object__pin_maps() (and bpf_object__pin())?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/48169146868
--===============2757647211634817695==--

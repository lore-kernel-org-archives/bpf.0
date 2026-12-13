Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797201932;
	b=sJjf+wp3DH32Ix7T9mQlV5xv1A9PscoyhAIwG5i0h41C20rA7cDGL8cjiTdcDyJe+36W
	 F/DcyU2H5IyFW7cFc9IGjbSZcnH3jmOh4iOwLIuneM304q9vMQKpVlFUseqRpRqgVRxwN
	 zQ6IGpDj/b6Iwjr/vQWfqmvGrFptuLTvASmRQ1HIjRBL58R1TmH38bPetNM0B1oeM3RG3
	 AFAoQTdwbDMLH1LITv/TBHMWJTFkOKck7pIJzqwtZwlXDE2ODQE1qoJJQhbV8k2T4JcLb
	 oRrcUEs4w7orGavw2qaxGMKovLF+ykdrh04RyUoPHQDcftu52xPX5I0kqyTZdRRGGUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797201932;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UNLHG9VSajxFYBrU0gBl/nJ3SFY1fkxlANGrtMcx0Mc=;
	b=gn8L2N4mxDPu4VuC0+HJbcooGBMqSqUQrJv2mDE6sgKBLRTTPWSrkSsey/lxzOZjOxIz
	 fXEPkzeyznlC5aoZEKTWzevZM3vt5AW2x07QFaD+9OwW7zP7bqMemOQ9Wvcjtm4LDs4P0
	 1wxEnYb6qa438vsxcu2L02R6KvNKI8HWVPdYARdRcM0rZ1G58pm93/duDj+WqwuUqP6mq
	 +F68ZWjk/HVnG/jaKLCnDlC6B6fSavhhbh3dftys+78fMkPQgZqO09Qe/klBjPfKSi7wJ
	 /REn/WuL7qGcHiSyycnK6rqUHmMQoYGS3vGftjQ2u9IYfirg6U6FAJZRGvU2OpHVqUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GNgA85sZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B421F606A31D
	for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 22:45:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GNgA85sZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D79C1F00936;
	Sun, 13 Dec 2026 22:45:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797201932;
	bh=UNLHG9VSajxFYBrU0gBl/nJ3SFY1fkxlANGrtMcx0Mc=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=GNgA85sZsqzmDp8KomHrowwGkbM43YoA80OqPjCLtVVj/GXXdedBzR5phnLfTYLf3
	 Xy/6UlP2g19RE5DAC7g4l/QFBxLMv6Km2xwQ4LRNgUcklbalfz09st7OSEo2WLwI9B
	 u7xCzI/FctIqZa3c1XzFaQp+7C+dUqFN/SyOX6eRfKNehgvj9ZH9psK4bSdDbqqOwM
	 oJz6XlZuhWTo3kmrRtWpH3UvPgkIJH+fzxlyY8ffR42NVOk0o/NlLkbJSeFye05z7P
	 KJ+O6N4ouYiJCaj1+HzFRJq1ZBRK79ZZNUEz3VN9HsXd5+eekgiBrW3XDSuEMsPQt3
	 5UUm8LRo81KWQ==
Message-ID: <sashiko-outbox-267367@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 02/22] resolve_btfids: Scan the functions in
 threads
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <20261213223126.3689016-3-alexei.starovoitov@gmail.com>
References: <20261213223126.3689016-1-alexei.starovoitov@gmail.com>
 <20261213223126.3689016-3-alexei.starovoitov@gmail.com>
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
Date: Sun, 13 Dec 2026 22:45:31 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] bpf: resolve_btfids: alias overwrite in scan_set_proto()
  breaks tags
- [Low] bpf: resolve_btfids: fixed cpu_set_t in scan_run() fails over
  1024 CPUs
--

commit ed8b20a0fb0b7943ebf6a7fe7f984f1e808b8f17
Author: Alexei Starovoitov <ast@kernel.org>

resolve_btfids: Scan the functions in threads

This commit splits fmod_ret scanning into a multithreaded decode and
analysis pass followed by tag emission, giving each worker thread its
own LLVM MC disassembler state.

> diff --git a/tools/bpf/resolve_btfids/fmodret_scan.c b/tools/bpf/resolve_=
btfids/fmodret_scan.c
> index 4dd0b89478125..6a40b1b035cbc 100644
> --- a/tools/bpf/resolve_btfids/fmodret_scan.c
> +++ b/tools/bpf/resolve_btfids/fmodret_scan.c

[ ... ]

> -const struct text_arch *scan_arch(const struct scan *s)
> +void scan_set_proto(struct scan *s, const struct image_func *f, unsigned=
 int pointers,
> +		    const struct btf_type *proto)
>  {
> -	return s->flow.arch;
> -}
> -
> -void scan_set_proto(struct scan *s, const struct image_func *f, unsigned=
 int pointers, bool effect)
> -{
> -	struct callee *callee =3D callee_at(s, f->addr);
> +	struct func *callee =3D scan_func_at(s, f->addr);
>  	unsigned int i;
> =20
> -	callee->effect =3D effect;
> +	callee->sym =3D f;
> +	callee->proto =3D proto;

[Severity: Medium]
Can an alias at the same address overwrite callee->sym and callee->proto
here and produce wrong or missing fmod_ret tags?

scan_func_at() maps every BTF function at the same ELF address to one
struct func slot, and set_protos() fills them in BTF type ID order.  If a
later void-returning alias overwrites callee->proto, scan_thread() skips
analyze_func() and scan_func() silently drops the non-void symbol's tags.

Even if the later alias is non-void, decode_func() uses f->sym->name to
find .cold and .__part. subfunctions and decodes f->sym->size bytes.
Missing the primary symbol's cold blocks can miss -EINPROGRESS loads or
side-effect paths, emitting unsound bpf_fmodret_retval: tags.

[ ... ]

> +int scan_run(struct scan *s)
> +{
> +	pthread_t threads[MAX_THREADS];
> +	int nr_threads =3D 1, n;
> +	size_t next_func =3D 0;
> +	cpu_set_t cpus;
> +	struct func *f;
> +
> +	/* The build waits for vmlinux, while make does the modules in parallel=
 */
> +	if (!s->img->relocatable && !sched_getaffinity(0, sizeof(cpus), &cpus))
> +		nr_threads =3D CPU_COUNT(&cpus);

[Severity: Low]
Will sched_getaffinity() fail on build hosts with nr_cpu_ids > 1024?

A stack cpu_set_t only holds 1024 bits, so sched_getaffinity() returns
-EINVAL when nr_cpu_ids exceeds 1024 and scan_run() silently stays at
nr_threads =3D 1.  Using CPU_ALLOC() or falling back to
sysconf(_SC_NPROCESSORS_ONLN) would keep the parallel vmlinux scan.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213223126.3689=
016-1-alexei.starovoitov@gmail.com?part=3D2

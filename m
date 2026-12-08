Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796739080;
	b=klXzLBj9G+ddhb0FcTCNtYDIPYrf/2C1P+QFXD3kkuvITGKjpcwQ0XP8cRStsFRl5+34
	 td82T6FBhyMccnoCoMzmJI2YHhJigj5uz0Q9TnLghxRNnMQJkMXkoplofpVMgQNyM8DPX
	 fRucloG/jYQ42ZjzRL0Y1N8BqQJJNeUPFTRa/I+m6B48WLno2+m2PoTosQo4XR6SVmcFR
	 6TlYVMTWVu0+rxFjUZqjlkIQmN9OG3QbyNRqVoGSWoswlA8aCfWcHMZHvqQ8RACDKDSZi
	 SEOTxKb+bu7WLSv90FcV7MJLoWQh+5lX3tTSs1l0VI+9U9ATtctPhjfIqVeCMLvNIdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739080;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Cb/qI9hQYJWttyKld7mtkUWr6xl32WpzjrscCr1uyWQ=;
	b=NmDS48j1wtT8vP3XsT13+i2blMSVLaXjyaWPwIMytJukA0SsJo8I7msc9eFg7hrHAQR9
	 NLX+4e2h3ofz+bBApCq8/yE7sV2Nfj9HCQnYDh7TIgHgCWwYQejsdkyrKJ4g/huu/AZyL
	 uHMD+a3LgE84E3TGFRc6gwOMdgCc1fyvBW/Tocj5QTreTkQMWOmx6oPjDY0LDmpU64a2d
	 DnCL7hk/RIMh53J1k4b1U+735S6qNyIsELUfqgQzSxHl3G9Qq3JlbjK26omQayxzxzbef
	 AuC7GyR1G2ctvODGNsZfeV7GcTiidNRqkQkLPiVeonv5iME6TsCSVEL6oP9fQzCJP6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M3j9IMWG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49F12606A6AA
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 14:11:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M3j9IMWG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C981D1F00A04;
	Tue,  8 Dec 2026 14:11:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796739079;
	bh=Cb/qI9hQYJWttyKld7mtkUWr6xl32WpzjrscCr1uyWQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=M3j9IMWGSsINS1m3o9xk+F8LSw5pX4BkbCgt+I3V4p4BTlzbxLr8Xz4cgzp0RusDL
	 bAt08NKTjHiqvf6YVDK3gN729RDlWZm8oLKgpAVOL5ZL/j30R1s9z46s3bk4gchwwX
	 7xSiOXVcCk06RiyKL2O+G/sxPMvLqc6b9zpviNuSbFX+Qz0b6vFWiFSBIacrCSYHn8
	 tQmKtqozrWj0tI4dIgsoqYbNLW3K5Hf0QO0jyDG02xBIaa7IcmKnzexZu8dIQCPmGk
	 /phtZXx9TVbjKtgyvWmPNvMR3JpWApQqcE+grRnTkRD3/OwElntBp9MY7qlium3M5/
	 gLG3Uo+9uii4Q==
Message-ID: <sashiko-outbox-256712@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v6 4/6] libbpf: Pass in token_fd when iterating
 kernel BTF objects
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VG9rZSBIw7hpbGFuZC1Kw7hyZ2Vuc2Vu?= <toke@toke.dk>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261208-bpf-relax-get-next-id-v6-4-e021465980af@toke.dk>
References: <20261208-bpf-relax-get-next-id-v6-0-e021465980af@toke.dk>
 <20261208-bpf-relax-get-next-id-v6-4-e021465980af@toke.dk>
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
Date: Tue, 08 Dec 2026 14:11:19 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] libbpf: missing libbpf_err() wrapper in
  bpf_program__set_attach_target()
--

commit 6b7bb2fae98a498668a0a00883a3446b1c9348bb
Author: Toke H=C3=B8iland-J=C3=B8rgensen <toke@toke.dk>

libbpf: Pass in token_fd when iterating kernel BTF objects

This patch passes obj->token_fd when iterating and opening kernel module
BTF objects in load_module_btfs(), and skips module BTF loading when the
kernel rejects the token or denies permission.

> diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
> index 7f300bf10661c..c6427244eb73e 100644
> --- a/tools/lib/bpf/libbpf.c
> +++ b/tools/lib/bpf/libbpf.c
> @@ -6092,6 +6092,9 @@ static bool is_btf_mod_allowed(const struct bpf_obj=
ect *obj, const char *name)
> =20
>  static int load_module_btfs(struct bpf_object *obj)
>  {
> +	LIBBPF_OPTS(bpf_get_fd_by_id_opts, opts,
> +		    .open_flags =3D obj->token_fd ? BPF_F_TOKEN_FD : 0,
> +		    .token_fd =3D obj->token_fd);

[Severity: Medium]
On the attach-target path that prepares obj->token_fd before calling into
load_module_btfs(), should bpf_program__set_attach_target() wrap the
bpf_object_prepare_token() error return in libbpf_err()?

In commit "libbpf: Call bpf_object_prepare_token() when setting attach
target", bpf_program__set_attach_target() returns err directly:

tools/lib/bpf/libbpf.c:bpf_program__set_attach_target() {
    ...
	err =3D bpf_object_prepare_token(prog->obj);
	if (err)
		return err;
    ...
}

bpf_program__set_attach_target() is a public libbpf API function whose
other error returns all use libbpf_err().  bpf_object_prepare_token()
calls __pr() and close() on failure paths such as opening the bpffs mount,
so returning err directly can leave callers with a wrong or stale errno.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-bpf-relax-=
get-next-id-v6-0-e021465980af@toke.dk?part=3D4

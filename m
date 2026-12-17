Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797505599;
	b=p1D74J89fiF2AOYGcNFSO06gRkesnkv02z4dUJtxtBL2GlD+fEjD5D9ydmYll80xfPgG
	 s0kLu54+enYlzBlEd1XGyB4AlmRRKgnF8EbTFnllipBBvuXMBew9Rjw8vaRkjaL6KP26b
	 V5PbBVuvLcbPE3Aj0nIBeYxTqPFHG+D/fJ5Y8exZerbVMcZkwydtVhxz67flBrQQ6a3sn
	 gfXG9O1EFSbHgeaVbrPjyU51IELOHNrkv+Wsp1WmhEXBOZrYI5lJs74Z0jfZGndMPtmuV
	 syL8QIbG3sBRzkWe18avW839iR2kS5iHvnx85Vqm8C/w1hR/VqdwDMimL3YwR/J0A0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505599;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ju78c+2GycFusskejrzz5yXQZS77n//SufN0HghdK60=;
	b=kuNAWJBq8fa0XFb3oD/72W4ny/5EF/WpqjQtb55coYfrUIuYAtKpg5MUAt1GIcoWxXvp
	 xvy1T1A1ed26T9hzEBd0p0UrqzLixmCMHSHcPxw/94VDwq0yPwCTPa9z/lri5MiBPm6gP
	 Se7P0I8XU8I1NGKPpgOJ9oxmgG6cWvMsap1yoTNupqKC8Fzr0cvtN67z0FvKADO1JhnhC
	 LZj5X16XEGpoMPB6XYuhdwb+pwlH1VXjVLSHFktGjVnSDCzKZHP/qQRQBa3Q9OlyZQxNE
	 JN435ktp2bwKJX7UZnsNbUkBW73eDLR50IUnvaErrRcb2gQMSWNwCWBAujBO6MUHXmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OFQkDR2w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A04C9606A31D
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 11:06:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OFQkDR2w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E7CB1F00936;
	Thu, 17 Dec 2026 11:06:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797505599;
	bh=ju78c+2GycFusskejrzz5yXQZS77n//SufN0HghdK60=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=OFQkDR2wvwEcylgOeKhHmunh+veAbG5VZBeNBUwN2x929zJONxAzHMKI8UAQhICLS
	 bryQMuNxKx9JNdkhZLSw4TCqlnq+meeqsOJmPOHaZVPRVFJjQAQLSxFRWlJKESAq4a
	 hPaXQ/cJ04kRQmN4Cg4VXXE4SaHlMRWejavmmRAgXNTH5MOiDqUa61EFuf6XRF8xII
	 XH8Y55gZZ9pNR+Y6Pc+8cgy5l1ebUmtLmKaSuC334fWbNrkD/Ha3r4kOhKRPGjspYW
	 aC7QnpzQ15ikoNoy3HNQPpOJfe+8/fhP4tNYok0z2DMq89wBjjSApTWiWv948uW5rm
	 avdyMGq2hC7WA==
Message-ID: <sashiko-outbox-275100@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v3 3/3] selftests/bpf: Test object loads with a
 narrow BPF token
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mykyta Yatsenko" <mykyta.yatsenko5@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <20261217-token_narrow-v3-3-1a0032f1df47@meta.com>
References: <20261217-token_narrow-v3-0-1a0032f1df47@meta.com>
 <20261217-token_narrow-v3-3-1a0032f1df47@meta.com>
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
Date: Thu, 17 Dec 2026 11:06:38 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/bpf: warmed feature_cache masks bpf_prog_load() token
  name check
--

commit ba9d0bf8af349f0bf389f3e8c3e8ef2eff3036af
Author: Mykyta Yatsenko <yatsenko@meta.com>

selftests/bpf: Test object loads with a narrow BPF token

This commit adds obj_narrow_pre_token and obj_narrow_percpu subtests to
prog_tests/token.c to verify loading BPF objects with a narrow token
allowing only CGROUP_SKB egress programs and array/per-CPU array maps
while unprivileged BPF is disabled.

> diff --git a/tools/testing/selftests/bpf/prog_tests/token.c b/tools/testi=
ng/selftests/bpf/prog_tests/token.c
> index b16b9b4d3d456..bf3c578836043 100644
> --- a/tools/testing/selftests/bpf/prog_tests/token.c
> +++ b/tools/testing/selftests/bpf/prog_tests/token.c

[ ... ]

> @@ -1130,11 +1133,85 @@ static int userns_obj_priv_fentry_module(int mnt_=
fd, struct token_lsm *lsm_skel)
> =20
>  #define bit(n) (1ULL << (n))
> =20
> +/*
> + * Load @prog_name of token_narrow with a token from the BPF FS at @mnt_=
fd. With
> + * a token, libbpf must also give the program its name.
> + */
> +static int narrow_token_load(int mnt_fd, const char *prog_name)
> +{
> +	LIBBPF_OPTS(bpf_object_open_opts, opts);
> +	struct bpf_prog_info info =3D {};
> +	__u32 len =3D sizeof(info);
> +	struct token_narrow *skel;
> +	struct bpf_program *prog;
> +	int err =3D -EINVAL;
> +	char buf[256];
> +
> +	snprintf(buf, sizeof(buf), "/proc/self/fd/%d", mnt_fd);
> +	opts.bpf_token_path =3D buf;
> +	skel =3D token_narrow__open_opts(&opts);
> +	if (!ASSERT_OK_PTR(skel, "narrow_open"))
> +		return -EINVAL;
> +
> +	prog =3D bpf_object__find_program_by_name(skel->obj, prog_name);
> +	if (!ASSERT_OK_PTR(prog, "narrow_find_prog") ||
> +	    !ASSERT_OK(bpf_program__set_autoload(prog, true), "narrow_autoload"=
) ||
> +	    !ASSERT_OK(token_narrow__load(skel), "narrow_load") ||
> +	    !ASSERT_OK(bpf_prog_get_info_by_fd(bpf_program__fd(prog), &info, &l=
en), "narrow_info"))
> +		goto out;
> +	if (ASSERT_STREQ(info.name, prog_name, "narrow_name"))
> +		err =3D 0;

[Severity: Low]
Does the warmed global feature_cache mask the BPF_F_TOKEN_FD name check in
bpf_prog_load() and bpf_map_create()?

Before create_and_enter_userns(), child() calls token_lsm__open_and_load()
while still privileged, which populates libbpf's static feature_cache for
FEAT_PROG_NAME.  When narrow_token_load() later calls token_narrow__load(),
feat_supported(NULL, FEAT_PROG_NAME) returns true from that cache without
probing.

Although the per-object obj->feat_cache path is still exercised,
ASSERT_STREQ(info.name, prog_name, "narrow_name") passes even if the
BPF_F_TOKEN_FD bypasses added to tools/lib/bpf/bpf.c in commit "libbpf: Do
not probe features that are older than BPF tokens" are reverted.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-token_narr=
ow-v3-0-1a0032f1df47@meta.com?part=3D3

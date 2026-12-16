Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424661;
	b=enOeJttoXzWWtrLQIGoWXCoGawAU6b61lD5X3fAKi/ZifRm6Wq/gDT2aPmFEsOnUsCta
	 lPab8bm+H9o9HkaDDTB0x5kE4P1tLu+BxztLmIb7X8f1iOy6pttILmq5H46F4MIX2wnNz
	 WTjWE319OKzOKXYfV2xZNuc4vf0YJLZ4TBi3u3CK1BxAcTt/bveAbGhGGzQ6zlsbIjURd
	 zDnXC4MRfavSctNu2sdWSKV5Llyo72tzYqUSq6BGtKdIsEJ1w5qZg15XRtSkzbqB4wFdV
	 HDbDSQA53g+SZJTu7wBKpUAZp73XQUAcvi9TszaH08pkeM1GtiphRKqR7X1hAkr+0bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424661;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EuPhCbPbem6cUd7x06ilvXmzVV6lcF/zyRpPCIVKlTI=;
	b=kIKvXK4I+HBhAIqiICiq2W7hbJOxP8EkOaBLyE0wxVJ6lJTlGDSZZU5uJaLEqT3ZM82O
	 atjJ7Ul3MqX9t4uVg0HLQ3SqAACD7XtPMD/Rm9G9Z6JS89SjsYB9mwZhZsJ1JhDZAPiWN
	 Hw7b7VgmImT2vm6scVBgGhu71X1pwlyqSShLug8IyxmRavIM8nwCaWaGw9bNH5CJZlnCT
	 KnzXlCWUdwcwt2/Sciq2re58gT/+1rUkH9PjwEpOH1SS3PY1kxEdAY1svv5Z/dLIhUinm
	 Eic5Onxmg2ba0Pr6cG/AsNjOxYUHfwuiG7tJjEWCGmqCxp8ejK/KfSB44t+RqFMYbVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gz9IMOPZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7FAB606A31D
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 12:37:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gz9IMOPZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69D841F01565;
	Wed, 16 Dec 2026 12:37:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797424661;
	bh=EuPhCbPbem6cUd7x06ilvXmzVV6lcF/zyRpPCIVKlTI=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Gz9IMOPZfTaouidv/NUE56+ru8VCuGZZNyn7AORgpWvB6qvGDS7jb8yLRvnio9r2E
	 7Y2paEELTiyxC0DoPjccztL6GCCJxYPkmd/IzogjIz8qvX+IETwXK/eDTwnPPwVpXu
	 SW5yTcufYYREv442Myzy77LeyGJ8NdzQcU11ECs5utiivWuJRuX6oGIWPdf1YbK6j0
	 UcFFvMc8ecPePiHYGLVPEjGWXgzsMOXQqaXRKh3vZfhmGr8MF2XkU+SAnvf93sktbZ
	 WKaEc8O5Wi4TKXy3vFepZ+GfkmSdjYrPRU7VgzTy7ecouJjT9M5nN6e6aeSqRYXvFR
	 hhlIuEMn7bQeA==
Message-ID: <sashiko-outbox-273020@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v2 4/4] selftests/bpf: Test object loads with a
 narrow BPF token
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mykyta Yatsenko" <mykyta.yatsenko5@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <20261216-token_narrow-v2-4-fdee7a31c2ae@meta.com>
References: <20261216-token_narrow-v2-0-fdee7a31c2ae@meta.com>
 <20261216-token_narrow-v2-4-fdee7a31c2ae@meta.com>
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
Date: Wed, 16 Dec 2026 12:37:41 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/bpf: warmed feature_cache masks bpf_prog_load() token
  name check
--

commit 0db266a4f20667a4b11f9228a9007fdb480c8ddd
Author: Mykyta Yatsenko <yatsenko@meta.com>

selftests/bpf: Test object loads with a narrow BPF token

This commit adds two subtests to prog_tests/token.c and a helper BPF
program in progs/token_narrow.c to verify loading objects with a narrow
BPF token that disallows unprivileged feature probes.

> diff --git a/tools/testing/selftests/bpf/prog_tests/token.c b/tools/testi=
ng/selftests/bpf/prog_tests/token.c
> index b16b9b4d3d456..4b35102c83ef1 100644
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
> +out:
> +	token_narrow__destroy(skel);
> +	return err;
> +}

[Severity: Low]
Does the warmed global feature_cache prevent this check from exercising
the BPF_F_TOKEN_FD name-handling bypass in bpf_prog_load() and
bpf_map_create()?

Before create_and_enter_userns(), child() calls token_lsm__open_and_load()
while still privileged and without a token.  That populates libbpf's
static global feature_cache for FEAT_PROG_NAME with FEAT_SUPPORTED.

When token_narrow__load() runs later, the fallback feat_supported(NULL,
FEAT_PROG_NAME) in bpf_prog_load() and bpf_map_create() returns true from
the cached entry without probing.

As a result, obj_narrow_pre_token still tests the per-object
obj->feat_cache path, but reverting the BPF_F_TOKEN_FD checks added to
tools/lib/bpf/bpf.c in commit "libbpf: Do not probe features that are
older than BPF tokens" would still pass this test.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-token_narr=
ow-v2-0-fdee7a31c2ae@meta.com?part=3D4

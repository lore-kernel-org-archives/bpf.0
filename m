Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668778;
	b=UECishCui4gqw/0fVM8GEL7hp5bl9FqqOjxHag6e7vnZrcavjY3sLt8T/jYl8YJvApGT
	 YW3L3BZkgP+he0hR5kSOoXnssjojsJrUwADz7iNP/waXkYa0RkPLKfVPXgA+Dx53O8lY8
	 3L2Y0YJqTBifeOHO0e1OBUKuE8M52z4zgT6CBXxsdS3OPIZina25W2693VmTVzTg/h0Vu
	 Rn1pjODqRY/f+XbXRnjYJgilKMldjec5x1CvbgDc20rPTZL6Ht3lN1dQE5EBhn2Ah22cW
	 6TrNnPDdr/9B+GElUdj3Xc10Z/nqiANx+T60D9bFBeYJkPrLSbboo8gk7degxnX8Ubg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668778;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=4fmlYuRb4X1t87D91ipvF38xe8I2l9IaGumqFCUarfA=;
	b=jH8wA/CkrbKyuarh7gdeJIeoY/WGFxzQyU6IGevi4LTqmZXRvzF9nbKMyx6os7rjB6le
	 1lYDHxsFwk5r3DMYg8E9PSzlIA1Xlnjn7LtXLiclB+YdFY+e0GEBm4c7B9U9YCOOMqa2G
	 BseJireN+fN97adaA0q39Dp2HNk/WTk1vnvJZzX+EAPPKKzKXkGOsXg8e1pe65BmsQBTV
	 xNAvRv9abu2yMQdlV5lUDFcDLkoYiGdBVtZ42T+bDaJyaL2And+fJTeS6MMyCW+9zwJZ9
	 XZIqCvZlA5KoQ+OpmAJQEgQiVGbPPItI+aC5dmaS/tw+TgWKvaQekaBKLfg/38o0Dgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D0lFobSg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7586606A31D
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 18:39:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D0lFobSg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6518C1F00A07;
	Mon,  7 Dec 2026 18:39:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796668777;
	bh=4fmlYuRb4X1t87D91ipvF38xe8I2l9IaGumqFCUarfA=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=D0lFobSgPGzZcfkxKGOks0LOHJOGY3t6onutB1v7BcvmEYTj2VzsQronzAc5Xl87+
	 S7zLdtQ3Wl8usIwR//swF24Oqe7M2rW3vcYOsuDVF2nBUzn69O4NLgKyoBmexL/Ew0
	 79agPVCyGo4xAincxbyVI+9k5aLaPj0pi3Lmcm0Pc6eg1bfn6WGJQ6l8bPpln1/pd/
	 2XctAcum0pAPvqOx1xlzdI4c8ECTP8Be+SebwyK8VGaC7K8PCrBUj17Zo+CpODgCuf
	 S3nKAOpyQzIinSKI21owkaakj14IZF84vfIvC47Iy7lncZPRUYy/BHFGRYJmwlqWPL
	 V2DOU+GPGgAow==
Message-ID: <sashiko-outbox-254755@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 bpf-next 5/5] selftests/bpf: Test a vmlinux function
 ID with the BTF of a module
Reply-To: sashiko-reviews@lists.linux.dev
To: "Anton Protopopov" <a.s.protopopov@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <20261207162225.83915-6-a.s.protopopov@gmail.com>
References: <20261207162225.83915-1-a.s.protopopov@gmail.com>
 <20261207162225.83915-6-a.s.protopopov@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 18:39:37 +0000
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] selftests/bpf: handle_fentry_own_func() never verifies module
  func selection
- [Low] libbpf: NULL passed to qsort() and bsearch() when module has
  zero symbols
--

commit 6155e2f47ce35586beaa352add3a75b3ab18fd5d
Author: Anton Protopopov <a.s.protopopov@gmail.com>

selftests/bpf: Test a vmlinux function ID with the BTF of a module

This commit adds a bpf_fexit_test_ret_ppfile() function taking one argument
to bpf_testmod and adds selftest cases in module_fentry_shadow and
module_attach to verify module function prototype selection and module glob
attachment.

> diff --git a/tools/testing/selftests/bpf/prog_tests/module_attach.c b/too=
ls/testing/selftests/bpf/prog_tests/module_attach.c
> index 92c336333fcb1..9cbb2d0314a46 100644
> --- a/tools/testing/selftests/bpf/prog_tests/module_attach.c
> +++ b/tools/testing/selftests/bpf/prog_tests/module_attach.c
> @@ -179,6 +179,26 @@ void test_module_attach(void)

[ ... ]

> +	/* libbpf must skip the functions of vmlinux which the module doesn't h=
ave */
> +	if (test__start_subtest("handle_fentry_multi_glob")) {
> +#ifdef __x86_64__
> +		test_module_attach_prog("handle_fentry_multi_glob", 0, NULL, 0);
> +#else
> +		printf("%s:SKIP:tracing multi is supported only on x86_64\n", __func__=
);
> +		test__skip();
> +#endif
> +	}

[Severity: Low]
Can the module glob path exercised by handle_fentry_multi_glob pass NULL to
qsort() and bsearch() in libbpf?

In commit "libbpf: Take only functions of a module for a module glob",
collect_btf_func_ids_by_glob() zero-initializes mod_syms and calls
load_module_syms().  If /proc/kallsyms has no matching entries for the modu=
le
(for instance if it is unloaded between BTF lookup and opening
/proc/kallsyms), load_module_syms() returns 0 with syms->cnt =3D=3D 0 and
syms->names =3D=3D NULL:

tools/lib/bpf/libbpf.c:load_module_syms() {
    ...
	qsort(syms->names, syms->cnt, sizeof(*syms->names), avail_func_cmp);
	return 0;
}

tools/lib/bpf/libbpf.c:add_func_id_by_glob() {
    ...
	if (mod_syms &&
	    (btf__find_by_name_kind_own(btf, name, BTF_KIND_FUNC) > 0 ||
	     !bsearch(&name, mod_syms->names, mod_syms->cnt, sizeof(*mod_syms->nam=
es),
		      avail_func_cmp)))
		return 0;
    ...
}

Passing NULL to qsort() or bsearch() is undefined behavior in C11 even when
the element count is 0, and triggers UBSan (-fsanitize=3Dnonnull-attribute)
failures.  Guarding both calls on cnt > 0, as other call sites in libbpf.c
do, avoids this.

[ ... ]

> diff --git a/tools/testing/selftests/bpf/progs/test_module_attach.c b/too=
ls/testing/selftests/bpf/progs/test_module_attach.c
> index 5609e388fb58a..cd832333c2252 100644
> --- a/tools/testing/selftests/bpf/progs/test_module_attach.c
> +++ b/tools/testing/selftests/bpf/progs/test_module_attach.c
> @@ -56,6 +56,32 @@ int BPF_PROG(handle_fentry,
>  	return 0;
>  }
> =20
> +/*
> + * bpf_testmod has a function of its own with the name of a vmlinux func=
tion
> + * of another prototype
> + */
> +SEC("?fentry/bpf_testmod:bpf_fexit_test_ret_ppfile")
> +int BPF_PROG(handle_fentry_own_func, int a)
> +{
> +	return 0;
> +}

[Severity: Medium]
Does handle_fentry_own_func() actually verify that libbpf picked the module
function instead of vmlinux's?

Because parameter a is unused and selftest BPF programs are compiled with
-O2, clang optimizes away the ctx[0] load generated by BPF_PROG().  The
verifier only checks fentry argument count via btf_ctx_access() when the
program reads from r1, so this test passes even against vmlinux's 0-argument
bpf_fexit_test_ret_ppfile() on an unpatched kernel.

Even if handle_fentry_own_func() is changed to read a,
test_module_attach_prog() only checks that load and attach succeed.  Because
bpf_prog_alloc_attr() remaps a vmlinux attach_btf_id to the module's FUNC ID
via btf_remap_func_id() (from commit "bpf: Use the prototype of a module
function for a vmlinux ID"), a load-and-attach-only test would still pass if
libbpf's module-first lookup in commit "libbpf: Look up the functions of a
module first" regressed.  Checking the BTF ID libbpf selected before load
(or reading a and inspecting the selected attach_btf_id) would catch both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207162225.8391=
5-1-a.s.protopopov@gmail.com?part=3D5

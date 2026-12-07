Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662726;
	b=myxLDKzrQNYNuAfFscz/chM2KDka6mXVkRg9ZmwGGuJG+Us12UWktomQ6A25/GOHu0l6
	 aHJtjH84C6uIF68zNihSgV1pwwXlbkeCWJM+e5Fx6J4CfhQ+/BGstT4xyoYWJ2bFI4H92
	 ZR36BNCjeL/3Eo3oKnJnj6t5bpj+gRTuaTcBksrZgHHrg/iNa+tYwRT8bAXLVmOEchgDO
	 RTFb/S5xAXRnOYFgfTNDA9eEZ9eADebgmXJa+PYI++jvpSpAx4eD+hK5eMTJLA+7IR724
	 AcxHvswQR4JWXbz7+REJxnH+B2Go30xoXqyI2C/HwXPUZHXdarN8aM7Zj6K4EuskIEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662726;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=4uXIIxtyXWld82c3XHtFsM3XrgU1DhxxY6wpIzQwF+k=;
	b=vuMhKIkbpVQPImXz5KOi3jRsHlKkGm5PuzGqv1jNeoJ32gw7v1FD0JknoYZRR5cEYBrw
	 PWPgEjsbXNoPRwRlQxTzN8RckPhsWexaWNQrJwQ0YCLVaG4MhViY4pugnJRM3dpJ4EFxN
	 PVi+RooHVtIVw7lZ6pIvBAKjhs2JqwFFVDOK03pCL/9UK7XuHhRHjHXkf/+d6AJYIGw/2
	 ya8dAgOD3EOAIKULVNRMq9ClcldNFPsaBtgIsgC5bQeNJKRwZZlmNG+HwjOh95vdhQj2R
	 k+7T08syk+NgmsmnX5HEPb/HCEYzbuSrJlmYhiqPFC3cYwY0vV2DUt9zb1A7HSEQRkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JP2V0Hmw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38B5E606A31D
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 16:58:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JP2V0Hmw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 014891F00A11;
	Mon,  7 Dec 2026 16:58:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796662725;
	bh=4uXIIxtyXWld82c3XHtFsM3XrgU1DhxxY6wpIzQwF+k=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=JP2V0HmwPXAyDDkm4gUgcIwA0JNweFjQrxb/cndEwpkb6u6lc93up9/PCcoET0m0o
	 mtKH9cVkxYrpFf+utrwKWByzF7K80+2qAkCnQ+r6tQAdRwaxe0KmolzCTIv7zTAlRJ
	 FUIeY2GpVFn7g/WQ8SBak0/u3cWGqTSODtOzliC18GWoEUriWwfJgp9qM9vE4rCgcN
	 bMLl3RT4K+8pKDu41L3xRDWWYGMzHz4ITc3V0gn+l8rP/LHRlErqXWyumCetJ1rBME
	 eqbPwl6A8g0rfX+k0EEO1+M1mmEnkzmG1t37oihtMYaaPjDYjDL6qjLHS6CaSGxAr8
	 pe8XC/uSlN2gA==
Content-Type: multipart/mixed; boundary="===============6540864124363294982=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <d4f893f6b9dc6ebe592ca4b93bbbcfe103cc241f19d778ccd44ae9b315e6b3bc@mail.kernel.org>
In-Reply-To: <20261207162225.83915-6-a.s.protopopov@gmail.com>
References: <20261207162225.83915-6-a.s.protopopov@gmail.com>
Subject: Re: [PATCH v3 bpf-next 5/5] selftests/bpf: Test a vmlinux function ID with the BTF of a module
From: bot+bpf-ci@kernel.org
To: a.s.protopopov@gmail.com,bpf@vger.kernel.org,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,john.fastabend@gmail.com,vmalik@redhat.com
Cc: a.s.protopopov@gmail.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Mon,  7 Dec 2026 16:58:43 +0000 (UTC)

--===============6540864124363294982==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> selftests/bpf: Test a vmlinux function ID with the BTF of a module

TL;DR: Test issue: the handle_fentry_own_func subtest may not detect which
function libbpf picks for single fentry, since the program ignores its
argument and the kernel remaps the ID. Fentry.multi subtests do discriminate.

> diff --git a/tools/testing/selftests/bpf/prog_tests/module_attach.c b/tools/testing/selftests/bpf/prog_tests/module_attach.c
> --- a/tools/testing/selftests/bpf/prog_tests/module_attach.c
> +++ b/tools/testing/selftests/bpf/prog_tests/module_attach.c

[ ... ]

> @@ -179,6 +179,26 @@ void test_module_attach(void)
>  					READ_SZ,
>  					"bpf_testmod:bpf_testmod_test_read", 0);
>  	}
> +	/* libbpf must pick the function of the module, not the one of vmlinux */
> +	if (test__start_subtest("handle_fentry_own_func"))
> +		test_module_attach_prog("handle_fentry_own_func", 0, NULL, 0);

Can this subtest detect which FUNC libbpf picks for the single fentry
case?  The commit message says "Check in module_attach that libbpf takes
the function of the module for "bpf_testmod:bpf_fexit_test_ret_ppfile",
for both fentry and fentry.multi".

The program in progs/test_module_attach.c never uses its argument:

    SEC("?fentry/bpf_testmod:bpf_fexit_test_ret_ppfile")
    int BPF_PROG(handle_fentry_own_func, int a)
    {
            return 0;
    }

BPF_PROG passes (void *)ctx[0] into an always-inline body, so at -O2 that
load is dropped, and the verifier accepts the program against either the
vmlinux prototype (struct file **(void)) or the module one (int (int)).

On this tree the kernel also hides the libbpf choice, because
bpf_prog_alloc_attr() calls btf_remap_func_id(attach_btf, attach_btf_id)
on the module BTF path and swaps a vmlinux FUNC ID for the module's own
FUNC of the same name.

So if find_btf_by_prefix_kind() went back to returning the vmlinux ID, the
load and attach would still succeed and this subtest would stay green.

The fentry.multi subtests do discriminate (two IDs remapped to one target
fail check_dup_ids(), and unresolvable vmlinux names fail with -ENOENT),
so only the single fentry case is affected.

Would reading the argument in the program (for example "sz = a;") make the
subtest fail with the old libbpf choice on kernels without 8457ae0b263b?
Otherwise, should the comment and the commit message drop the claim for
fentry?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/47866788067
--===============6540864124363294982==--

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845776;
	b=gHxKeiBw0mPEYTeSb1jLWIPLRGUiV51eydceu3SPL1bvDjIJX5Ti8JR64dHrxd0ukZj0
	 X8Ru4iSDr//ENlpTrligtIUtDrro0r3Y3EnjmNnJvRoWi/Bc7Std7WrHKl6NA7nEaEGno
	 fRon1CsWFpfXUXEs5LBlyepHIVlF+hUYXlsuiiVLkNSmV/yn12X+z0PR7+x20YWxU9Ovl
	 nCMoohyWyHl8QqUNGySWFldT4UuX2m07mHkMeyYzXBJ9KVE9Naj5IhWvL/yEw+rGsk6E0
	 DpfP3kvPnK6mcH92zk+0vL+CgA5WXh3JP0pWheMZQ0atuiTZF7HC3ZjSIEWQw6otz+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845776;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GCeMcQLTL5wWcovoJcTKHdC3gaXHIgT6Nt93X6O8nak=;
	b=Ouu3w9VufGrEMIGZCa7TeHhE9fuPhE3sA/a/l30akgseLHmgxWzm8Lm5roEyH/GB/xgq
	 X21kR40Rb261zM70YY0ZgTG9ooj/5bjbaONV/QqfUQYkRRY+QS17LNLRkFsbmqFe9W8RN
	 qqArCOf6no2Dwa0Vn8wL72Ia+DqqUUQF2aENf8Og5DC1JIInmsT7cvU+ZpDXacpHlLUMD
	 s0HJ3mj0gsJFWvWDGIe6IPEVKX8VeJvcg3mLm2gJLE+ydCUtEjE47a32aWdVz6e9ZWewC
	 y0TiIe1M810JN17x4Rrlri4tLxtH6Q5MkUaVVqVhtcn51zcVrvJcqKPL2Uz5sOROQ9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aSTIoVSM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E215606A332
	for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 09:36:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aSTIoVSM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC32C1F000D9;
	Mon, 21 Dec 2026 09:36:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797845776;
	bh=GCeMcQLTL5wWcovoJcTKHdC3gaXHIgT6Nt93X6O8nak=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aSTIoVSM8HomJyUSxIHnQWBPA/EtDwjwP2ATknmYl+B8J+LQXJhMUt88rUjBwUNXa
	 iTcWU6S5Vg16nDazzS/hy2lxb1z81k411Eh8BTgIt37oT1Z6I3xMb8iQimSR8t9Yyi
	 nDJimGYyDxWGmAjTTKIDkkfY2JW5TJTsFwi2aG2+Nif2bQVGfepnYT1qkg/7LJWc/i
	 7QlYEu9Dw5mcqGxtBCDd/kzJN+6+bODpe7iPrZ8OaNG8K9r9l4MeSKCKiH/589hSlm
	 7Cju4faNbiIbNX9zVo8VRO/pUMeCuUMRv/IXyao6jGNFTjyFKkoQ8wn3O7HdvvDHSb
	 PcmGATLJPsfVg==
Message-ID: <sashiko-outbox-281348@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] LoongArch: BPF: Advertise JIT support for kfunc
 ret_reg_pair
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yangyang Lian" <lianyangyang@kylinos.cn>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261221092112.602204-1-lianyangyang@kylinos.cn>
References: <20261221092112.602204-1-lianyangyang@kylinos.cn>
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
Date: Mon, 21 Dec 2026 09:36:15 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] selftests/bpf: __loongarch__ guard breaks 32-bit LoongArch
  bpf_testmod build
- [Low] selftests/bpf: LoongArch only enables precision test, skipping
  runtime R0:R2
--

commit 0aa6b9284552049af44bb14688c224b13145c3a1
Author: Yangyang Lian <lianyangyang@kylinos.cn>

LoongArch: BPF: Advertise JIT support for kfunc ret_reg_pair

This commit overrides bpf_jit_supports_kfunc_ret_reg_pair() to return true
on LoongArch, enables the aggregate_ret_kfunc_precise selftest for
LoongArch, and compiles the 16-byte aggregate return kfuncs in bpf_testmod
on LoongArch.

> diff --git a/tools/testing/selftests/bpf/progs/aggregate_ret_kfunc.c b/to=
ols/testing/selftests/bpf/progs/aggregate_ret_kfunc.c
> index 0361a7b42c9b9..c4d27fd8578e0 100644
> --- a/tools/testing/selftests/bpf/progs/aggregate_ret_kfunc.c
> +++ b/tools/testing/selftests/bpf/progs/aggregate_ret_kfunc.c
> @@ -28,7 +28,7 @@ void __kfunc_btf_root(void)
>  }
> =20
>  SEC("tc")
> -__arch_x86_64 __arch_arm64
> +__arch_x86_64 __arch_arm64 __arch_loongarch
>  __load_if_JITed()
>  __success __retval(0)
>  __log_level(2)

[Severity: Low]
Should the other aggregate-return selftests also be enabled on LoongArch?

aggregate_ret_kfunc_precise() only checks verifier acceptance and precision
logs and always returns 0, so it never validates the runtime values returned
in R0 and R2.

The tests that check runtime R0:R2 values (aggregate_ret_kfunc_int128_c_tes=
t()
and aggregate_ret_kfunc_struct_c_test() in verifier_aggregate_ret.c) and the
nine remaining tests in aggregate_ret_kfunc.c are still gated to x86_64 and
arm64.

If __arch_loongarch is added to tests without __load_if_JITed(), note that
get_current_arch() in test_loader.c currently matches defined(__loongarch__)
rather than 64-bit LoongArch only.

> diff --git a/tools/testing/selftests/bpf/test_kmods/bpf_testmod.c b/tools=
/testing/selftests/bpf/test_kmods/bpf_testmod.c
> index 079cb2e6cb3c7..ccd9d4873f1f7 100644
> --- a/tools/testing/selftests/bpf/test_kmods/bpf_testmod.c
> +++ b/tools/testing/selftests/bpf/test_kmods/bpf_testmod.c
> @@ -1169,7 +1169,7 @@ __bpf_kfunc int bpf_kfunc_call_test5(u8 a, u16 b, u=
32 c)
>  	return 0;
>  }
> =20
> -#if defined(__x86_64__) || defined(__aarch64__)
> +#if defined(__x86_64__) || defined(__aarch64__) || defined(__loongarch__)
>  __bpf_kfunc __int128 bpf_kfunc_call_test_i128(u64 a, u64 b)
>  {
>  	return (__int128)(((unsigned __int128)(a + b) << 64) | (a - b));
> @@ -1928,7 +1928,7 @@ BTF_ID_FLAGS(func, bpf_kfunc_call_test2)
>  BTF_ID_FLAGS(func, bpf_kfunc_call_test3)
>  BTF_ID_FLAGS(func, bpf_kfunc_call_test4)
>  BTF_ID_FLAGS(func, bpf_kfunc_call_test5)
> -#if defined(__x86_64__) || defined(__aarch64__)
> +#if defined(__x86_64__) || defined(__aarch64__) || defined(__loongarch__)
>  BTF_ID_FLAGS(func, bpf_kfunc_call_test_i128)
>  BTF_ID_FLAGS(func, bpf_kfunc_call_test_ret_pair)
>  BTF_ID_FLAGS(func, bpf_kfunc_call_test_ret_fastcall, KF_FASTCALL)

[Severity: Medium]
Does defined(__loongarch__) break building bpf_testmod.ko on 32-bit
LoongArch?

Unlike __x86_64__ and __aarch64__, __loongarch__ is defined on both 32-bit
and 64-bit LoongArch.  On CONFIG_32BIT, __int128 is unavailable and
struct prog_test_i128_arg is omitted from bpf_testmod_kfunc.h (guarded by
__SIZEOF_INT128__), so compiling bpf_testmod.ko fails.

LoongArch also only selects HAVE_EBPF_JIT on 64BIT.  Should both guards
use defined(__loongarch64) instead, along with updating the closing #endif
comment?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221092112.6022=
04-1-lianyangyang@kylinos.cn?part=3D1

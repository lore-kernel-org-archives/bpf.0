Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797905700;
	b=HtC79FLYtgiBc1gQN+k4Mc2AHam47vSsDjXE0LiFxkA4IIgjkfhvXlk3EILsxD8J8xsw
	 K7+BifFgzCqDw9LIrZ0fsrkaX0pCJfB24qWlqjrrk2wn3eY5gY8fqPUZKTepdM+jRFL/m
	 PG0PiRH4e5iIYFPy9BL10rhQbFsVhepxSD9EBpAwOW5OK/6E6Vba338h5lnF9cZUgw6rn
	 BOMdDJl3jrQ+j0LUy2sRH9z0swJ2Hh00zHrYgV/2TTMyuWdo7nDULxtEUG44GS3tPROEZ
	 FwfUC/8C4KFIR2yQZmmYahcTbIvWrzOg5UMEBU77cPzOWDAbdBU7Z4lOvg8UohSJKJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797905700;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=X5TnUhPhOpGBrVZtnOHZ74FBukF0ma6lQDwN1/mMeMs=;
	b=2bal2VzYQueLmo5KiSWkemPVXipfM1gCq5p3Fj/TAnNNL5ItHOx+unD+eT/ZEpGJTGWq
	 VrxV2jnESyaQ1jD4J2qwuR/5pw+ztlY2C3I0gYobCpKd2lYL0RQABG7ykeSyHvDyjNf7D
	 onkyMhqN6UPedS9nQuYBe/hbXsamQK1JKbunbzslzrKq0SFrDCJQy6iPuGSnOb6dXhDGi
	 UeM4TwzwRObgmMvWsiuetD1o713W4C1YUTI4qoqVG40TMkDcX5OMcLWpYJ5jWRPzqvYs5
	 5gANUzF5Dyv142XjykS2top3WeD5ESgPcRP3yIulSU+ce3uKmqO8sFsdwonPvMJKQEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="YP0c8Nc/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32BF2606A31A
	for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 02:15:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YP0c8Nc/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE3CC1F000D9;
	Tue, 22 Dec 2026 02:14:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797905700;
	bh=X5TnUhPhOpGBrVZtnOHZ74FBukF0ma6lQDwN1/mMeMs=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=YP0c8Nc/zsL1yd/WJKbxuYTRyuotPqMBTDH7D68/WswlqamUXHDIT4cZ853zQo7UP
	 GxXDH/9VfraLqLIBLUvxPEtLNjTGx+nOsnI/joySk67BoqIS9tpHwBSNm1DVffCf6Z
	 LaZ+Y0VA/VmRjyTefPU+B4fPoi1/neXWWpHANOjCA66T+C2BNEax/sNbLhgG+erOab
	 PgXd0B4XUPkjMK0qKekUkaj0x0voqc90lS4keTGPMlw/u2NbZ8fBcuU6MbLFCoQ3ak
	 fkx5JI1ZZRZ2JH3BejPbsOhnLb2AOXucMEx+vMInC0tWoPNFFDdg5aBVOPTQ7HlpfX
	 HvK/LLBnfuNTg==
Message-ID: <sashiko-outbox-283618@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v2 6/6] selftests/bpf: Test ranges of
 callbacks, ctx fields, rodata and stack
Reply-To: sashiko-reviews@lists.linux.dev
To: "Swarn Priya" <priya13swarn@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <20261222015417.4167978-7-priya13swarn@gmail.com>
References: <20261222015417.4167978-1-priya13swarn@gmail.com>
 <20261222015417.4167978-7-priya13swarn@gmail.com>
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
Date: Tue, 22 Dec 2026 02:14:59 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] selftests/bpf: missing SPEC_V1 guard on unpriv Spectre v1
  failure subtests
--

commit 36ac45f175517f6970ba0e4ac7c1cfebe9fb9a01
Author: Swarn Priya <priya13swarn@gmail.com>

selftests/bpf: Test ranges of callbacks, ctx fields, rodata and stack

This commit adds verifier selftests covering range tracking for callback
indices and array map keys, rewritten context fields, rodata lookups, and
variable-offset stack reads.  Five socket tests also expect rejection when
run with CAP_BPF and without CAP_PERFMON.

> diff --git a/tools/testing/selftests/bpf/progs/verifier_const.c b/tools/t=
esting/selftests/bpf/progs/verifier_const.c
> index e118dbb768bfc..6a54a2ef57361 100644
> --- a/tools/testing/selftests/bpf/progs/verifier_const.c
> +++ b/tools/testing/selftests/bpf/progs/verifier_const.c
> @@ -95,4 +95,32 @@ int BPF_PROG(bprm, struct linux_binprm *bprm)

[ ... ]

> +SEC("socket")
> +__description("rodata: read at a variable offset gets the range of the e=
ntries")
> +__success
> +__caps_unpriv(CAP_BPF) __failure_unpriv
> +__msg_unpriv("invalid access to map value, value_size=3D64 off=3D255 siz=
e=3D1")
> +int rodata_var_off_range(struct __sk_buff *skb)
> +{
> +	return table_64[entries_below_64[skb->len & 15]];
> +}

[Severity: Medium]
Will these CAP_BPF unprivileged subtests fail on architectures where
bpf_jit_bypass_spec_v1() returns true?

bpf_bypass_spec_v1() returns true whenever bpf_jit_bypass_spec_v1() does,
even without CAP_PERFMON.  On LoongArch, bpf_jit_bypass_spec_v1() always
returns true, while can_execute_unpriv() still runs CAP_BPF @unpriv
subtests under default CONFIG_CPU_MITIGATIONS=3Dy.

With env->bypass_spec_v1 still enabled, rodata_var_off_range() loads and
test_progs fails with unexpected_load_success.  The same applies to
ctx_pkt_type_range(), ctx_vlan_present_range(), loop_index_below_nr_loops(),
and array_key_below_max_entries().

Wrapping these __caps_unpriv(CAP_BPF) __failure_unpriv annotations in
#ifdef SPEC_V1, as in verifier_passes.c:string_at_index(), would restrict
them to architectures where Spectre v1 verifier mitigations are active.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222015417.4167=
978-1-priya13swarn@gmail.com?part=3D6

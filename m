Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798205445;
	b=xnDp8V/vlkXHfIMlqrChEQn/3ilAgUtlHKTW+4NjeAJd1EZSU89YyMtZr9pS+Cw8Iy89
	 hF9ShfueRgSGVYfO47MppBON7wPJxjchmEeHBNj7QutqQPpcB5Ok8mQsxiJ5YQzkMxtSQ
	 8YgiOpo9ShUdtyIqgDG4SOqpFdFzTcvrjJTlU54ix/N4WYUyuHCv3X2DNkP2Vd/YwggnV
	 sKC6RcXfw3buPFzHSEj625vKSt2S9sbrsU9Ds2UMVxIkqiPi0stfKWrmGLWwBh4/TwI/o
	 gtDguuA3CIdUp2dhJj5aoUdkAQ06aQX4SgY4kE9UGzN++/AkSkAEZAsN9tR5I6Ny2bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798205445;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZF9geF+ork5xWPmo9n+fsCwIFyPUp5Dgp3AR/c0GLiI=;
	b=gSHiEUXRWX+KL3WuSgQkAohpthrfT0P0GrVgCNcIK/miJJYug9//MzLgbIYehhXDLQwB
	 dPJO5Pps1WoSRGa85T1CE9wD7BvUBHjRUMDuBlFgjBizMZdS2IRBTXhM7S1d/zGm0J9fV
	 xc04Keup4NKIrLTO40+fzUiQa4CZuqNwy2ABYNQC50dqDzM3gqMtPylJtdXy5N/nlMkQF
	 SZ1D5giH3vyJM1gMViZjLyVN8ExDvIjGOpNXwbSb2yw68szY8NCMcx6/l+3bJPytTBU87
	 M9Ijkp0xRY7UwMFTXbUnkURT9UF9cPHPrSJjBYou56PI4HFxgpcA5hql57rpWmEgHKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nuKOboIv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B9B7606A31A
	for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 13:30:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nuKOboIv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D4D4A1F000D9;
	Fri, 25 Dec 2026 13:30:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798205444;
	bh=ZF9geF+ork5xWPmo9n+fsCwIFyPUp5Dgp3AR/c0GLiI=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=nuKOboIvZJe1gfqdv629cucT2d79Fs++Cox50ZfcTcEqPSAL0nIwLj5ozxzdUDBjK
	 O4YKnvmM6J9AmicI3tc0+BQUrjKjdECcQIZTEWT4mg1oS5BUHrFbcm9bnobtVicyCT
	 8SvCsRw3wpy7sj9yQVUIyG5veDjT0poA48+jrmqJHmNRPt5V5NE7Ni86m8j2v6yo8Z
	 pgGzl/ucjJdZ6HCPtnYGWG16es9ReU/3VjZluZHPT2lcdijzptBRUCB4Mx5GbhZ32Y
	 pdcrqqFrM04hraUaantN3VVHeWe1VvCQCeoPFKnArVLL+PbxI3O3ps5kxMlDP3aS3C
	 ZrbBZYtPfsXbg==
Message-ID: <sashiko-outbox-288279@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 14/15] selftests/bpf: Test sizes and loops that
 depend on the packet length
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sebastian Drazsky" <sebastian@sebastiandrazsky.com>, bpf@vger.kernel.org
In-Reply-To: <20261225130949.55536-15-sebastian@sebastiandrazsky.com>
References: <20261225130949.55536-1-sebastian@sebastiandrazsky.com>
 <20261225130949.55536-15-sebastian@sebastiandrazsky.com>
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
Date: Fri, 25 Dec 2026 13:30:44 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] selftests/bpf: verifier_pkt_args unpriv tests lack
  __prepare_priv for kfuncs
- [Medium] selftests/bpf: verifier_pkt_args __failure_unpriv tests lack
  SPEC_V1 guard
- [Medium] selftests/bpf: packet offset and loop tests fail
  unconditionally on LoongArch
--

commit baaac377aeb383140507bfb1060b2d78edca4806
Author: Sebastian Drazsky <sebastian@sebastiandrazsky.com>

selftests/bpf: Test sizes and loops that depend on the packet length

This commit adds BPF verifier selftests covering packet length tracking,
packet-modifying helpers, data_end-bounded loops, related buffer sizes,
and 32-bit packet pointer jumps, along with additional test cases for
verifier_equations.c and verifier_partition.c.

> diff --git a/tools/testing/selftests/bpf/progs/verifier_pkt_args.c b/tool=
s/testing/selftests/bpf/progs/verifier_pkt_args.c
> new file mode 100644
> index 0000000000000..e73deb48d91ca
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/progs/verifier_pkt_args.c
> @@ -0,0 +1,322 @@

[ ... ]

> +struct nf_conn *bpf_xdp_ct_lookup(struct xdp_md *, struct bpf_sock_tuple=
 *, __u32,
> +				  struct bpf_ct_opts___local *, __u32) __ksym;
> +void bpf_ct_release(struct nf_conn *) __ksym;

[ ... ]

> +/* A speculative path can skip the jump, so without CAP_PERFMON it prove=
s nothing */
> +PKT_PROG("tc", no_perfmon_no_const,
> +	 __success __failure_unpriv __msg_unpriv("invalid access to packet")
> +	 __caps_unpriv(CAP_BPF | CAP_NET_ADMIN), AT_INDEX(2, "r0 =3D *(u16 *)(r=
6 + 0);"))
> +PKT_PROG("tc", no_perfmon_const, __success __success_unpriv __caps_unpri=
v(CAP_BPF | CAP_NET_ADMIN),
> +	 "r2 =3D r6; r2 +=3D 4; if r2 > r7 goto 9f; r0 =3D *(u16 *)(r6 + 2);")

[Severity: Medium]
Do no_perfmon_no_const, no_perfmon_const, and mem_sum_no_perfmon below
need __prepare_priv when CONFIG_NF_CONNTRACK=3Dm?

Without __prepare_priv, run_subtest() drops CAP_SYS_ADMIN before calling
bpf_object__load().  Even with autoload disabled on kfunc_size, libbpf
still resolves all non-weak __ksym externs in the object via
bpf_object__resolve_ksym_func_btf_id() -> load_module_btfs(), which fails
with -EPERM on BPF_BTF_GET_NEXT_ID and aborts object loading before the
verifier runs.  Adding __prepare_priv to these three unpriv subtests lets
module BTF resolution happen before capabilities are dropped.

[ ... ]

> +MEM_SUM(mem_sum_no_perfmon,
> +	__success __failure_unpriv __msg_unpriv("invalid access to memory")
> +	__caps_unpriv(CAP_BPF), 63)

[Severity: Medium]
Should the __failure_unpriv expectations on mem_sum_no_perfmon and
no_perfmon_no_const be guarded by #ifdef SPEC_V1?

Pointer equation tracking and refinement are gated on env->bypass_spec_v1
rather than CAP_PERFMON directly.  Because bpf_bypass_spec_v1() also
checks bpf_jit_bypass_spec_v1(), architectures where that returns true
(such as LoongArch, or PowerPC configurations without Spectre v1
mitigations) still prove the pointer bounds without CAP_PERFMON and load
both programs unexpectedly.  Sibling tests such as load_one_of_two_ptrs
in verifier_partition.c wrap their __failure_unpriv checks in
#ifdef SPEC_V1.

[ ... ]

> diff --git a/tools/testing/selftests/bpf/progs/verifier_pkt_loop.c b/tool=
s/testing/selftests/bpf/progs/verifier_pkt_loop.c
> new file mode 100644
> index 0000000000000..ad74548309a6e
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/progs/verifier_pkt_loop.c
> @@ -0,0 +1,681 @@

[ ... ]

> +SEC(sec) __success CLANG_LOOP						\
> +int name(type *ctx)							\
> +{									\
> +	return __##name(ctx, good);					\
> +}									\

[Severity: Medium]
Should the tests that exceed MAX_PKT_PTR_OFF on LoongArch be listed in
DENYLIST.loongarch instead of failing unconditionally in test_progs?

Because MAX_PKT_PTR_OFF is capped at MAX_PACKET_OFF (0xffff) on
LoongArch, the data_end-bounded loop tests here fail verification there.
The same cap also breaks newly added tests in verifier_pkt_len.c
(offset_limit, offset_limit_swapped, far_end, walk, walk_step, and
options) and verifier_pkt_args.c (blocks_then_bytes and
test_another_pointer).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225130949.5553=
6-1-sebastian@sebastiandrazsky.com?part=3D14

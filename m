Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796819407;
	b=a6KP4T8WnCToDyb2X9FVcV9FPxv++ZAQfsO2s4SUa0ruI+6jdybScPueduKGm0wkX+Gh
	 EEx0tX9wTVfarWeyQngQdYDZDTyxZPWklAZvWgVl+oX4AfRTC+ue/So4cUBwes/FQZO5q
	 cgywS51l/1EkFz/v00PK+5FUbx7IsICnxLqTJijvIQ5kcP1sllexF7ltVdX6CHM4R+yu8
	 Z+tOh8l7Cyj0cRN1uk0KgYvROPmvKvgaClOEoyLVvEQSzUAZ4FoSCu+PEC3z3wbpG9sj0
	 eJXDgjZj+9ZYTGtuYCHEn2q1804j174aCjTnI5/nI/o2K1ynEbUar886MsyTIPzOkjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819407;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=7zJHC0pWBkDrZHUZBg7AL8WlwoTpY7+cS0PupVr6mSE=;
	b=mCxrIzIfPf3rKECXpD6anV2BGcggeMOnL9MX9Jn0SLMnPdVVuRrE3jMuI7nmFUus0rRz
	 +BzREpBheEywbCZviiWvl5ysmTu2Gs0MkZosU8/soQ8AyZDOp3NGMH7iLajWk04we8s+Y
	 jIeitRufjcAA4byXfZ8L4Ea59KdVOwDZDSUFsOHZTsaV4k02+hs/mI4UPorpI+R2mmRa6
	 1sG1C+uDtKi33pQIJJ32tto5X4i/Qi8B14wmyVxB7Y/8HDGKhuPUp8NibsmeRFoaBqdvx
	 y7FKn43Q1gNLSlEz9lt0pgR6M4pkXsbMExBZQmr1c8tNIcupVdTHo8diQBmRORYbYFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=condado.dev;
	spf=pass smtp.mailfrom=condado.dev;
	dkim=pass header.d=condado.dev header.i=@condado.dev header.a=rsa-sha256 header.s=protonmail3 header.b=a3ZuxBql;
	arc=none smtp.remote-ip=109.224.244.21
Received: from mail-24421.protonmail.ch (mail-24421.protonmail.ch [109.224.244.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15F85606A31D;
	Wed,  9 Dec 2026 12:30:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15F85606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=condado.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=condado.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=condado.dev header.i=@condado.dev header.a=rsa-sha256 header.s=protonmail3 header.b=a3ZuxBql
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=condado.dev;
	s=protonmail3; t=1796819398; x=1797078598;
	bh=7zJHC0pWBkDrZHUZBg7AL8WlwoTpY7+cS0PupVr6mSE=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=a3ZuxBqlwHadj6rDO7u5zge9M6ae8HngIKwGV37qZU7oN4v21kPn2SG7wJ69n0q3V
	 TWALz3Rl9+mYydnew6m0jSszvHaoFa6oxtttPEDITywIDPEBWI4VodbyVnDIJI83Qp
	 mL3U1w/hk8gZkVMgx1zCkYPh+XK1iCQfsWpDlyyRQvNZBscgbcw+/SR86DKIegbSiq
	 GzDQAD/jmbrVE1mf/VY78FzCzogTxYhD+pTFux8xSJxBm1QdIelxEtR8BD+lPFf9NI
	 0M8c2b4Cv7hgXdXSJF1sY2SI5AC3I5HiZmEetF0PtFDUDuidwMUbxMFvqdclb2e7zv
	 5wKavdc5hb84g==
Date: Wed, 09 Dec 2026 12:29:52 +0000
To: gg@condado.dev
From: =?utf-8?Q?Geyslan_Greg=C3=B3rio?= <gg@condado.dev>
Cc: bpf@vger.kernel.org, Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, Emil Tsalapatis <emil@etsalapatis.com>, Samuel Wu <wusamuel@google.com>, Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, tweek@google.com
Subject: Re: [PATCH bpf-next v2 0/3] libbpf: Load objects with weak typed ksyms on kernels without BTF
Message-ID: <ZsGPdkPp9Rx1AbaszmDgx32Nv-XckpsQbY1p6ZxHj3uGLNlCZy-Yz_SX36hole1PkAbBME2e1Zo-3aE96R6kbg4ZTa9995nXzK1cLy_MPB4=@condado.dev>
In-Reply-To: <20261207-libbpf-weak-typed-ksyms-no-vmlinux-btf-v2-0-92ae7ea3ed1a@condado.dev>
References: <20261207-libbpf-weak-typed-ksyms-no-vmlinux-btf-v2-0-92ae7ea3ed1a@condado.dev>
Feedback-ID: 148305326:user:proton
X-Pm-Message-ID: 26e87a9d5ed2963292ec4e93d68323934a27f6e8
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

v3 fixes both bot findings on v2:

    Patch 2: bpf_object__resolve_externs() turned any error from
        bpf_object__resolve_ksyms_btf_id() into -EINVAL, so a kernel BTF th=
at
        exists but fails to load returned -EINVAL from bpf_object__load().
        v3 loads vmlinux BTF in bpf_object__resolve_externs() and returns
        that error unchanged. With an unreadable, an empty and a garbage
        /sys/kernel/btf/vmlinux, the load now fails with -EACCES, -EIO and
        -4001, as it does without the series.
    Patch 3: the subtest prints why it skips.

v3: https://lore.kernel.org/bpf/20261209-libbpf-weak-typed-ksyms-no-vmlinux=
-btf-v3-0-a2edc9dd0560@condado.dev/

Thanks,
Geyslan



On Monday, December 7th, 2026 at 09:01, Geyslan Greg=C3=B3rio via B4 Relay =
<devnull+gg.condado.dev@kernel.org> wrote:

> A program can declare a kfunc __weak, test it with bpf_ksym_exists() and
> call it only where it exists. On a kernel built without
> CONFIG_DEBUG_INFO_BTF this fails: any typed ksym makes libbpf load
> vmlinux BTF, and the object load fails with -ESRCH even when every
> typed ksym is weak. We hit this with bpf_preempt_disable() and
> bpf_preempt_enable(), declared weak in a tracing program that also runs
> on Ubuntu 20.04 kernels older than 5.4.0-92, which have no BTF.
>=20
> Patch 1 stops kallsyms_cb() from resolving typed ksyms. Without it, a
> weak typed variable that kernel BTF lacks is relocated with BTF id 0
> when the object also has a typeless ksym, and the verifier rejects the
> program. Patch 2 would run into that on every kernel without BTF.
>=20
> Patch 2 has bpf_object__resolve_ksyms_btf_id() load vmlinux BTF itself
> and leave the typed ksyms unresolved when there is none.
> bpf_object__resolve_externs() still rejects an unresolved strong one.
>=20
> Patch 3 adds a ksyms_btf subtest. The test kernel has BTF, so a child
> hides /sys/kernel/btf in its own mount namespace.
>=20
> How this series was made: I wrote it with Claude Code, an LLM coding
> agent. From my instructions it traced the failure, wrote the patches
> and this letter, searched the bpf archive for earlier discussion, and
> built and ran the tests below. I reviewed the code, the tests and the
> results, and I answer for all of it.
>=20
> Tested on x86_64 with the selftests config, in QEMU with the BPF CI
> root filesystem, with libbpf of bpf-next ("base") and with the series:
>=20
> 1. A kernel built without CONFIG_DEBUG_INFO_BTF and a small loader:
>=20
>    object                               base     series
>    the object of patch 3                -ESRCH   loads, ksyms absent
>    weak typed ksyms and CO-RE,          -ESRCH   loads, ksyms absent,
>      btf_custom_path from pahole                 CO-RE read correct
>    the same, no btf_custom_path         -ESRCH   -ESRCH
>    weak and strong typed ksyms          -ESRCH   -ESRCH
>    strong typed ksyms (test_ksyms_btf)  -ESRCH   -ESRCH
>    weak kfunc called without a guard    -ESRCH   verifier rejects it
>    the example of patch 1               -ESRCH   loads
>=20
>    "Error loading vmlinux BTF: -ESRCH" is printed in every case. For
>    the unguarded call the log reads "kfunc 'bpf_rcu_read_lock' is
>    referenced but wasn't resolved".
>=20
> 2. The same kernel built with BTF. Every object loads with both and
>    its ksyms resolve, except the example of patch 1, which base
>    rejects ("pseudo btf_id 0 in ldimm64 isn't KIND_VAR or
>    KIND_FUNC"). With /sys/kernel/btf hidden, the object of patch 3
>    behaves as on the kernel without BTF. With a garbage or an empty
>    /sys/kernel/btf/vmlinux, it fails to load.
>=20
> 3. "./test_progs -d @DENYLIST" on the kernel with BTF, linked
>    statically, with the series and with the same tests on base:
>=20
>      series:  Summary: 894/9278 PASSED, 169 SKIPPED, 4/8 FAILED
>      base:    Summary: 893/9276 PASSED, 170 SKIPPED, 5/9 FAILED
>=20
> The new subtest fails with base and passes with the series.
>    build_id/raw-tp-nofault-paged-out was skipped in the base run and
>    passed in the other. attach_probe/uprobe-lib, file_reader,
>    uprobe_autoattach and three verifier_passes fixups subtests fail in
>    both runs.
>=20
> ---
> Changes in v2:
> - Patch 2: load vmlinux BTF in bpf_object__resolve_ksyms_btf_id() and
>   treat -ESRCH there as no BTF, instead of the enum in
>   obj_needs_vmlinux_btf(). The "Error loading vmlinux BTF" warning
>   stays. (Alexei)
> - Patch 3: one object without CO-RE and one subtest. (Alexei)
>   A missing /sys/kernel/btf no longer fails the subtest. (sashiko)
> - Kernel style for multi-line comments. (Alexei, sashiko)
> - Link to v1: https://lore.kernel.org/r/20261205-libbpf-weak-typed-ksyms-=
no-vmlinux-btf-v1-0-77cc642f7d4b@condado.dev
>=20
> ---
> Geyslan Greg=C3=B3rio (3):
>       libbpf: Do not resolve typed ksyms through kallsyms
>       libbpf: Load objects with weak typed ksyms on kernels without BTF
>       selftests/bpf: Test weak typed ksyms without vmlinux BTF
>=20
>  tools/lib/bpf/libbpf.c                             | 26 ++++-----
>  tools/testing/selftests/bpf/prog_tests/ksyms_btf.c | 65 ++++++++++++++++=
++++++
>  .../selftests/bpf/progs/test_ksyms_weak_no_btf.c   | 33 +++++++++++
>  3 files changed, 111 insertions(+), 13 deletions(-)
> ---
> base-commit: 653033585181fecef93476a030e8b6a4abad65cc
> change-id: 20261205-libbpf-weak-typed-ksyms-no-vmlinux-btf-b19f8c5a8928
>=20
> Best regards,
> --
> Geyslan Greg=C3=B3rio <gg@condado.dev>
>=20
>=20
> 

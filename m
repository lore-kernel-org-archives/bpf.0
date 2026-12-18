Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797623773;
	b=z/+kP2DQoK3uOVauB+vK7ksOz+SLgjtyVkBLKaeS+s5Mnit3rqSvt/LH6qr3rwqXtnOh
	 W7TEh+A2q3h1t53Tzo7w/C+Dfl56p5BIW7yf4lnJOsMsohgcrv6Clk3fRUfcadCBmDoJO
	 G1riK9jjUYeK8zbkvEW1ekd9NpU6MtvP+Mh+rOkGKhiY0JBcb11KNnxGh+oO/wTF5Kh68
	 qPvOWPt/mxQLgeFIXqLdUpY0FZJl3WZVauVq7aqI4s/WglxKP7ZdjLJ1RgwBxdXDiLEZb
	 1dnYPbz48Ewn/wtcxW05tam/Hrq8txO1+pMlY7u2XmjifDZoi8NGj13Mv6oEIsCty6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797623773;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=nK4tBUzE8aA7e3NHWYxxWhxTmcnaVMu2yvjqR2dvbDg=;
	b=IN2+n/xNBan2Zfp20WWfW7VdyW2YEWrIKpXsX3ET+HtNk30XTdD+bnM0GvDK2EAgG8F6
	 a2gX4Nv5mVXmyeQ+pcbWlnkcQIY0Shw5XcoLWfMgnDfHksyh02tNAF7EAlOWVrzGAXYV5
	 go4oWxtLOP4Mj3aSUxuM7hWrCfwKZO+7KXEMLOv8W5swgbvT8aXNYVEraE0CtC2OvrIoY
	 rAVxi+L/WHbEFRmlB44YcB6tYgW+lLJ9K+UUutUxSsFO8n/c8gzymGXLHr1xtmF0UqlXQ
	 YRU6E9+ECo29rnR9DJMRQOOy1GwoD2+FvdC45qxc9I827wMAEzaqheST4fi3PML8yrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=condado.dev;
	spf=pass smtp.mailfrom=condado.dev;
	dkim=pass header.d=condado.dev header.i=@condado.dev header.a=rsa-sha256 header.s=protonmail3 header.b=ffOCLMSI;
	arc=none smtp.remote-ip=109.224.244.118
Received: from mail-244118.protonmail.ch (mail-244118.protonmail.ch [109.224.244.118])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2904606A32E;
	Fri, 18 Dec 2026 19:56:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2904606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=condado.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=condado.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=condado.dev header.i=@condado.dev header.a=rsa-sha256 header.s=protonmail3 header.b=ffOCLMSI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=condado.dev;
	s=protonmail3; t=1797623769; x=1797882969;
	bh=nK4tBUzE8aA7e3NHWYxxWhxTmcnaVMu2yvjqR2dvbDg=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=ffOCLMSIPOYokQzC/ihG8qqhJEPVx8TJHFzwz4hS1Oth5Ef1tiaq24qE+2sA+/yN4
	 tJnDRys1cVeb+i3TTpo8xd5Y5JGKUo9wW7ZQNbru2zuupaqLKkRsqvp6kxreUp0QvV
	 i0VHex2FtHjbOq6ZcqOJdq//hXfI8AB2J/F9WVK8xNPgS5L+wU2lChzmATrsvYYMom
	 nvY5FLV0Aer6rOTVWj/sUzODjA5jFb3XFz1KX65q1nLrPECHbIjYE9wDj4VXN1T3T1
	 yVLkV8M0PFS/Ki/kXr4H9PqF/ZvTGYVskNYKdGhBegefH1RVbzDZQeM+Uh8/10XSBt
	 lV+TZ87eRsRqw==
Date: Fri, 18 Dec 2026 19:56:04 +0000
To: gg@condado.dev
From: =?utf-8?Q?Geyslan_Greg=C3=B3rio?= <gg@condado.dev>
Cc: bpf@vger.kernel.org, Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, Emil Tsalapatis <emil@etsalapatis.com>, Samuel Wu <wusamuel@google.com>, Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, tweek@google.com
Subject: Re: [PATCH bpf-next v3 0/3] libbpf: Load objects with weak typed ksyms on kernels without BTF
Message-ID: <p20xt-95Gb4U144cYVA8D2bTF44Y9xgecAcxfaJVL3Ivb55jGdmW_0W5Cuo1Jq7Qrq_wcVMVi69fzsapbpKaouVtS2tRQ1yG1xrlJ5XUNIQ=@condado.dev>
In-Reply-To: <20261209-libbpf-weak-typed-ksyms-no-vmlinux-btf-v3-0-a2edc9dd0560@condado.dev>
References: <20261209-libbpf-weak-typed-ksyms-no-vmlinux-btf-v3-0-a2edc9dd0560@condado.dev>
Feedback-ID: 148305326:user:proton
X-Pm-Message-ID: 922985467872256e287685d2c0b3263343ab7dcd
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


On Wednesday, December 9th, 2026 at 09:24, Geyslan Greg=C3=B3rio via B4 Rel=
ay <devnull+gg.condado.dev@kernel.org> wrote:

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
> Patch 2 has bpf_object__resolve_externs() load vmlinux BTF before it
> resolves the typed ksyms, and leave them unresolved when there is none.
> It still rejects an unresolved strong one.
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
>    behaves as on the kernel without BTF. With a garbage, an empty or an
>    unreadable /sys/kernel/btf/vmlinux, it fails to load with the same
>    error as on base (-4001, -EIO, -EACCES).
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
> Changes in v3:
> - Patch 2: load vmlinux BTF in bpf_object__resolve_externs() instead of
>   bpf_object__resolve_ksyms_btf_id(). A BTF load error other than
>   -ESRCH now reaches bpf_object__load() unchanged instead of becoming
>   -EINVAL. (sashiko, bpf-ci)
> - Patch 3: print why the subtest skips. (sashiko)
> - Link to v2: https://lore.kernel.org/r/20261207-libbpf-weak-typed-ksyms-=
no-vmlinux-btf-v2-0-92ae7ea3ed1a@condado.dev
>=20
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
>  tools/lib/bpf/libbpf.c                             | 28 +++++----
>  tools/testing/selftests/bpf/prog_tests/ksyms_btf.c | 67 ++++++++++++++++=
++++++
>  .../selftests/bpf/progs/test_ksyms_weak_no_btf.c   | 33 +++++++++++
>  3 files changed, 113 insertions(+), 15 deletions(-)
> ---
> base-commit: 653033585181fecef93476a030e8b6a4abad65cc
> change-id: 20261205-libbpf-weak-typed-ksyms-no-vmlinux-btf-b19f8c5a8928
>=20
> Best regards,
> --
> Geyslan Greg=C3=B3rio <gg@condado.dev>
>=20
Hi,

Gentle ping on this series. It still applies cleanly to bpf-next at
03ab752565f9, on top of Ihor's "libbpf: Resolve kfunc variants by
prototype", and libbpf builds there. That change still leaves an absent
__weak kfunc unresolved with -ESRCH, which is what patch 2 relies on
when the kernel has no BTF.

I can resend it rebased if that helps.

Thanks,
Geyslan

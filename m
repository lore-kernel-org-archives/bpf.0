Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796819044;
	b=P6pyM8Hey6E9V+OcKRvj2WKNbAyYMrvMc3AxnAyLtFqAbmYJ//G0ep8WGJzqYpkkwTs1
	 feORxQHbphHGq5zMlFzTnGa1qddrWKkDFVG4PKBvkNjdfJnD4srG+EyoKiSw3pIndk1h2
	 5GKe7QNUf7KiIhp4XIRzvd+z77aO83jRtpAUrUpH8n0eD0OCJ66nk/P4B4Sy1zW1PmgnN
	 dkkQ1OvzBbQ/ZA6/ndJlCQ+3QqDc8+qU1XPQoke92+CQCIsBqmsWypLV64wc/AD+gk8dh
	 v9zhXniRqP6E7+baCkYtIGl0VmWGpFwslgFOTPq+ZPnhnXblWTZVdF1kmPatPudrXOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819044;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=KWCnAeDcL23iXNOFJ/OmETF6Mk4VVEEfLL5KuF9IZYk=;
	b=ifI/0xfsnMWH2rYOeftr4zcjigrgx3yRv8naZRWxYNyssnbwBhRZWMJe8PKC9i8Y5YM7
	 b1gnoCFQMvkKai2qCiAPbeBGDmSL9Yg4/AI5cZurgnj59B7btx03HDCzFkpI+Wc1zqaNA
	 +WT5PVVOstzRBsQh9NWmraHf1ui8K1/ZiWX5UfVi7QD8kZ6uw0ca3pIsvrBk/oT9xULxi
	 FSvlfmHRPDQYNCRuIGJT+JWiez/palNUXmKiWT8Zpj9o9QNWEUKzIkMdUWskyce0tWQ7L
	 x9vsDpge/ZYBuQ+kTY4MsRC82D+Xu63kpdM+vKcFsgqrP17sf6Gl8NCClSFcV5Cijug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f5Dy3hcL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8A18606A335;
	Wed,  9 Dec 2026 12:24:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f5Dy3hcL
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796819044;
	b=y+GQEoyIueTZ+4ljMPuaszzfoqyuJzrDlPz9S4mN3GuVpZLNmvoXPBmyoVMgcuJkVYDS
	 DhSTZmSFj0zX41s75osi3NEE+eeo8ivSzlZQhN732UpHb4KZkrn0tk/ucBdU+iBRuleJf
	 t6xDEGsRodOwoC47w+3DTbcMRgRxofmiNYKB6sxI7+ii06VjsOXB2l0a3NOK/9XpZh9Ax
	 NXNeJuC/a3vPHW9fOYoxYw4NdU7/Xv+o19VlmO79XEWaiiFXNwqtwjLXh+Jv6KLOF+Dck
	 h6n8nYMtSrhoGfUc5lUQ/y1Rfv8y5MebyCD9VHgnOhKsREfCCiSFhWqQNuu6kY7a2Jw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796819044;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=KWCnAeDcL23iXNOFJ/OmETF6Mk4VVEEfLL5KuF9IZYk=;
	b=HpVd1djVN4/DG/82UjOaZ8e1IiT31MqJ4Jksbpk3PqFzTi45DNj3jSgduZtZiwrgYU1T
	 dzK2rdrYcb7/78it2y+r9Vrq881OwwO0fKbUygSgekrpvBqnlGbM32DIjWt+ThzvxnVyS
	 LR6smPmPY7v5JgYymStRHThgFf+Fl8ZyfMDPJuKUh7wVp6Llt7yAGTL43ky5DAbvpmPH2
	 w+mORB+jw+49CDZ6nReEOY7AytHyPMx1ISCIVUfQ/PrUOmWmQo5k2EfAQ3YaSNncYbOtc
	 bxNZYcyuZEHVjtUMlVd9WcokBgoOrhp6jZ84QVwzwUQWxP8ECnHAcQuMpQHH9QO7FVA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7F3771F0092B;
	Wed,  9 Dec 2026 12:24:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796819044;
	bh=KWCnAeDcL23iXNOFJ/OmETF6Mk4VVEEfLL5KuF9IZYk=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=f5Dy3hcLPx9kIqEt/2WQTFfi+Fe9ekNn1tkNOd8MfWREUylVgiYFTL22myTfZIQrd
	 kp119r1vgVOSQAj11obf+aISH0j4pkYt+MnC5JwpaxKgFJjxZAlTfgJWkmd2sGAw6C
	 71+nijjEcaKaeAIWVD0ZxspXWG1hdr1klKZ382ktfcrrgTiCNH5BrM+4kA6QU0EqkY
	 Ani08LMh71q4opP+UP2/Wcb9dUlW0cerFUhQrqeDIK+m1aLVY2Fc00iCOND9j3RB5b
	 mIM5KiknS/oK0QLr2ALqlE9Lo/JnUAN9NaplkBt+8Ld6nRFRpINwoE8qt78UwEo8GL
	 eR6cHs5jF0yCQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C48A8518F0;
	Wed,  9 Dec 2026 12:24:02 +0000 (UTC)
From: =?utf-8?q?Geyslan_Greg=C3=B3rio_via_B4_Relay?= <devnull+gg.condado.dev@kernel.org>
Subject: [PATCH bpf-next v3 0/3] libbpf: Load objects with weak typed ksyms
 on kernels without BTF
Date: Wed, 09 Dec 2026 09:24:00 -0300
Message-Id: <20261209-libbpf-weak-typed-ksyms-no-vmlinux-btf-v3-0-a2edc9dd0560@condado.dev>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/5XOzU7FIBCG4Vshs+5o4fzQduV9GBf8DJacU2gAs
 c1J7920iYnudD2Z53sfkCl5yjCwBySqPvsYYGCnhoEZVXgn9BYGBqIVVy7aC9691rPDT1I3LOt
 MFm95nTKGiHW6+/CxoC4ONe9dZy6q60UHDYM5kfPLMfQKOxBoKfDWMNAqE+qkghn3oe/b86Ryo
 bT/jj6XmNajsfJD+G9O5diilMZcz8JJe9YvJgarbHyyVI+MKn7C8s+wwBZ7oUiSOpHl6je8bds
 XGiyDUWMBAAA=
X-Change-ID: 20261205-libbpf-weak-typed-ksyms-no-vmlinux-btf-b19f8c5a8928
To: bpf@vger.kernel.org
Cc: Andrii Nakryiko <andrii@kernel.org>, 
 Eduard Zingerman <eddyz87@gmail.com>, 
 Ihor Solodrai <ihor.solodrai@linux.dev>, 
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
 Emil Tsalapatis <emil@etsalapatis.com>, Samuel Wu <wusamuel@google.com>, 
 Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, tweek@google.com, 
 =?utf-8?q?Geyslan_Greg=C3=B3rio?= <gg@condado.dev>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796819042; l=5007;
 i=gg@condado.dev; s=20261205; h=from:subject:message-id;
 bh=dM2zS0zgoVT5mpTY6HiY+8uQRsm5uC3Sx+VSCwkH5uY=;
 b=XGHIXuWuWpkZu75dmJt5wkhc3UTWdVtJKPGGrw7qOgW2JZh9UYT/aDdKmlHEzSLIZrvkGngn8
 Zgl0wTQoUu4AVkJmehK2wz0H7GGlOuQrYAK/82HGNvr5bo8aPsP+u2c
X-Developer-Key: i=gg@condado.dev; a=ed25519;
 pk=iqdtnNU73f31AFToNb/1HhaWgNZlFWKaIzcm7iTVwI4=
X-Endpoint-Received: by B4 Relay for gg@condado.dev/20261205 with
 auth_id=1757
X-Original-From: =?utf-8?q?Geyslan_Greg=C3=B3rio?= <gg@condado.dev>
Reply-To: gg@condado.dev

A program can declare a kfunc __weak, test it with bpf_ksym_exists() and
call it only where it exists. On a kernel built without
CONFIG_DEBUG_INFO_BTF this fails: any typed ksym makes libbpf load
vmlinux BTF, and the object load fails with -ESRCH even when every
typed ksym is weak. We hit this with bpf_preempt_disable() and
bpf_preempt_enable(), declared weak in a tracing program that also runs
on Ubuntu 20.04 kernels older than 5.4.0-92, which have no BTF.

Patch 1 stops kallsyms_cb() from resolving typed ksyms. Without it, a
weak typed variable that kernel BTF lacks is relocated with BTF id 0
when the object also has a typeless ksym, and the verifier rejects the
program. Patch 2 would run into that on every kernel without BTF.

Patch 2 has bpf_object__resolve_externs() load vmlinux BTF before it
resolves the typed ksyms, and leave them unresolved when there is none.
It still rejects an unresolved strong one.

Patch 3 adds a ksyms_btf subtest. The test kernel has BTF, so a child
hides /sys/kernel/btf in its own mount namespace.

How this series was made: I wrote it with Claude Code, an LLM coding
agent. From my instructions it traced the failure, wrote the patches
and this letter, searched the bpf archive for earlier discussion, and
built and ran the tests below. I reviewed the code, the tests and the
results, and I answer for all of it.

Tested on x86_64 with the selftests config, in QEMU with the BPF CI
root filesystem, with libbpf of bpf-next ("base") and with the series:

1. A kernel built without CONFIG_DEBUG_INFO_BTF and a small loader:

   object                               base     series
   the object of patch 3                -ESRCH   loads, ksyms absent
   weak typed ksyms and CO-RE,          -ESRCH   loads, ksyms absent,
     btf_custom_path from pahole                 CO-RE read correct
   the same, no btf_custom_path         -ESRCH   -ESRCH
   weak and strong typed ksyms          -ESRCH   -ESRCH
   strong typed ksyms (test_ksyms_btf)  -ESRCH   -ESRCH
   weak kfunc called without a guard    -ESRCH   verifier rejects it
   the example of patch 1               -ESRCH   loads

   "Error loading vmlinux BTF: -ESRCH" is printed in every case. For
   the unguarded call the log reads "kfunc 'bpf_rcu_read_lock' is
   referenced but wasn't resolved".

2. The same kernel built with BTF. Every object loads with both and
   its ksyms resolve, except the example of patch 1, which base
   rejects ("pseudo btf_id 0 in ldimm64 isn't KIND_VAR or
   KIND_FUNC"). With /sys/kernel/btf hidden, the object of patch 3
   behaves as on the kernel without BTF. With a garbage, an empty or an
   unreadable /sys/kernel/btf/vmlinux, it fails to load with the same
   error as on base (-4001, -EIO, -EACCES).

3. "./test_progs -d @DENYLIST" on the kernel with BTF, linked
   statically, with the series and with the same tests on base:

     series:  Summary: 894/9278 PASSED, 169 SKIPPED, 4/8 FAILED
     base:    Summary: 893/9276 PASSED, 170 SKIPPED, 5/9 FAILED

The new subtest fails with base and passes with the series.
   build_id/raw-tp-nofault-paged-out was skipped in the base run and
   passed in the other. attach_probe/uprobe-lib, file_reader,
   uprobe_autoattach and three verifier_passes fixups subtests fail in
   both runs.

---
Changes in v3:
- Patch 2: load vmlinux BTF in bpf_object__resolve_externs() instead of
  bpf_object__resolve_ksyms_btf_id(). A BTF load error other than
  -ESRCH now reaches bpf_object__load() unchanged instead of becoming
  -EINVAL. (sashiko, bpf-ci)
- Patch 3: print why the subtest skips. (sashiko)
- Link to v2: https://lore.kernel.org/r/20261207-libbpf-weak-typed-ksyms-no-vmlinux-btf-v2-0-92ae7ea3ed1a@condado.dev

Changes in v2:
- Patch 2: load vmlinux BTF in bpf_object__resolve_ksyms_btf_id() and
  treat -ESRCH there as no BTF, instead of the enum in
  obj_needs_vmlinux_btf(). The "Error loading vmlinux BTF" warning
  stays. (Alexei)
- Patch 3: one object without CO-RE and one subtest. (Alexei)
  A missing /sys/kernel/btf no longer fails the subtest. (sashiko)
- Kernel style for multi-line comments. (Alexei, sashiko)
- Link to v1: https://lore.kernel.org/r/20261205-libbpf-weak-typed-ksyms-no-vmlinux-btf-v1-0-77cc642f7d4b@condado.dev

---
Geyslan Gregório (3):
      libbpf: Do not resolve typed ksyms through kallsyms
      libbpf: Load objects with weak typed ksyms on kernels without BTF
      selftests/bpf: Test weak typed ksyms without vmlinux BTF

 tools/lib/bpf/libbpf.c                             | 28 +++++----
 tools/testing/selftests/bpf/prog_tests/ksyms_btf.c | 67 ++++++++++++++++++++++
 .../selftests/bpf/progs/test_ksyms_weak_no_btf.c   | 33 +++++++++++
 3 files changed, 113 insertions(+), 15 deletions(-)
---
base-commit: 653033585181fecef93476a030e8b6a4abad65cc
change-id: 20261205-libbpf-weak-typed-ksyms-no-vmlinux-btf-b19f8c5a8928

Best regards,
-- 
Geyslan Gregório <gg@condado.dev>



Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797973785;
	b=MWklmJ1oJNqCyPSviuDQ82CLnywNE7v1zeZNdCPv9GvI8GQHRmiH6b3atxUBOf6Q04+A
	 Cvasvo783KDsxKKTAFMd04zKFdXJelfsI3bulFY7/vqUFKTa6HpfDW4I7QpTgcYw1MdCf
	 WW6j9Vl81+UQph6B03gVEJydGcNCVDl9VPGJHK6+QOXCZ+mkKrb26JqVWdsa/dNx3c8hV
	 mEVf2VHL7kbovU74VdU1oNqMIe5poWwVyZUOBsJBM5x+wOrhe7Wis2x2Xu7kpUu3NtuzT
	 vxFoHKchGnSIOqooAXPuGmnGTWa4yhFmsOZGDeKWalqakp9bIX+JjDDUiJlyxKl/66g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797973785;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=+Mr6vYucG0FKAnlqw7qGuXVLq7np7Hz+sQa/mF09UiA=;
	b=hr8kKQa+k1YuyJ+nzPHKelzevRC3vVFM//mf8fVmLN/qczMv4YZBo00DI7xaR8YbEms3
	 S+LmD3ybaEND/kfWkho/RZvwMe1qhx54rEQVcUoiB5Mjij/P9IBzcZInW1RLgK9gKgynK
	 OR40o1uFGoTwFAQGzNtmKWpr1AOp2F/tO4L8nW6qjloYWbZhL5e3Tv88wpkg/zE2SmhJx
	 hldsP9NAF6qBdpU4CViYORM/KmjrrOkDVn9pmnxhsITTGfDoKlQMjvgrLDz940tekVgyV
	 d3D2XiCxJDzq6iJF4EQCU5dpD8XrOWbFHPmwVYO0pCO5OHDY2KPIOy7uAFI9UUQt84A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pm.me;
	spf=pass smtp.mailfrom=pm.me;
	dkim=pass header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=Ot8E1VNS;
	arc=none smtp.remote-ip=79.135.106.118
Received: from mail-106118.protonmail.ch (mail-106118.protonmail.ch [79.135.106.118])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38BBB606A31A
	for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 21:09:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38BBB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pm.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pm.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=Ot8E1VNS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pm.me;
	s=protonmail3; t=1797973781; x=1798232981;
	bh=+Mr6vYucG0FKAnlqw7qGuXVLq7np7Hz+sQa/mF09UiA=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=Ot8E1VNSTTTpXSC95cm6quk7Ljl/U7Xrb8xO4bMK9KYTUTC8YGIQk3yh/W7SbCw4/
	 uDEN9PcKCHgvxyMBewYZhNfy2jQQs1T26gZJaQaodeR/M3LgbdMfMLNShl4iDRuUR7
	 E3MDhd4kSguV2UPBtlagzInlHjo3SHkhPUmd4sT+L3V7DZtv1+9NpLmT+61AINkmiO
	 wXn5cbxMmjuJ824sKjE0cU1nwhbTw5ABhQnHSDDzKesGnWl8nPyzCIBvOyixwT1gle
	 vrxuDM4ZZOQcsVk0rRt1KxpFIa17gts+qKYFdPXKGP5p2+tsScX5rN86Ki62KyMyLU
	 Ee3cSXlm3FHsg==
Date: Tue, 22 Dec 2026 21:09:37 +0000
To: bpf@vger.kernel.org
From: Vinicius Sampaio <vldsampaio@pm.me>
Cc: ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, yonghong.song@linux.dev, puranjay@kernel.org, john.fastabend@gmail.com, shuah@kernel.org, linux-kselftest@vger.kernel.org, tangyazhou518@outlook.com, shenghaoyuan0928@163.com, Vinicius Sampaio <vldsampaio@pm.me>
Subject: [PATCH bpf-next v2 2/2] selftests/bpf: Test xlated dumps of signed probe loads
Message-ID: <20261222210905.43708-3-vldsampaio@pm.me>
In-Reply-To: <20261222210905.43708-1-vldsampaio@pm.me>
References: <20261222210905.43708-1-vldsampaio@pm.me>
Feedback-ID: 138063245:user:proton
X-Pm-Message-ID: 46003cf6c3cc920f64be95c50a532aa804da1c76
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

Check that translated instruction dumps show BPF_MEMSX instead of the
internal BPF_PROBE_MEMSX and BPF_PROBE_MEM32SX modes.

Add __xlated checks to the arena signed load test and a new test for
regular signed probe loads. Both cover 8-bit, 16-bit and 32-bit loads.

Co-developed-by: Yazhou Tang <tangyazhou518@outlook.com>
Signed-off-by: Yazhou Tang <tangyazhou518@outlook.com>
Co-developed-by: Shenghao Yuan <shenghaoyuan0928@163.com>
Signed-off-by: Shenghao Yuan <shenghaoyuan0928@163.com>
Signed-off-by: Vinicius Sampaio <vldsampaio@pm.me>
---
 .../selftests/bpf/progs/verifier_ldsx.c       | 39 +++++++++++++++++++
 1 file changed, 39 insertions(+)

diff --git a/tools/testing/selftests/bpf/progs/verifier_ldsx.c b/tools/test=
ing/selftests/bpf/progs/verifier_ldsx.c
index acf4f0471e4c..e398a8076dc5 100644
--- a/tools/testing/selftests/bpf/progs/verifier_ldsx.c
+++ b/tools/testing/selftests/bpf/progs/verifier_ldsx.c
@@ -1,8 +1,10 @@
 // SPDX-License-Identifier: GPL-2.0
=20
+#include <stdbool.h>
 #include <linux/bpf.h>
 #include <bpf/bpf_helpers.h>
 #include "bpf_misc.h"
+#include "bpf_kfuncs.h"
 #include <bpf_arena_common.h>
=20
 #if (defined(__TARGET_ARCH_arm64) || defined(__TARGET_ARCH_x86) || \
@@ -266,6 +268,12 @@ struct {
 SEC("syscall")
 __description("Arena LDSX Disasm")
 __success
+__xlated(": r8 =3D *(s32 *)(r0 +16)")
+__xlated(": r8 =3D *(s16 *)(r0 +24)")
+__xlated(": r8 =3D *(s8 *)(r0 +32)")
+__xlated(": r9 =3D *(s32 *)(r1 +16)")
+__xlated(": r9 =3D *(s16 *)(r1 +24)")
+__xlated(": r9 =3D *(s8 *)(r1 +32)")
 __arch_x86_64
 __jited("movslq=090x10(%rax,%r12), %r14")
 __jited("movswq=090x18(%rax,%r12), %r14")
@@ -453,9 +461,40 @@ __naked void arena_ldsx_s32(void *ctx)
 =09);
 }
=20
+SEC("socket")
+__description("Signed probe loads disasm")
+__success
+__arch_x86_64
+__arch_arm64
+__arch_riscv64
+__arch_s390x
+__arch_loongarch
+__xlated(": r1 =3D *(s32 *)(r0 +0)")
+__xlated(": r2 =3D *(s16 *)(r0 +0)")
+__xlated(": r3 =3D *(s8 *)(r0 +0)")
+__naked void probe_memsx(void)
+{
+=09asm volatile (
+=09"r1 =3D 0;"
+=09"r2 =3D 0;"
+=09"call %[bpf_rdonly_cast];"
+=09"r1 =3D *(s32 *)(r0 + 0);"
+=09"r2 =3D *(s16 *)(r0 + 0);"
+=09"r3 =3D *(s8 *)(r0 + 0);"
+=09"r0 =3D r1;"
+=09"r0 +=3D r2;"
+=09"r0 +=3D r3;"
+=09"exit;"
+=09:
+=09: __imm(bpf_rdonly_cast)
+=09: __clobber_all
+=09);
+}
+
 /* to retain debug info for BTF generation */
 void kfunc_root(void)
 {
+=09bpf_rdonly_cast(0, 0);
 =09bpf_arena_alloc_pages(0, 0, 0, 0, 0);
 }
=20
--=20
2.56.1



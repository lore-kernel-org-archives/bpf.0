Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.119
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587083;
	b=NpWJP87lX3NnwNNgujZGmdW0IKHljekyXPL6TFrFm3YVk7rtetAVcRYXNRPzv4FC+Qi7
	 SsyiicO9axAr6RA9olIKJNCAYNo4bg4i4uUEHCBug6mLl1qeoHRrLXT65Z+MlHn1hvDN9
	 wp6OVipXNwj7fZuGrQgi0edLSomDqCQPlOJddFSYTtfarjsIX5BGkAG5XAU0tmSKjjolj
	 9bMuJO7hkgq9BjL/trhYQUcTt2OFMn/prX4kmhcOG2eJ3jvrLtMcOdaUNupGYEbd0ySXa
	 5NZ3bDMlgyvn4LM7wOZAS85RN2XPum4nU50jEgTTD5vCixoFo1rT9yWMOwimlPsnMPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587083;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=g96GGQgIS71HNe8kOdHZxq1BbfOweZoL8HJW9ht7AFE=;
	b=hUotkLniKzBtvGolx56kAf3C/oCaW0g1GluPYmUs239mv4BGU0InAsWwAxKWX7XhjVsO
	 ztnn8QTQDIWVaflR8p5MmDOPidGQniZHFDtsvrnS0+Cq0GWPRKp4Em+MGPqu/zOpH848H
	 5pCr7UwABHHkpKLl7Y5fAffo3T6SfhOGJe9D8c2KGyqrtIr/pYU/ii1uqlf0bOSEDenvr
	 xOmbNmMYMuybPbkWPSykDldIl4VlMx53/XbI7aBqiR11e5dpQUPeh1b5Zbbrg0NVB0ncd
	 tJF4o9StrF0czf1l6tajlwE3rly3zfQ7zSRrTYpQPDJmPE/Flc1xvZNDmQN7OX2xwNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pm.me;
	spf=pass smtp.mailfrom=pm.me;
	dkim=pass header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=fKlqzS2v;
	arc=none smtp.remote-ip=79.135.106.119
Received: from mail-106119.protonmail.ch (mail-106119.protonmail.ch [79.135.106.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1D85606A32D;
	Fri, 18 Dec 2026 09:44:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1D85606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pm.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pm.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=fKlqzS2v
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pm.me;
	s=protonmail3; t=1797587080; x=1797846280;
	bh=g96GGQgIS71HNe8kOdHZxq1BbfOweZoL8HJW9ht7AFE=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=fKlqzS2vNe2Yip8W2ov6v5NQl7PExDzASN0qDhaCsNY8X2lvwy7vYYmb1oiYZa+Dd
	 JQFQDt+qUOdKFBWeoZXA5w3JgAG3E9npeUMqo0Ksfoj1Jnr7Ugght9Rn6Zq4riCcXH
	 s8Su+7gzzwWVfOCksOaWHhhjUf5x2DXYoH8NYNve+mhqn7sJUqLOnsClSOFy/lUdz7
	 JiKoNSKIT1ChmAgbo7mqbbc4OVMijLU7qSGP9dFrubx6gvqVtHsOD9dhNBF80GUvbJ
	 C86K2TzdM2wITvdCs4Qg1+avYMk4aLBBrTIlErAEiQkh+1eAPete6NRnfvrMy2ZsNt
	 1n3Ba6X9AxZZA==
Date: Fri, 18 Dec 2026 09:44:37 +0000
To: bpf@vger.kernel.org
From: Vinicius Sampaio <vldsampaio@pm.me>
Cc: ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, yonghong.song@linux.dev, puranjay@kernel.org, john.fastabend@gmail.com, shuah@kernel.org, linux-kselftest@vger.kernel.org, tangyazhou518@outlook.com, shenghaoyuan0928@163.com, Vinicius Sampaio <vldsampaio@pm.me>
Subject: [RFC PATCH bpf-next 2/4] selftests/bpf: Test xlated dumps of signed probe loads
Message-ID: <20261218094419.1352408-3-vldsampaio@pm.me>
In-Reply-To: <20261218094419.1352408-1-vldsampaio@pm.me>
References: <20261218094419.1352408-1-vldsampaio@pm.me>
Feedback-ID: 138063245:user:proton
X-Pm-Message-ID: 635f74fde0c598ddad67eb6bec99dfcf9bf3c583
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

Check that translated instruction dumps expose BPF_MEMSX instead of the
internal BPF_PROBE_MEMSX and BPF_PROBE_MEM32SX modes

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



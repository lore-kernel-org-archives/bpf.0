Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.121
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797973780;
	b=oI8o6GGfYEA8McN1/liabUsimG0l9ull53mMq0/y9eWkubcGhWrHFoALafdd801P6c5M
	 WFvDsxAnR4WgbS6bMSlKT2Rs14gOuhZ1mEfB+7Me+QMU0tBrmBbLoYY0Tuw/0nzFy1z1c
	 N7dyFa3hw6205oHBselvQvkTvrUKG3qKYdm6fNdexidOjpIg/qCQuYZ9ZMEgOa2wcxQkU
	 bZm1RXS3XRQvn81Hl8WpIGD8H2xcXieNWh1f3khrlSGdQPRsYUtrivlAJl2q3E+l7n8sC
	 c+pDpudTN59RpHLCtiQYq0ArbGNqDu8ygg+IU0c4/qTzQAC2lP1z/FhRx1YsGySgIhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797973780;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=pHX5WETWAhjnB/oH0fQZ19rfZOQrdk9bZ35gMPTXV5M=;
	b=ATuMT5HTe0fm4QNxFp43SsYaZ+YAXKuS528T1sm8CYahbP3ZFDvNYN71Y6bVwSMwp5Vc
	 h1MhYkhv4mRavbfb+MkhaTe0CoThRWpxe1qDt4MoTmUHgmRTWsKZdJEFNBBD+x7QhYBgq
	 OlrxCdO2YKcEF7q2Vpbdgzh7p9zp2ENkaKQm5FG9nTu0m0cKnGHgc9cu0mPYy8qf4Autr
	 LPmx3lIoZaNtF4h6eq4B47/3gDs0w6vM37xc0JRlBh7Yk2Yf4/VXcvgFKzwHFgYlBYtM1
	 fjkqrfwgW/4oSzP3xhHLIQra0zBuM8VlfzCaAgh8Sf+YJPiYaVPLZYTsSVPTpK93Rcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pm.me;
	spf=pass smtp.mailfrom=pm.me;
	dkim=pass header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=qD4nC7Pz;
	arc=none smtp.remote-ip=79.135.106.121
Received: from mail-106121.protonmail.ch (mail-106121.protonmail.ch [79.135.106.121])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DE3A606A31A;
	Tue, 22 Dec 2026 21:09:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DE3A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pm.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pm.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=qD4nC7Pz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pm.me;
	s=protonmail3; t=1797973777; x=1798232977;
	bh=pHX5WETWAhjnB/oH0fQZ19rfZOQrdk9bZ35gMPTXV5M=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=qD4nC7PzrV0pOSCz7rcztuol0BY4g7h3SjIr7QFpSivQC7Sry19UfLprHSFGkuuou
	 5/L3QXK9rRc0Ca1YtcRqpe3AOQ0JPcpk8fpUY1v/+4EQgWthnZ/FnkGovptPLOr2GS
	 CHuz0ghl/RAXmqtHyIiD/RAAIy2QwfhldjBm0cUBpKGvXfBnN0hqGihLFpyCJnVZZs
	 /oE6n+24OahcCF1XfhfbVswJwGuhnJeD1s5X+tvjZL2mnrEOJBUV9bNO1L8/hGwCuK
	 zt7bYAraL7cpCKtCKioInMSkCxPhv9NbtegFZ8bwWp4u2KH0yoGUfEEdcTYKibBy8r
	 FkkF+V/Xg8/hg==
Date: Tue, 22 Dec 2026 21:09:33 +0000
To: bpf@vger.kernel.org
From: Vinicius Sampaio <vldsampaio@pm.me>
Cc: ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, yonghong.song@linux.dev, puranjay@kernel.org, john.fastabend@gmail.com, shuah@kernel.org, linux-kselftest@vger.kernel.org, tangyazhou518@outlook.com, shenghaoyuan0928@163.com, Vinicius Sampaio <vldsampaio@pm.me>
Subject: [PATCH bpf-next v2 1/2] bpf: Normalize probe loads and atomics in xlated dumps
Message-ID: <20261222210905.43708-2-vldsampaio@pm.me>
In-Reply-To: <20261222210905.43708-1-vldsampaio@pm.me>
References: <20261222210905.43708-1-vldsampaio@pm.me>
Feedback-ID: 138063245:user:proton
X-Pm-Message-ID: bdd415870d88c9f1df27a81fe09ac64026afb874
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

bpf_insn_prepare_dump() converts internal probe memory access modes back
to the modes that userspace knows before exposing translated
instructions through BPF_OBJ_GET_INFO_BY_FD.

Signed probe loads and probe atomics were not converted. As a result,
userspace tools could see kernel-internal opcodes instead of the
instructions that were passed to BPF_PROG_LOAD.

For signed probe loads, bpftool displayed:

  3: BUG_ldx_41
  4: BUG_ldx_49
  5: BUG_ldx_51

After the conversion, the same instructions appear as:

  3: (81) r1 =3D *(s32 *)(r0 +0)
  4: (89) r2 =3D *(s16 *)(r0 +0)
  5: (91) r3 =3D *(s8 *)(r0 +0)

Convert BPF_PROBE_MEMSX and BPF_PROBE_MEM32SX back to BPF_MEMSX, and
BPF_PROBE_ATOMIC back to BPF_ATOMIC.

Remove the probe prefix and BPF_PROBE_ATOMIC handling from
print_bpf_insn() because normalized dumps no longer reach that code with
these internal modes.

Fixes: 1f9a1ea821ff ("bpf: Support new sign-extension load insns")
Fixes: d503a04f8bc0 ("bpf: Add support for certain atomics in bpf_arena to =
x86 JIT")
Fixes: a91ae3c89311 ("bpf, x86: Add support for signed arena loads")

Co-developed-by: Yazhou Tang <tangyazhou518@outlook.com>
Signed-off-by: Yazhou Tang <tangyazhou518@outlook.com>
Co-developed-by: Shenghao Yuan <shenghaoyuan0928@163.com>
Signed-off-by: Shenghao Yuan <shenghaoyuan0928@163.com>
Signed-off-by: Vinicius Sampaio <vldsampaio@pm.me>
---
 kernel/bpf/disasm.c                           | 29 +++++++++----------
 kernel/bpf/syscall.c                          | 18 ++++++++----
 .../selftests/bpf/progs/verifier_zext.c       |  2 +-
 3 files changed, 26 insertions(+), 23 deletions(-)

diff --git a/kernel/bpf/disasm.c b/kernel/bpf/disasm.c
index ffde0a46841d..9b460c097db0 100644
--- a/kernel/bpf/disasm.c
+++ b/kernel/bpf/disasm.c
@@ -8,7 +8,6 @@
 #include "disasm.h"
=20
 /* Only defined by the non-UAPI linux/filter.h, which this file cannot use=
. */
-#define BPF_PROBE_ATOMIC 0xe0
 #define BPF_ATOMIC_LOCAL 0x1000
 #define BPF_CANCEL_GOTO 2
 #define BPF_CANCEL_EXIT 2
@@ -261,9 +260,7 @@ void print_bpf_insn(const struct bpf_insn_cbs *cbs,
 =09=09=09=09insn->imm);
 =09=09}
 =09} else if (class =3D=3D BPF_STX) {
-=09=09const char *probe_pfx =3D BPF_MODE(insn->code) =3D=3D BPF_PROBE_ATOM=
IC ? "probe " : "";
-=09=09bool atomic =3D BPF_MODE(insn->code) =3D=3D BPF_ATOMIC ||
-=09=09=09      BPF_MODE(insn->code) =3D=3D BPF_PROBE_ATOMIC;
+=09=09bool atomic =3D BPF_MODE(insn->code) =3D=3D BPF_ATOMIC;
=20
 =09=09if (BPF_MODE(insn->code) =3D=3D BPF_MEM)
 =09=09=09verbose(cbs->private_data, "(%02x) *(%s *)(r%d %+d) =3D r%d",
@@ -280,8 +277,8 @@ void print_bpf_insn(const struct bpf_insn_cbs *cbs,
 =09=09else if (atomic &&
 =09=09=09 (insn->imm =3D=3D BPF_ADD || insn->imm =3D=3D BPF_AND ||
 =09=09=09  insn->imm =3D=3D BPF_OR || insn->imm =3D=3D BPF_XOR)) {
-=09=09=09verbose(cbs->private_data, "(%02x) %slock *(%s *)(r%d %+d) %s r%d=
",
-=09=09=09=09insn->code, probe_pfx,
+=09=09=09verbose(cbs->private_data, "(%02x) lock *(%s *)(r%d %+d) %s r%d",
+=09=09=09=09insn->code,
 =09=09=09=09bpf_ldst_string[BPF_SIZE(insn->code) >> 3],
 =09=09=09=09insn->dst_reg, insn->off,
 =09=09=09=09bpf_alu_string[BPF_OP(insn->imm) >> 4],
@@ -291,33 +288,33 @@ void print_bpf_insn(const struct bpf_insn_cbs *cbs,
 =09=09=09    insn->imm =3D=3D (BPF_AND | BPF_FETCH) ||
 =09=09=09    insn->imm =3D=3D (BPF_OR | BPF_FETCH) ||
 =09=09=09    insn->imm =3D=3D (BPF_XOR | BPF_FETCH))) {
-=09=09=09verbose(cbs->private_data, "(%02x) %sr%d =3D atomic%s_fetch_%s((%=
s *)(r%d %+d), r%d)",
-=09=09=09=09insn->code, probe_pfx, insn->src_reg,
+=09=09=09verbose(cbs->private_data, "(%02x) r%d =3D atomic%s_fetch_%s((%s =
*)(r%d %+d), r%d)",
+=09=09=09=09insn->code, insn->src_reg,
 =09=09=09=09BPF_SIZE(insn->code) =3D=3D BPF_DW ? "64" : "",
 =09=09=09=09bpf_atomic_alu_string[BPF_OP(insn->imm) >> 4],
 =09=09=09=09bpf_ldst_string[BPF_SIZE(insn->code) >> 3],
 =09=09=09=09insn->dst_reg, insn->off, insn->src_reg);
 =09=09} else if (atomic && insn->imm =3D=3D BPF_CMPXCHG) {
-=09=09=09verbose(cbs->private_data, "(%02x) %sr0 =3D atomic%s_cmpxchg((%s =
*)(r%d %+d), r0, r%d)",
-=09=09=09=09insn->code, probe_pfx,
+=09=09=09verbose(cbs->private_data, "(%02x) r0 =3D atomic%s_cmpxchg((%s *)=
(r%d %+d), r0, r%d)",
+=09=09=09=09insn->code,
 =09=09=09=09BPF_SIZE(insn->code) =3D=3D BPF_DW ? "64" : "",
 =09=09=09=09bpf_ldst_string[BPF_SIZE(insn->code) >> 3],
 =09=09=09=09insn->dst_reg, insn->off,
 =09=09=09=09insn->src_reg);
 =09=09} else if (atomic && insn->imm =3D=3D BPF_XCHG) {
-=09=09=09verbose(cbs->private_data, "(%02x) %sr%d =3D atomic%s_xchg((%s *)=
(r%d %+d), r%d)",
-=09=09=09=09insn->code, probe_pfx, insn->src_reg,
+=09=09=09verbose(cbs->private_data, "(%02x) r%d =3D atomic%s_xchg((%s *)(r=
%d %+d), r%d)",
+=09=09=09=09insn->code, insn->src_reg,
 =09=09=09=09BPF_SIZE(insn->code) =3D=3D BPF_DW ? "64" : "",
 =09=09=09=09bpf_ldst_string[BPF_SIZE(insn->code) >> 3],
 =09=09=09=09insn->dst_reg, insn->off, insn->src_reg);
 =09=09} else if (atomic && insn->imm =3D=3D BPF_LOAD_ACQ) {
-=09=09=09verbose(cbs->private_data, "(%02x) %sr%d =3D load_acquire((%s *)(=
r%d %+d))",
-=09=09=09=09insn->code, probe_pfx, insn->dst_reg,
+=09=09=09verbose(cbs->private_data, "(%02x) r%d =3D load_acquire((%s *)(r%=
d %+d))",
+=09=09=09=09insn->code, insn->dst_reg,
 =09=09=09=09bpf_ldst_string[BPF_SIZE(insn->code) >> 3],
 =09=09=09=09insn->src_reg, insn->off);
 =09=09} else if (atomic && insn->imm =3D=3D BPF_STORE_REL) {
-=09=09=09verbose(cbs->private_data, "(%02x) %sstore_release((%s *)(r%d %+d=
), r%d)",
-=09=09=09=09insn->code, probe_pfx,
+=09=09=09verbose(cbs->private_data, "(%02x) store_release((%s *)(r%d %+d),=
 r%d)",
+=09=09=09=09insn->code,
 =09=09=09=09bpf_ldst_string[BPF_SIZE(insn->code) >> 3],
 =09=09=09=09insn->dst_reg, insn->off, insn->src_reg);
 =09=09} else {
diff --git a/kernel/bpf/syscall.c b/kernel/bpf/syscall.c
index 596d85c3dd4b..2ec5c6b01558 100644
--- a/kernel/bpf/syscall.c
+++ b/kernel/bpf/syscall.c
@@ -5389,15 +5389,21 @@ static struct bpf_insn *bpf_insn_prepare_dump(const=
 struct bpf_prog *prog,
 =09=09=09=09insns[i].imm =3D 0;
 =09=09=09continue;
 =09=09}
-=09=09if (BPF_CLASS(code) =3D=3D BPF_LDX && BPF_MODE(code) =3D=3D BPF_PROB=
E_MEM) {
-=09=09=09insns[i].code =3D BPF_LDX | BPF_SIZE(code) | BPF_MEM;
-=09=09=09continue;
-=09=09}
=20
-=09=09if ((BPF_CLASS(code) =3D=3D BPF_LDX || BPF_CLASS(code) =3D=3D BPF_ST=
X ||
-=09=09     BPF_CLASS(code) =3D=3D BPF_ST) && BPF_MODE(code) =3D=3D BPF_PRO=
BE_MEM32) {
+=09=09switch (BPF_CLASS(code) | BPF_MODE(code)) {
+=09=09case BPF_LDX | BPF_PROBE_MEM:
+=09=09case BPF_LDX | BPF_PROBE_MEM32:
+=09=09case BPF_STX | BPF_PROBE_MEM32:
+=09=09case BPF_ST | BPF_PROBE_MEM32:
 =09=09=09insns[i].code =3D BPF_CLASS(code) | BPF_SIZE(code) | BPF_MEM;
 =09=09=09continue;
+=09=09case BPF_LDX | BPF_PROBE_MEMSX:
+=09=09case BPF_LDX | BPF_PROBE_MEM32SX:
+=09=09=09insns[i].code =3D BPF_LDX | BPF_SIZE(code) | BPF_MEMSX;
+=09=09=09continue;
+=09=09case BPF_STX | BPF_PROBE_ATOMIC:
+=09=09=09insns[i].code =3D BPF_STX | BPF_SIZE(code) | BPF_ATOMIC;
+=09=09=09continue;
 =09=09}
=20
 =09=09if (code !=3D (BPF_LD | BPF_IMM | BPF_DW))
diff --git a/tools/testing/selftests/bpf/progs/verifier_zext.c b/tools/test=
ing/selftests/bpf/progs/verifier_zext.c
index 9fce1dd8ef7b..60cfbe98b43e 100644
--- a/tools/testing/selftests/bpf/progs/verifier_zext.c
+++ b/tools/testing/selftests/bpf/progs/verifier_zext.c
@@ -360,7 +360,7 @@ __naked void arena_ptr(void)
  */
 SEC("socket")
 __success
-__xlated("probe r0 =3D atomic_cmpxchg((u32 *)(r1 +0), r0, r2)")
+__xlated("r0 =3D atomic_cmpxchg((u32 *)(r1 +0), r0, r2)")
 __xlated("w0 =3D w0")
 __naked void zext_arena_cmpxchg32(void)
 {
--=20
2.56.1



Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587092;
	b=OS3tqPn6mBEWnTTEIJMcn79N22rWsoWTuDI0EQTFmj2VcKVH2TdXwpioZ+QnLJfRA+U9
	 GInz/Ey7v58Dwan6N1jheDUwdLzX4wSnj4xlcstbojxaKOqtsFDKRtBk9bRB7IMHbNdhz
	 Tqu4Y99VbEfRKZF+DFGKeLCKd3klzXL/dcY6uC2OAojNIRgm1goX2MutMwhF8bf0q4x0V
	 ixaeT/cvmgbGtefUVc7S/juX0krTcaclpjV7uPp0YVe1rQzDaazQfphDaZcvZUqNiz9AT
	 WKO1kZDiNm2GRV9fJpR+f5Mw0O7eKuI5DiETBvnhJBPHnbEMpg0ctLx4mq3kH9oKlYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587092;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=PM6ErNi8t2Sv1QAZogyH5W9gHT2OLA7ggI1dafDiahg=;
	b=q1k6M9DlXirEXPnCpAKZ8SYHJfc8mhmrF9FNlpBWFd//duS7zaEv8jwE2CWruuRAwciF
	 t5SiITga35clpPqe4Xq/YynuWsFZxM64G2AYhLug4BEs2UoAVGJQMAFnFpUHvO/s8p3hh
	 F8u2EBzAW8+/LcM8EnXsJtclCnJ1Z2aGPKnFe2TKyldGZmuHpVLXpwnjhodwj3SptuoQl
	 0/MZM3oRSGwx0SvY0NyCbywVsQRsTYnMweH1dfrtbQoTAZB8FCyq0IX7UpWdsa2nfCfKm
	 rvSuD/UOTdCIcpTg21MvjTo6QzcwYwWZM7RZidHAVDf/TnY8pYFQjuW45Kl0yJ3Lw/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pm.me;
	spf=pass smtp.mailfrom=pm.me;
	dkim=pass header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=I3qsewkj;
	arc=none smtp.remote-ip=185.70.43.22
Received: from mail-4322.protonmail.ch (mail-4322.protonmail.ch [185.70.43.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58331606A32E;
	Fri, 18 Dec 2026 09:44:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58331606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pm.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pm.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=I3qsewkj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pm.me;
	s=protonmail3; t=1797587089; x=1797846289;
	bh=PM6ErNi8t2Sv1QAZogyH5W9gHT2OLA7ggI1dafDiahg=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=I3qsewkjZ2+uu4Q1ThtmY9PaLc9ndUvN/Zp+HjpvFxrvEjmQ0CLi3yXCtqUnCacWn
	 I/iLP0fmB62biMeTzltVbvl6v6UeFgHtKEz6EqrtaScBbm1tLwVODsHt7FqpKM0Zi8
	 BKVNYsgwODqfRwSfK4c2RpDksO9k+ZUTFDfKfktDq15hWYPJd1qu6wWX/6YKCpqNGI
	 TaZHOovxhECo+cPWypn9ekmO83I9LR9Xq7YJxFD4qAFMAwdVCyJSu4nKnpWqOsiK1f
	 QFa4kaMT5B/p8TcFFmsww7I7SaImCwU4o0KJjIHtpadwpxUCw5xJVsVm0UKnJBc3gM
	 iotWomJ+Ak+Rw==
Date: Fri, 18 Dec 2026 09:44:46 +0000
To: bpf@vger.kernel.org
From: Vinicius Sampaio <vldsampaio@pm.me>
Cc: ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, yonghong.song@linux.dev, puranjay@kernel.org, john.fastabend@gmail.com, shuah@kernel.org, linux-kselftest@vger.kernel.org, tangyazhou518@outlook.com, shenghaoyuan0928@163.com, Vinicius Sampaio <vldsampaio@pm.me>
Subject: [RFC PATCH bpf-next 4/4] selftests/bpf: Test xlated dumps of probe atomics
Message-ID: <20261218094419.1352408-5-vldsampaio@pm.me>
In-Reply-To: <20261218094419.1352408-1-vldsampaio@pm.me>
References: <20261218094419.1352408-1-vldsampaio@pm.me>
Feedback-ID: 138063245:user:proton
X-Pm-Message-ID: caf3ce7ff0bda996f911e82fc61bf29b033a1e45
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

Check that translated instruction dumps expose BPF_ATOMIC instead
of the internal BPF_PROBE_ATOMIC mode for arena atomics.

Signed-off-by: Vinicius Sampaio <vldsampaio@pm.me>
---
 .../selftests/bpf/progs/verifier_zext.c       | 23 ++++++++++++++++++-
 1 file changed, 22 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/bpf/progs/verifier_zext.c b/tools/test=
ing/selftests/bpf/progs/verifier_zext.c
index 9fce1dd8ef7b..85c13a76a182 100644
--- a/tools/testing/selftests/bpf/progs/verifier_zext.c
+++ b/tools/testing/selftests/bpf/progs/verifier_zext.c
@@ -360,7 +360,7 @@ __naked void arena_ptr(void)
  */
 SEC("socket")
 __success
-__xlated("probe r0 =3D atomic_cmpxchg((u32 *)(r1 +0), r0, r2)")
+__xlated(": r0 =3D atomic_cmpxchg((u32 *)(r1 +0), r0, r2)")
 __xlated("w0 =3D w0")
 __naked void zext_arena_cmpxchg32(void)
 {
@@ -380,6 +380,27 @@ __naked void zext_arena_cmpxchg32(void)
 =09: __clobber_all);
 }
=20
+/* Arena atomic fetch-add should be dumped as a regular atomic. */
+SEC("socket")
+__success
+__xlated(": r2 =3D atomic_fetch_add((u32 *)(r1 +0), r2)")
+__naked void arena_atomic_fetch_add32(void)
+{
+=09asm volatile ("=09=09=09=09=09\
+=09r9 =3D %[arena] ll;=09/* associate the arena with the program */ \
+=09r1 =3D 0;=09=09=09=09=09=09\
+=09r1 =3D addr_space_cast(r1, 0, 1);=09=09=09\
+=09r2 =3D 1;=09=09=09=09=09=09\
+=09.8byte %[fetch_add32];=09=09=09=09\
+=09r0 =3D r2;=09=09=09=09=09\
+=09exit;=09=09=09=09=09=09\
+"=09:
+=09: __imm_addr(arena),
+=09  __imm_insn(fetch_add32,
+=09=09     BPF_ATOMIC_OP(BPF_W, BPF_ADD | BPF_FETCH, BPF_REG_1, BPF_REG_2,=
 0))
+=09: __clobber_all);
+}
+
 /* Check if probe mem loads keep their zero extension. */
 SEC("socket")
 __success __log_level(2)
--=20
2.56.1



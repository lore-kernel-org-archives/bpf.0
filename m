Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796819044;
	b=oKB3H8ho5RwphHkysE/EE2nGGRozzfh9mpcb3mFaihOFWNC2qx4xs86xcSrtTjU504e3
	 0vz5qTsdVq7tSpCfYZM/Ehw2tgqQHmdcGf6D5iJZNACQwhavO3hHa3lhEEaO9ihog93G8
	 S0KAbEuVoPI23jTL3xMXrCAH7AfUHrlVod7Yl/V5NCA35ESHEc/w3Gyb6CX/UdGL0E/Ig
	 4JsJ3E/G4zs2gzluGx21By8GDlsOKWSwlvsL84m2z096b/S0hEpg+hAX5lDNGfFMBcjcN
	 xyW5RnO+UTW8uG3jmy6lOOXZMGJmgKVp0YFf/ueCspI0+7TSQFBGUcHLl5Hb+aPrNQQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819044;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZTj0EJwCbRxO/2TAcYsf/iQD7490PEa3+PHa+sddXFU=;
	b=UHPwF8AnK6oofapnIMKsKy7yVv1HkeBhieRLM7AaPqnL6ydAJpmXoG3gJr04gqZgeCJh
	 G13Onhk8Xx0Kw5Bzeg1LsZIzxJmopg5UIWOWwj2ZUytA9t7PNeD8B81cVZIfiIutn0gwG
	 /7pKJdWVYofG22HjQMTmf7JBpUCeUXObPcn6Acvzk76YjOV2mSRahpaf3A+XeLhKtiHsw
	 9ln759N7tcvYxE8O7CtPZAlZbNCiAtCiG5gIpaXy0eiA0Ntct91IGEegWTnkI4eGkiLwI
	 sJy/+0pSqjd0TUov7Hr8XUW7yzflbk6ow3UWZR42Vrsx2/skkovZodsiGXekqBzt52A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kCb8j3LJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D140606A31D;
	Wed,  9 Dec 2026 12:24:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kCb8j3LJ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796819044;
	b=jDPdMiR4JEzPpcpltWqYP/GZT3bSFXZsUDXc93IYzB8xOCl235gdyageBq2s6MsNXbrL
	 ph2Xvy3z/Qxixb7QFjf/oiTfb7NnLJOauACvdZlz2iHHWQ4FnOLtitGrojQcasc65q3Nf
	 B81Gl0Mb80/ipo2PvywovuQZQlJSFHmXsMTmuK/ohTYC3ahOenfo8H8u80JVCEyJ7Sg7n
	 DcpPjIbUozRtkHc5+/wJSs8xbpvXMha5UWmjrhhqGIrvjJccP5+uYUrqMuBs37YdJjbpy
	 XZpacprQgS5tF9aVt5eGGP1WNAlZsaQ6zi3I23br4Jd8H8in5LAuu76QGny7OvQBkSQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796819044;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZTj0EJwCbRxO/2TAcYsf/iQD7490PEa3+PHa+sddXFU=;
	b=KZ5s7ahNhhMouja29kiWytr/5BIWJfA/8sc1zvu/jF3Zqsr6xLWDX4csTiZDJVwCu4PX
	 Df+iQX8BO48KPLt6KS1EMBgkwzxGjfp4Y/6Xkax9tM69ORHo0moKNyDXSJACUnc/OjAIg
	 mnT3pL8v3P4e8gg7ybJA2Q0hOWrNsoqsdXSRBCiGIb+ZB3PxOhlApPxSE2JGoPHjtbmKw
	 gYGeWd6iLVA59q0DDgcIBbzawoUP2Hvcn+bbmsx/hsx1CxrCy98GnjtKNR+l7vSky+Oqp
	 /bH9vCksyWyeRTfQB5m0Q9IZwIYrDcq317ie/9Xw2pE54oNsq9fnL0TApdGNJ7i+uiA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A23A91F00936;
	Wed,  9 Dec 2026 12:24:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796819044;
	bh=ZTj0EJwCbRxO/2TAcYsf/iQD7490PEa3+PHa+sddXFU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=kCb8j3LJ7x33CVwrSRDJqj3QhuV3OUKeB/CDfn4OedOTF64yyz7HKoecWuRWx9MMp
	 DYLk8WN2PHF5G/MmYIdw08lhU72/oSc/gqjw0fBdX8jeTJCgiAY0eukF6ESHEEdP8Q
	 nF7Nbt2eFcg3raRw4Owkgp+Z7iwCnouAwch/mcUzK3Kddz31FoIQtVMdJOJoadYoTr
	 66xXlK9o6sTdmN9yGx43U1AL4h97nFAO2SXL+f1tHsQ1qkrsrngR/xCCEptlPjpaoV
	 7TdPF+BdzXqp+X6WN+XIItjTcu8sKtxsLhHLT3RKIvg8DpzEgu73vcKENnZIB/EMd6
	 grbh0OCwyZwNg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3295C518F4;
	Wed,  9 Dec 2026 12:24:03 +0000 (UTC)
From: =?utf-8?q?Geyslan_Greg=C3=B3rio_via_B4_Relay?= <devnull+gg.condado.dev@kernel.org>
Date: Wed, 09 Dec 2026 09:24:01 -0300
Subject: [PATCH bpf-next v3 1/3] libbpf: Do not resolve typed ksyms through
 kallsyms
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
Message-Id: <20261209-libbpf-weak-typed-ksyms-no-vmlinux-btf-v3-1-a2edc9dd0560@condado.dev>
References: <20261209-libbpf-weak-typed-ksyms-no-vmlinux-btf-v3-0-a2edc9dd0560@condado.dev>
In-Reply-To: <20261209-libbpf-weak-typed-ksyms-no-vmlinux-btf-v3-0-a2edc9dd0560@condado.dev>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796819042; l=2087;
 i=gg@condado.dev; s=20261205; h=from:subject:message-id;
 bh=MnoHSRdcLPkivxZpKM+JhQ0mzczir/e5aISgCySoom4=;
 b=d+FuzpuSpBjLXUixHMc4NNBXyw3/TKetKQVpPWuA++e1RgQuBLaAtdMxT4Gy2+Pr9yxSLQFIB
 hhJ6MqEPwmEBXwQinjznBIp/hwG04RO+OWzMbNgf2/7sAP/u9wtQDsg
X-Developer-Key: i=gg@condado.dev; a=ed25519;
 pk=iqdtnNU73f31AFToNb/1HhaWgNZlFWKaIzcm7iTVwI4=
X-Endpoint-Received: by B4 Relay for gg@condado.dev/20261205 with
 auth_id=1757
X-Original-From: =?utf-8?q?Geyslan_Greg=C3=B3rio?= <gg@condado.dev>
Reply-To: gg@condado.dev
Content-Transfer-Encoding: 8bit

From: Geyslan Gregório <gg@condado.dev>

libbpf reads /proc/kallsyms when an object has a typeless ksym, and
kallsyms_cb() marks every variable ksym it finds there as set, typed
ones too. Typed ksyms are resolved through kernel BTF, and the
relocation of a typed ksym that is set uses its BTF id only.

A weak typed variable that kernel BTF does not have is left unresolved
by bpf_object__resolve_ksym_var_btf_id(). If kallsyms has a symbol of
that name, the extern is set all the same, and it is relocated as
BPF_PSEUDO_BTF_ID with id 0. The verifier rejects the program:

  pseudo btf_id 0 in ldimm64 isn't KIND_VAR or KIND_FUNC

For example, on a kernel whose BTF describes per-CPU variables only:

  extern const struct file_operations bpf_link_fops __ksym __weak;
  extern const void bpf_prog_active __ksym;

Have kallsyms_cb() skip typed ksyms. A function ksym always has a type,
so this replaces the check that skipped functions. A weak typed
variable missing from kernel BTF now reads as absent, as it already
does in an object with no typeless ksym.

Fixes: 2211c825e7b6 ("libbpf: Support weak typed ksyms.")
Signed-off-by: Geyslan Gregório <gg@condado.dev>
---
 tools/lib/bpf/libbpf.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
index 2b188e64e356..e3e17bbfa960 100644
--- a/tools/lib/bpf/libbpf.c
+++ b/tools/lib/bpf/libbpf.c
@@ -9769,7 +9769,6 @@ static int kallsyms_cb(unsigned long long sym_addr, char sym_type,
 		       const char *sym_name, void *ctx)
 {
 	struct bpf_object *obj = ctx;
-	const struct btf_type *t;
 	struct extern_desc *ext;
 	const char *res;
 
@@ -9781,8 +9780,11 @@ static int kallsyms_cb(unsigned long long sym_addr, char sym_type,
 	if (!ext || ext->type != EXT_KSYM)
 		return 0;
 
-	t = btf__type_by_id(obj->btf, ext->btf_id);
-	if (!btf_is_var(t))
+	/*
+	 * Typed ksyms, variables and functions, are resolved through kernel
+	 * BTF only.
+	 */
+	if (ext->ksym.type_id)
 		return 0;
 
 	if (ext->is_set && ext->ksym.addr != sym_addr) {

-- 
2.56.1



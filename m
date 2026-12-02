Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796171574;
	b=QGw9ajbPYjalWbuvblLssK8JyubxPFasbV4JMp/gTqe9PR3Bj3ZfJXuL/IhSG3pMUdfM
	 vq9Sa+JfoEdCa18ObSrcL2k3GO6QTCLXJEiAY0f8jHStEfluSLiNCfgroqCMb7xeh+z2f
	 uJbxx3W6AfoXtcgE+1IXbZ/ClPjqNo7AeAAC3P+pFJOpurGmG6CYDdUsFVnu9ZMcyTd5a
	 jKTEfVQdGAQuRoGIxKHY8E8DzKMvh+56ZM9hoGmPEmIb2heMupLh/2/ywM3qdV7fDoGoU
	 Ko1MQTYzYgEb8W87OACFcgoo8wR7gUiT9lmtYK/s6aSEF6t6HegBhaS+mTva3u5p6nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796171574;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=kz1c1T8et3QpjztWXUYty1HarUAiVAFnq5mCqrQQAh4=;
	b=q/rr8yzhii+J1eWG2weNCt6/mV5dxCOuYFB1h4rE5TrsqxwwC2s4hQjJEXVnPwake8T+
	 7LR89IP2dCOREjnXg4RF3tOPbdE0MavJH3oI0RCbyhNg7E7zZQT0s+rKjLEK2KXTCr7bC
	 cOLZghc7xLSRmbulCx/zeW8ry+HT76L7qdJXAWdJZ3JsQuJRikmggvKX3clgAdtJfe4tw
	 LjQt9NcTFFpmfaWmQ73fJ6yfs5TcztfWFFvu6VfhQFgm1OxU2T3gT9AnAM7lOS+EvIVOR
	 8YFBxFssyKv8MnnCxDN6bpoQF7RVKm4rDQVnoK4HkDef1J+uiIw0nMhtQnr+XhO5FPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tweek.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kF1MKj0h;
	arc=none smtp.remote-ip=209.85.210.199
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87EF6606A31A
	for <bpf@vger.kernel.org>; Wed,  2 Dec 2026 00:32:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87EF6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tweek.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kF1MKj0h
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8a0522cdaf3so8523741b3a.0
        for <bpf@vger.kernel.org>; Tue, 01 Dec 2026 16:32:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796171574; x=1796776374; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kz1c1T8et3QpjztWXUYty1HarUAiVAFnq5mCqrQQAh4=;
        b=kF1MKj0h7fgqQAOAotiPuJhVt9T0n9sqvd2InQb8jIyFgKcPtJ69GaZJU/9ZoWE4L2
         G3C5F6+RU8JOthzVVey35rRHOJ5VQSoHFrfcB3jdSL2e3T1KmAwwpWts+4hvAkTAmB0t
         kyXEmBWjWwhN0rC7EXaCW2TuvNiDrJ5zeE3TIpXsqC4yWr9qr6GMw4dUvLoEVDwo/zYl
         7evTmFlhIdZCOFDh/b23WYUd1y58iUwYvMswFdlgYSgk2YmxdwB+Qj5GHM91jFEpB1b8
         2VSTxZIqZcMlrTm861Mr1d4JQYUoIRyWZnRLeSRRYbZl92/YBcBFE2lLYlma1xt20/+Q
         Mb4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796171574; x=1796776374;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kz1c1T8et3QpjztWXUYty1HarUAiVAFnq5mCqrQQAh4=;
        b=thzjaReX4kFojqi8J5ZDcDS+y5JY+vQ5AyW01LTgKQwpCqG4BG1ezsTVMQjv8f6zU1
         ciUrx11kRh+cZwu1y49KyndY/KyCHN7Nv5tbhkcXTDGbKt41kLNKH1G+doRGs3n6GO08
         UfXWsKN3WxswIjcbAbOPaWavc0CxEdw1VaY6nPX2GnFNyFLHCIkhNgTmNq/cZ0A9VgDB
         IFMG77FumgmthKG7a3mTpBdN2DsbKtmSkUSSww+HQf30nrptAD9EpVVAGC+ov/NSVBaF
         zxsOZKgofqeixflnNCFVhSnhbi+EzkzqekHPZWLH4/4ZP82pUglFMqV3Oahsa1q0rHbl
         R+dA==
X-Forwarded-Encrypted: i=1; AL+hErGilroKS/RBTsGEP4Hng/U0tR6b6ly1U07z6jNNf9VA1pQfD8f50dzXkvV/6eBBuIqm9lY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8kfS8UIpb5ZqOKPlf8HIVloPRQOgxesa4/k+cEJUUFEvI0R3Xc
	jVHdjAhJy5C1JprGN8NUvbXvNI0knN0m2J4dYRmHcf2uN5cISj0KjpmaNlbdgqcnRAEfPLNeZ1r
	tDg==
X-Received: from pffi3-n1.prod.google.com ([2002:a05:6a00:c283:10b0:891:240a:3bb3])
 (user=tweek job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a00:a02:b0:874:708d:b620
 with SMTP id d2e1a72fcca58-8c87c484301mr39345333b3a.30.1796171573392; Tue, 01
 Dec 2026 16:32:53 -0800 (PST)
Date: Wed,  2 Dec 2026 11:32:33 +1100
In-Reply-To: <20261202003234.2630157-1-tweek@google.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202003234.2630157-1-tweek@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261202003234.2630157-2-tweek@google.com>
Subject: [PATCH bpf-next 1/2] libbpf: Skip reading /proc/kallsyms for typeless
 ksyms in gen_loader
From: "=?UTF-8?q?Thi=C3=A9baud=20Weksteen?=" <tweek@google.com>
To: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Shuah Khan <shuah@kernel.org>, 
	Siddharth Nayyar <sidnayyar@google.com>
Cc: "=?UTF-8?q?Thi=C3=A9baud=20Weksteen?=" <tweek@google.com>, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

When obj->gen_loader is set, gen_loader resolves typeless ksyms on the
target kernel at load time via bpf_kallsyms_lookup_name() rather than
using addresses resolved on the build host. Typed ksyms and kfuncs
already short-circuit on obj->gen_loader in
bpf_object__resolve_ksyms_btf_id(), avoiding host vmlinux BTF lookups,
but bpf_object__resolve_externs() still sets need_kallsyms =3D true for
typeless ksyms and calls bpf_object__read_kallsyms_file().

As a result, offline loader generation (e.g. bpftool gen skeleton -L)
opens the build host's /proc/kallsyms, which:
 - fails in sandboxed or cross-compilation environments without
   /proc/kallsyms access,
 - fails with -ESRCH for strong typeless ksyms that exist on the target
   kernel but not on the build host, and
 - leaks the build host's symbol addresses into the initial ld_imm64
   immediates embedded in the generated loader data blob (breaking build
   reproducibility), even though emit_relo_ksym_typeless() overwrites
   them at load time.

Rename bpf_object__read_kallsyms_file() to
bpf_object__resolve_ksyms_kallsyms() and short-circuit on
obj->gen_loader there instead of reading /proc/kallsyms, marking
typeless ksyms as resolved with address 0 (matching
bpf_object__resolve_ksyms_btf_id()).

Also fix emit_relo_ksym_typeless() to only ignore -ENOENT from
bpf_kallsyms_lookup_name() when relo->is_weak is set. Previously,
-ENOENT was ignored unconditionally, which silently resolved missing
strong typeless ksyms to 0 on the target kernel (previously masked on
single-host builds by the host /proc/kallsyms check). Enforcing -ENOENT
for non-weak symbols ensures missing strong typeless ksyms fail at load
time on the target kernel now that host /proc/kallsyms is no longer
consulted.

Fixes: c24941cd3766 ("libbpf: Add typeless ksym support to gen_loader")
Signed-off-by: Thi=C3=A9baud Weksteen <tweek@google.com>
---
 tools/lib/bpf/gen_loader.c |  6 ++++--
 tools/lib/bpf/libbpf.c     | 20 +++++++++++++++++---
 2 files changed, 21 insertions(+), 5 deletions(-)

diff --git a/tools/lib/bpf/gen_loader.c b/tools/lib/bpf/gen_loader.c
index 749a86c43e7f..3376770e00f4 100644
--- a/tools/lib/bpf/gen_loader.c
+++ b/tools/lib/bpf/gen_loader.c
@@ -817,8 +817,10 @@ static void emit_relo_ksym_typeless(struct bpf_gen *ge=
n,
 	/* skip typeless ksym_desc in fd closing loop in cleanup_relos */
 	kdesc->typeless =3D true;
 	emit_bpf_kallsyms_lookup_name(gen, relo);
-	emit(gen, BPF_JMP_IMM(BPF_JNE, BPF_REG_7, -ENOENT, 1));
-	emit(gen, BPF_MOV64_IMM(BPF_REG_7, 0));
+	if (relo->is_weak) {
+		emit(gen, BPF_JMP_IMM(BPF_JNE, BPF_REG_7, -ENOENT, 1));
+		emit(gen, BPF_MOV64_IMM(BPF_REG_7, 0));
+	}
 	emit_check_err(gen);
 	/* store lower half of addr into insn[insn_idx].imm */
 	emit(gen, BPF_STX_MEM(BPF_W, BPF_REG_8, BPF_REG_9, offsetof(struct bpf_in=
sn, imm)));
diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
index e66e848eb463..7db88f2442f6 100644
--- a/tools/lib/bpf/libbpf.c
+++ b/tools/lib/bpf/libbpf.c
@@ -9488,9 +9488,23 @@ static int kallsyms_cb(unsigned long long sym_addr, =
char sym_type,
 	return 0;
 }
=20
-static int bpf_object__read_kallsyms_file(struct bpf_object *obj)
+static int bpf_object__resolve_ksyms_kallsyms(struct bpf_object *obj)
 {
-	return libbpf_kallsyms_parse(kallsyms_cb, obj);
+	struct extern_desc *ext;
+	int i;
+
+	if (!obj->gen_loader)
+		return libbpf_kallsyms_parse(kallsyms_cb, obj);
+
+	for (i =3D 0; i < obj->nr_extern; i++) {
+		ext =3D &obj->externs[i];
+		if (ext->type !=3D EXT_KSYM || ext->ksym.type_id)
+			continue;
+
+		ext->is_set =3D true;
+		ext->ksym.addr =3D 0;
+	}
+	return 0;
 }
=20
 static int find_ksym_btf_id(struct bpf_object *obj, const char *ksym_name,
@@ -9766,7 +9780,7 @@ static int bpf_object__resolve_externs(struct bpf_obj=
ect *obj,
 			return -EINVAL;
 	}
 	if (need_kallsyms) {
-		err =3D bpf_object__read_kallsyms_file(obj);
+		err =3D bpf_object__resolve_ksyms_kallsyms(obj);
 		if (err)
 			return -EINVAL;
 	}
--=20
2.56.1.987.g2ec0ab4260-goog


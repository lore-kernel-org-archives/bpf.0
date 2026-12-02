Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796246521;
	b=DnmCJ1NqjhqUNIcgkFRBJ/nYVWr0EkkEZYQ4C5+433xZTiXn+GSXcpv3wFe/Kvkf6V9i
	 G+gTjHiYs+6oRCzaXELYybMwjdAj1ojFYo0Ark41rwozJ7vpT2gWxjD1sBm05RpEgUUCC
	 VJcllD/Rc4HDbmLPd/s0R77sfgfGxI5SIzCeH+cEro5ReCRra5koIaVyFaLEwxac74BNE
	 idlu9UCYiPLmbUv5JQiApu/Uyogs9stiPWSatnHhX/Ar4le7D/TAN8TQIOYhjg7bDmn+Q
	 n6FD90k7k8j6v1z0edZqVfYvWtbPZcHZdxGb/LHgQeSxPSF+UmUihXUjl/CZ9WodLqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796246521;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=ZInC353r6nviPX2KZ4C5g+Lrj9+cUEcpoXnHPr/cmNg=;
	b=2XXS5Q1PN3lcAPxDSOAc52XqM1D58LPg92heBUjgqeZEsKghKac0uPfNjpxJiJdjiFsM
	 s8qsd68NMrnwVBvPBFUHHIY06ZS39MIPyl8uUn0fo8V3c3SRABfj/AcwK8fwM80a+/lKb
	 0lFQp9YpwdcpNA4a7y6DwFWxTlEU7sra3PnibVZErHDbfKn7J4agsPx5al+rUFJdmwcvB
	 Qfc6pWXj70Lq+FEF2zlegHjkPJ/Kzn+mdyedVVFi+BHAF6I5UHuhzpu0bgeU+Jy9qOZlY
	 OnFckZHZxzhQ+pOBNFcVVQZZYxc0IIp2o2CyoM0PWRUQ92tbDYAEoSUw9gpizieikVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tweek.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Blks9zIR;
	arc=none smtp.remote-ip=209.85.215.198
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CCDB606A32C
	for <bpf@vger.kernel.org>; Wed,  2 Dec 2026 21:22:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CCDB606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tweek.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Blks9zIR
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cdec55db650so3545194a12.0
        for <bpf@vger.kernel.org>; Wed, 02 Dec 2026 13:22:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796246520; x=1796851320; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZInC353r6nviPX2KZ4C5g+Lrj9+cUEcpoXnHPr/cmNg=;
        b=Blks9zIRQJ3K7AsGMC7yS4FF3y5u8AIX5Kaho0QaWE41MKuPjcd9UWUDJVDWoAyUE8
         4rN/6TS3m7wEf7Ddbm1RBVoekEXsg0hxz/T3ezNe7kKtw+VwdZIK9JnmvN3ry5L7GKQp
         uirEyfotdZeIlcJcNfyANEPAKqjjifDch6r+Kqm1P4z3ZPHg2RhTkko+xDc+KkHPPOhW
         jI68px1vVdQDtwnfC/RypTx4gjcR3WHiGg/sQGxS7lDJLl/CA32KV3YmyQwamZUeOvi6
         v10+V/43e5jqDVj6urS4er01nOEg+SFLXH3uLydOyfyfxb0zMuwEALnu6xlzMEDo+HvJ
         fY+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796246520; x=1796851320;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZInC353r6nviPX2KZ4C5g+Lrj9+cUEcpoXnHPr/cmNg=;
        b=ASjAJSBdlMz5BvcePh0TDF6LMbsMjSjh1VrsDcLjNilNopUsDUC1g7d2HZT1p0gtvV
         etp04cBZZHXDRri2lN+275BI8wFEEP4nC5IGc2xUVInQlRF8C5UIFQioTqnnHIZLxGOm
         93ABSKy3p18tv3WdHb3XAtKqTTcXIV0Ik9smy4EJw4yFyKCRLTRdyU3vFLuqb9Ay/ZC/
         EI//3c9MiLE+9xLz7624Aw6ulLWBmvPLKq7io9Vj3/gqFZGiTOcUF+/Hk8wXsVX3EmI+
         8z23rLhwQYFXUqxEp3M5ANslJ3Wz52ahN1kgU9Gydv3oeGgpPcd9NdOdtTSPA/L/KwLx
         l0vw==
X-Forwarded-Encrypted: i=1; AL+hErHAginkaom931fw3QiX86SKRUhgohI19RKrofQUC2zFW1esCY/lXXjDPbHnHZpKsuL1I5k=@vger.kernel.org
X-Gm-Message-State: APuU4Z8+x+zFr7zCmRvl7pJZmZV2qDgEh9raSLZLy4Mcq1v4lPb473Fu
	DvUJZzyVLl3mxZ6mvl0wB4U5uKDyJZzQ+waisaXtuubilm8JSCupNmhPgZj8omuFr6cy+OlYmrc
	Seg==
X-Received: from pffi3-n1.prod.google.com ([2002:a05:6a00:c283:10b0:891:240a:3bb3])
 (user=tweek job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a20:d52f:b0:3fa:84a8:fad2
 with SMTP id adf61e73a8af0-4014c94c9demr43465033637.71.1796246520386; Wed, 02
 Dec 2026 13:22:00 -0800 (PST)
Date: Thu,  3 Dec 2026 08:21:50 +1100
In-Reply-To: <20261202212151.1288936-1-tweek@google.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202212151.1288936-1-tweek@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261202212151.1288936-2-tweek@google.com>
Subject: [PATCH bpf-next v2 1/2] libbpf: Skip reading /proc/kallsyms for
 typeless ksyms in gen_loader
From: "=?UTF-8?q?Thi=C3=A9baud=20Weksteen?=" <tweek@google.com>
To: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Shuah Khan <shuah@kernel.org>, 
	Siddharth Nayyar <sidnayyar@google.com>
Cc: "=?UTF-8?q?Thi=C3=A9baud=20Weksteen?=" <tweek@google.com>, Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, Martin KaFai Lau <martin.lau@linux.dev>, 
	Song Liu <song@kernel.org>, Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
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

Short-circuit all EXT_KSYM entries in bpf_object__resolve_externs() when
obj->gen_loader is set by setting ext->is_set =3D true (ext is already
zeroed by bpf_object__collect_externs()), and drop the now redundant
obj->gen_loader check from bpf_object__resolve_ksyms_btf_id(). This
skips both vmlinux BTF and /proc/kallsyms lookups on the build host.

Also fix emit_relo_ksym_typeless() to only ignore -ENOENT from
bpf_kallsyms_lookup_name() when relo->is_weak is set. Previously,
-ENOENT was ignored unconditionally, which silently resolved missing
strong typeless ksyms to 0 on the target kernel (previously masked on
single-host builds by the host /proc/kallsyms check). Enforcing -ENOENT
for non-weak symbols ensures missing strong typeless ksyms fail at load
time on the target kernel now that host /proc/kallsyms is no longer
consulted.

Suggested-by: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Signed-off-by: Thi=C3=A9baud Weksteen <tweek@google.com>
---
 tools/lib/bpf/gen_loader.c |  6 ++++--
 tools/lib/bpf/libbpf.c     | 11 ++++-------
 2 files changed, 8 insertions(+), 9 deletions(-)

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
index e66e848eb463..69f11d7d9a95 100644
--- a/tools/lib/bpf/libbpf.c
+++ b/tools/lib/bpf/libbpf.c
@@ -9663,12 +9663,6 @@ static int bpf_object__resolve_ksyms_btf_id(struct b=
pf_object *obj)
 		if (ext->type !=3D EXT_KSYM || !ext->ksym.type_id)
 			continue;
=20
-		if (obj->gen_loader) {
-			ext->is_set =3D true;
-			ext->ksym.kernel_btf_obj_fd =3D 0;
-			ext->ksym.kernel_btf_id =3D 0;
-			continue;
-		}
 		t =3D btf__type_by_id(obj->btf, ext->btf_id);
 		if (btf_is_var(t))
 			err =3D bpf_object__resolve_ksym_var_btf_id(obj, ext);
@@ -9699,7 +9693,10 @@ static int bpf_object__resolve_externs(struct bpf_ob=
ject *obj,
 		ext =3D &obj->externs[i];
=20
 		if (ext->type =3D=3D EXT_KSYM) {
-			if (ext->ksym.type_id)
+			if (obj->gen_loader)
+				/* the loader prog resolves it */
+				ext->is_set =3D true;
+			else if (ext->ksym.type_id)
 				need_vmlinux_btf =3D true;
 			else
 				need_kallsyms =3D true;
--=20
2.56.1.987.g2ec0ab4260-goog


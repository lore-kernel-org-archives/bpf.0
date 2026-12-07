Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796644886;
	b=vYS5oXtEjGZjKz7nW5LvXM7WU2ReJK/fu0oTS6zqisc79YvEIfaLYdv1dskTJvZoeLaJ
	 NZtaNdxGEFnuxUgwzXaYw2dh0ezRUgL4oMhqxpEzznn30JjzMY/vWoIUIlUXIDDvn4hnA
	 o0Al256Apv68AMHLUe0boJCu/nU8L8DYq9OPFIenN2RZ9Sjgk3w1Bxq5ma13rq2mRsqUa
	 KsNt2+J+fIrY+6RU2BPmCQILWOrlF2VhWIAx/OzZvVou5blq+ld1xPhrXenPAZAWU/Ge7
	 pTQhjyf3IdUSAc/lLF3pxPShj1sK4K+89T4pRWFmpbqCa4YYvB2NelNWjJW2dFmba/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644886;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rlIcNdhu4N+XFluip4j5YtNpxZxqa/SkBUxMOfaO7EI=;
	b=KiHzO38hOK+sZ1gsDDXeuIbmj07qKmf+OTD4EjMo/Yativferc0z0P0vae0MKS/sBd/a
	 teIT9nxa7UD0FzPfuB8/uGQQskDVTde20OwFGmx5dq1vQ7CzFqk4/+DI/42lOjMA1qX68
	 Ot1V8YqK3nJaHzanVWshH7Iu/z3trv6w9e1PJzRhWUOtOkZ4BTMYlMde6DCxZSicZrYR8
	 rlB+MpO8FsJrEb8bAmCyIf5ZQ2T+/kKYbtXIU1PA+74NQEtcXmXhHigO8SaUqLwF/EwTL
	 Egs4ECsjTpPbxz2TIdy372wWcUAXkoaYdTabsl2CPY6J+muNPvvcDzGIDhuzWRqibcw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M4iOjIQQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3720606A691;
	Mon,  7 Dec 2026 12:01:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M4iOjIQQ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796644885;
	b=MOn+0h7kThrzWysfx8G/nl7GMTtvl8XqSSWsL96ZdcNQdNQBTzMVc7Y5IwlYSfmDwfIW
	 CgALoBSD1Abgpzjuk40u5gT66shRuRbvXvxe3QnIgzSOO5vSVcVA0Shn5WlQ2c4D9HAYG
	 mi/rgXB3Q7hMPQ8EQoPZm6mvl7cNbquelffFIPqRtjD3yPeqBGEDgmsDhQnszo/GMuN58
	 KFjU82CZpJqg+tgcUpVoJA2u8+W4qV44GlbIowM5aXl+UavE2jxDPuZsVA1NLxzHU0Nye
	 erquuCuFl+hQfqV5naWDwvK2n/7KUQsr+YSFVgR/G0U5IH7Fc5SMRuWUML/4bJ+zMIw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796644885;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rlIcNdhu4N+XFluip4j5YtNpxZxqa/SkBUxMOfaO7EI=;
	b=ooKUEwKMrSTIvBsu3w7ZSB3xfNQ+XWusdWwvTgbQNysfZtWvAs9algxHF6YSvn7A+4sU
	 w2h622dqtTvPNmccZHk4EPiE0wmXpVvNPi8mkRBnnVqnydgaHE8eCZXoCgu5Ug/iR89zz
	 WKc/1I6bn2JT6aqgNC+Cey7OVH0KWw39q+sFP8C63UNKoKQvAdK6iv5mH4ew7YlXYDnba
	 X1fi5736a7zZW2hiq7Vn/fqyNxYbkHYl5easdB8XHh63KWvi5wGmUurgoD75qsyVIbfi5
	 O/qIqdqSUdScWRklgDy3mnvNuEdzlWqZC7hohPEkOAb3hMJMIMrqiROjvHcgloMY18A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6CE281F00A10;
	Mon,  7 Dec 2026 12:01:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796644885;
	bh=rlIcNdhu4N+XFluip4j5YtNpxZxqa/SkBUxMOfaO7EI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=M4iOjIQQwcn3UjjDPNgNfsW5wO3kBSc4qrLRpg2zUm/L4FU6iQDU8KXsXYI6jlA/x
	 8KLS4rOU35w/HYiskLP/ozK9W22qNFS+/kJjIVwKH3TUJ+Z8ABT+qapy35LVGAwO89
	 15IgK92XCZ7uSVMHEDC27EOrLO6vqqAAGfr1HtYKUMUrHyFPuKOJI3+SIemTxR+b8N
	 KFywA4hL0Pt+HwT0Q+ffg3N3jxlbOlHLsrqrSO0+dlnkTb6ciRXolgU8087GhcBSqs
	 FEnOmQn3nurJSnmkHI6p0DpcFhj0lSHPdRbxg4sFpO6HmG6jGXF/rqZ1OglcZDXZ6Y
	 nBvbfxgkQJKdA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id ECF9A50C93;
	Mon,  7 Dec 2026 12:01:23 +0000 (UTC)
From: =?utf-8?q?Geyslan_Greg=C3=B3rio_via_B4_Relay?= <devnull+gg.condado.dev@kernel.org>
Date: Mon, 07 Dec 2026 09:01:17 -0300
Subject: [PATCH bpf-next v2 2/3] libbpf: Load objects with weak typed ksyms
 on kernels without BTF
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
Message-Id: <20261207-libbpf-weak-typed-ksyms-no-vmlinux-btf-v2-2-92ae7ea3ed1a@condado.dev>
References: <20261207-libbpf-weak-typed-ksyms-no-vmlinux-btf-v2-0-92ae7ea3ed1a@condado.dev>
In-Reply-To: <20261207-libbpf-weak-typed-ksyms-no-vmlinux-btf-v2-0-92ae7ea3ed1a@condado.dev>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796644882; l=2881;
 i=gg@condado.dev; s=20261205; h=from:subject:message-id;
 bh=gqNSv49MpkFetIIdoZEz29VkdUALTUtxMPg3PTtQkHs=;
 b=8pQOaMMYikpAuAn/jifbxOZzG3pUQS+ThtzByTbQRSV/rzdQCwdA2HqklnW97mILvTbxE74jn
 KMASz/4mbYNCgcmjcrtOy+YCkR9nyvJH4sG0iV9fy0BUUAMNnsP66UR
X-Developer-Key: i=gg@condado.dev; a=ed25519;
 pk=iqdtnNU73f31AFToNb/1HhaWgNZlFWKaIzcm7iTVwI4=
X-Endpoint-Received: by B4 Relay for gg@condado.dev/20261205 with
 auth_id=1757
X-Original-From: =?utf-8?q?Geyslan_Greg=C3=B3rio?= <gg@condado.dev>
Reply-To: gg@condado.dev
Content-Transfer-Encoding: 8bit

From: Geyslan Gregório <gg@condado.dev>

An object that declares a typed ksym makes libbpf load vmlinux BTF, and
bpf_object__load() fails when the kernel was built without
CONFIG_DEBUG_INFO_BTF:

  libbpf: failed to find valid kernel BTF
  libbpf: Error loading vmlinux BTF: -ESRCH

It fails even when every typed ksym is weak and btf_custom_path serves
the CO-RE relocations. Weak ksyms are optional: when one is missing
from kernel BTF, libbpf leaves it unresolved, its address is 0, and a
call to an unresolved kfunc is poisoned and must be dead code. A kernel
without BTF has no kfunc and no typed variable to resolve to, so it is
the same case.

Stop counting typed ksyms in obj_needs_vmlinux_btf(). Have
bpf_object__resolve_ksyms_btf_id() load vmlinux BTF itself and leave
the typed ksyms unresolved when there is none (-ESRCH).
bpf_object__resolve_externs() already rejects an unresolved strong
ksym, so an object with one fails as before. Any other error loading
kernel BTF stays fatal.

-ESRCH is also what a process gets when the kernel has BTF but it
cannot see /sys/kernel/btf, in a container without sysfs for example.
Its weak kfuncs then read as absent although the kernel has them, so
the "Error loading vmlinux BTF" warning stays.

Suggested-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Geyslan Gregório <gg@condado.dev>
---
 tools/lib/bpf/libbpf.c | 18 ++++++++----------
 1 file changed, 8 insertions(+), 10 deletions(-)

diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
index e3e17bbfa960..ebf594f5371e 100644
--- a/tools/lib/bpf/libbpf.c
+++ b/tools/lib/bpf/libbpf.c
@@ -3740,7 +3740,6 @@ static bool obj_needs_vmlinux_btf(const struct bpf_object *obj)
 {
 	struct bpf_program *prog;
 	struct bpf_map *map;
-	int i;
 
 	/* CO-RE relocations need kernel BTF, only when btf_custom_path
 	 * is not specified
@@ -3748,15 +3747,6 @@ static bool obj_needs_vmlinux_btf(const struct bpf_object *obj)
 	if (obj->btf_ext && obj->btf_ext->core_relo_info.len && !obj->btf_custom_path)
 		return true;
 
-	/* Support for typed ksyms needs kernel BTF */
-	for (i = 0; i < obj->nr_extern; i++) {
-		const struct extern_desc *ext;
-
-		ext = &obj->externs[i];
-		if (ext->type == EXT_KSYM && ext->ksym.type_id)
-			return true;
-	}
-
 	bpf_object__for_each_program(prog, obj) {
 		if (prog->load_strategy == BPF_PROG_LOAD_STRATEGY_DISABLED)
 			continue;
@@ -9970,6 +9960,14 @@ static int bpf_object__resolve_ksyms_btf_id(struct bpf_object *obj)
 	struct extern_desc *ext;
 	int i, err;
 
+	/*
+	 * No kernel BTF: typed ksyms stay unresolved, the caller rejects
+	 * strong ones.
+	 */
+	err = bpf_object__load_vmlinux_btf(obj, true);
+	if (err)
+		return err == -ESRCH ? 0 : err;
+
 	for (i = 0; i < obj->nr_extern; i++) {
 		ext = &obj->externs[i];
 		if (ext->type != EXT_KSYM || !ext->ksym.type_id)

-- 
2.56.1



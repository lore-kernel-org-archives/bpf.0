Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796506094;
	b=gssR1wUiAD5lN/c1GB67tmWYZz+uf1l3c2F50GhZSQQY1oQvql/Gsqgt5Fs2kQlvfQNz
	 FH5LdJXi8Zw1f4JXq52WJphLquTYcQjVgPoz5BG/6U4Kke/4FMLPJjZ4XWkb6m8ounlT2
	 gU+35vnw7mWOIvhewie/pKC1CCVezaqHuE0kZ3B2vZxSdEHMrDtAnaO1SkQYbIqX/s9NE
	 ANwZojKjxo8KK5F8bBTOn02UaTnUFywc/ezqylTHCv6sWQPjh16hsUC7GUDaEtWDGNDvm
	 FpWQw3BjK73lDjs9mYeHYPob012Iz1ILvwdiGYQ6P2UoyQxuGYCzbOOv5WVBSHfmFRg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796506094;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gMvBXbHvJtwhdBhgI24dcnnuJyoQ0d70N1m/bMueQ9A=;
	b=kAnoVCYLOBgbP+0T8UWH/B67HH1gRwL0OFGFN2RRqzDV3AGXcNKHi4hm5TG2o850GX+o
	 hEHIsH9JYmYio0pFY7xTWKvZk3aqY6eE4BtEKqNAigX9wAwXvxz1JQClK8/UDmb6lNKYz
	 ml2QDBpmcq4XA50sIglJqZvkRFTaU5vRKrgWK4RRnA9qLpaxQLfEsCJL6yV9bfrdylJmv
	 2fC2+Ot40sYk1Armi0XhH5clM7jzoxplft6FHVEK9Nhm11aKLLVO2fD44YIyfugoyOoFU
	 TkolgLm93SPL8SJ8MvR9xY+fCDinsTSrjpkx9oLUQC6blcfiZBWZZHyVKR5UNmwcMfw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O5WtTEav;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76886606A68C;
	Sat,  5 Dec 2026 21:28:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O5WtTEav
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796506094;
	b=Bj9YAzs8xoyWPZi8wXiWwE1sSyAhA7/VsuwyTeTk4Gqz1W1Jrx2ZzqFk4GfSKya6v1TO
	 uIoVnNnA1Zvn28tSuGsoboB3Yo+0GldussswR9+BXAhUUaZ79x023z5+fduCoznent9W2
	 UBCMYOEGM1jsdwhySywgRVs7fyhSWGNLoflG/b8QdWxfkv7eh6vdzO854u1CGWwhIodzK
	 dM4WrZ+sc6Dc+kK5cYoDWAE2Fmtijuk8xNFAYcrUgDdIfT8XQmaFQvV5TtGXeQmhxovOq
	 2ccI5TKTB89Fa9jQGn57iLc17m2wI4d82RKXwrlAxYu4QgxoilSE6e0v4Zo26SEI/rA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796506094;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gMvBXbHvJtwhdBhgI24dcnnuJyoQ0d70N1m/bMueQ9A=;
	b=cNg6K2ZmXI/VlSaZU1nt/vQy5ZEPOycw8H9YxUQb2evyhcAjlgc1MYIaY7rV0Q8yPAXK
	 l/+2q2US0kmWr+s24qFx8QXsmrbo2GCwIwcCmslUYYxO1qUbSvB5xBZlYlykeYqtb32Y8
	 nQ6lyj6DGPK/GcDjN6D5Wi/aE6kiglJ1tH8wEKg66FHGdeEu4rUL1LTj/tgtFiOqAEUno
	 nlPI1SK/vPWUQuJT4QgJDBxv0QG/t7tuxQqEuWNLfLQpxS1fOfIeMGLTQjw/TSEY348S0
	 l7RvRq8rPnMKjJ/krOBB04RozyRGfH4HulHxyDF8Akk+DMdSxF5l5lwZBh+k2gFHRcw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C5A751F00A12;
	Sat,  5 Dec 2026 21:28:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796506094;
	bh=gMvBXbHvJtwhdBhgI24dcnnuJyoQ0d70N1m/bMueQ9A=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=O5WtTEavasbawwZW2W3eoqcASRgtWzboG6XlIRfTjlN02hXOk3+vBBcyUCEkyvvdQ
	 U56uSGaS7nMaXodTd+dSrrdzARA1vNnst1zHlKg+kYd0i2ZuxLPxbztU0mW99K+GLP
	 Pg/plfIzmk4UExRGEqdr1QnZsxXeztFUCy1C619u/5BYZpnWbdfCWe2r8AWf1tJuHJ
	 0V6YwQc8PlTmobPA59V/UniSqy9EeHKK7iFmnhUyjIIvXBZzdluIPSYAJqd9ZVzcm6
	 T3wpD7mcz+ETisl9UDT6FFfaTA1CKSKWN0o5V17gg1qIWb3BpVIWtPkHNOBDARVXfm
	 aDnu/g1rQeKjA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 52013504B6;
	Sat,  5 Dec 2026 21:28:12 +0000 (UTC)
From: =?utf-8?q?Geyslan_Greg=C3=B3rio_via_B4_Relay?= <devnull+gg.condado.dev@kernel.org>
Date: Sat, 05 Dec 2026 18:28:10 -0300
Subject: [PATCH bpf-next 2/3] libbpf: Load objects with weak typed ksyms on
 kernels without BTF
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
Message-Id: <20261205-libbpf-weak-typed-ksyms-no-vmlinux-btf-v1-2-77cc642f7d4b@condado.dev>
References: <20261205-libbpf-weak-typed-ksyms-no-vmlinux-btf-v1-0-77cc642f7d4b@condado.dev>
In-Reply-To: <20261205-libbpf-weak-typed-ksyms-no-vmlinux-btf-v1-0-77cc642f7d4b@condado.dev>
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
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Geyslan_Greg=C3=B3rio?= <gg@condado.dev>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796506091; l=5480;
 i=gg@condado.dev; s=20261205; h=from:subject:message-id;
 bh=mjxyfQU8Sl3DDVvm9nJrICsGupheVgQys4r0mdyE8+I=;
 b=ggluMsvXfCOsuBfsiW71CnGKO/bmcqMNwx3UPSwseEpMwgRxMg0K0hduLY46OBeT4RYue5/+Q
 qAeMrL5cMnlAsG9fYNmLHKZ80YQAnnHj6aV7ikhNtSsHOyZhYlc3fPp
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

Have obj_needs_vmlinux_btf() tell whether vmlinux BTF is required, or
optional because weak typed ksyms are its only users. When it is
optional and libbpf finds no usable kernel BTF, go on without it.
bpf_object__resolve_externs() then skips the typed ksym lookup, and the
ksyms stay unresolved.

No usable kernel BTF is the -ESRCH of btf__load_vmlinux_btf(): nothing
in /sys/kernel/btf and no vmlinux image with BTF it can parse. Since
commit f2e4040c82d3 ("libbpf: Add some details for BTF parsing
failures") an error reading /sys/kernel/btf/vmlinux is returned as it
is, and it stays fatal here: the kernel has BTF, and its kfuncs must
not be dropped silently.

The same applies where the kernel has BTF and the process cannot see
/sys/kernel/btf, in a container without sysfs for example. Such an
object failed to load there, and now loads with its weak typed ksyms
unresolved. libbpf reports it at the info level.

An object that needs vmlinux BTF for another reason (a strong typed
ksym, CO-RE relocations without btf_custom_path, a BTF-typed program, a
struct_ops map) fails as before, and so do the callers that ask for
vmlinux BTF explicitly. The light skeleton loader is not changed.

Signed-off-by: Geyslan Gregório <gg@condado.dev>
---
 tools/lib/bpf/libbpf.c | 50 +++++++++++++++++++++++++++++++++++++++-----------
 1 file changed, 39 insertions(+), 11 deletions(-)

diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
index 6fe0143ea959..5e2bb95bda95 100644
--- a/tools/lib/bpf/libbpf.c
+++ b/tools/lib/bpf/libbpf.c
@@ -3736,58 +3736,83 @@ static bool map_needs_vmlinux_btf(struct bpf_map *map)
 	return bpf_map__is_struct_ops(map);
 }
 
-static bool obj_needs_vmlinux_btf(const struct bpf_object *obj)
+enum vmlinux_btf_need {
+	VMLINUX_BTF_NONE,
+	/* Only weak typed ksyms use it. Without kernel BTF they are left
+	 * unresolved, as on a kernel with BTF that lacks them.
+	 */
+	VMLINUX_BTF_OPTIONAL,
+	VMLINUX_BTF_REQUIRED,
+};
+
+static enum vmlinux_btf_need obj_needs_vmlinux_btf(const struct bpf_object *obj)
 {
 	struct bpf_program *prog;
 	struct bpf_map *map;
+	bool weak_ksyms = false;
 	int i;
 
 	/* CO-RE relocations need kernel BTF, only when btf_custom_path
 	 * is not specified
 	 */
 	if (obj->btf_ext && obj->btf_ext->core_relo_info.len && !obj->btf_custom_path)
-		return true;
+		return VMLINUX_BTF_REQUIRED;
 
-	/* Support for typed ksyms needs kernel BTF */
+	/* Support for typed ksyms needs kernel BTF, except for weak ones */
 	for (i = 0; i < obj->nr_extern; i++) {
 		const struct extern_desc *ext;
 
 		ext = &obj->externs[i];
-		if (ext->type == EXT_KSYM && ext->ksym.type_id)
-			return true;
+		if (ext->type != EXT_KSYM || !ext->ksym.type_id)
+			continue;
+		if (!ext->is_weak)
+			return VMLINUX_BTF_REQUIRED;
+		weak_ksyms = true;
 	}
 
 	bpf_object__for_each_program(prog, obj) {
 		if (prog->load_strategy == BPF_PROG_LOAD_STRATEGY_DISABLED)
 			continue;
 		if (prog_needs_vmlinux_btf(prog))
-			return true;
+			return VMLINUX_BTF_REQUIRED;
 	}
 
 	bpf_object__for_each_map(map, obj) {
 		if (map_needs_vmlinux_btf(map))
-			return true;
+			return VMLINUX_BTF_REQUIRED;
 	}
 
-	return false;
+	return weak_ksyms ? VMLINUX_BTF_OPTIONAL : VMLINUX_BTF_NONE;
 }
 
 static int bpf_object__load_vmlinux_btf(struct bpf_object *obj, bool force)
 {
+	enum vmlinux_btf_need need = VMLINUX_BTF_REQUIRED;
 	int err;
 
 	/* btf_vmlinux could be loaded earlier */
 	if (obj->btf_vmlinux || obj->gen_loader)
 		return 0;
 
-	if (!force && !obj_needs_vmlinux_btf(obj))
+	if (!force)
+		need = obj_needs_vmlinux_btf(obj);
+	if (need == VMLINUX_BTF_NONE)
 		return 0;
 
 	obj->btf_vmlinux = btf__load_vmlinux_btf();
 	err = libbpf_get_error(obj->btf_vmlinux);
 	if (err) {
-		pr_warn("Error loading vmlinux BTF: %s\n", errstr(err));
 		obj->btf_vmlinux = NULL;
+		/* -ESRCH means libbpf found no usable kernel BTF, neither in
+		 * sysfs nor in a vmlinux image. Any other error comes from
+		 * /sys/kernel/btf/vmlinux, which exists but could not be read:
+		 * going on would silently drop kfuncs the kernel has.
+		 */
+		if (need == VMLINUX_BTF_OPTIONAL && err == -ESRCH) {
+			pr_info("no usable kernel BTF, weak typed ksyms are left unresolved\n");
+			return 0;
+		}
+		pr_warn("Error loading vmlinux BTF: %s\n", errstr(err));
 		return err;
 	}
 	return 0;
@@ -10078,7 +10103,10 @@ static int bpf_object__resolve_externs(struct bpf_object *obj,
 		if (err)
 			return -EINVAL;
 	}
-	if (need_vmlinux_btf) {
+	/* Without vmlinux BTF every typed ksym is weak, see
+	 * obj_needs_vmlinux_btf(), and is left unresolved.
+	 */
+	if (need_vmlinux_btf && obj->btf_vmlinux) {
 		err = bpf_object__resolve_ksyms_btf_id(obj);
 		if (err)
 			return -EINVAL;

-- 
2.56.1



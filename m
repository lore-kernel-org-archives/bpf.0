Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798510579;
	b=jKBcJ9fv7uEgD4nPRj0bZtwnoxkhanjvUCM/Kr5e1kLqnIjbDvUk8qRHsLV9G+GVAtLn
	 tS4sBdPAIz4wG9ebM+ynRffinTZAJWu1Xj4OAotU8pXCow7O9aFJ83g02YVmV5Z+tRK+1
	 /FinybjldIoH1kbRNi/7knUTJKwepHd54Iu9PGF5RlnywSvwqUtk/fmflpj54A0/pxzE2
	 uJb/6vhq8vtvr57n0DjxjpvAciWQUT9Y/D5yW42yi5EX8KHx83pccalenc0K+QOynbI/v
	 FShPcJme8kbnrOku08Zs4cXVteXNwnpwarE52AQAZaAVp2F4AQNDwSGiZlpQERTALlw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798510579;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=JNZVoOuqOGfirGg/7nhiwkt+1jca686ngIdTt9Xrt5I=;
	b=dHAUWBPzAXNVsKDRGMZ5JPk7TgR0CgYJcPYZ/D6ejYPwEbnmdJLUvbF5F2sDS6gWJEgA
	 WBC5xTnUqF0rUPs1BoeMhLgAy5zTrhykmx/Gh9dVGZdlwgzjyptjs3c7EWjPkAFhb9VnD
	 u96c8m9epLo9FP5TaWiFx/Dt2meLVHNGDGeCnj/YyftAB/b0mWehb39GR/Xj91b/ztmKr
	 FOv+twrrDBC2o+AGpAcki+ropT0CzZYUepg/gHDjXk9t70xdXhQ3cbViypYdDql5P5oQy
	 NTaQqeefsVT45zntzMwhGXosuyAFcC7ULy+TKYZ9cEBp8bRa+ICVxcyH6zs8thM9RXw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F7VOU0LZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EBE7606A31F
	for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 02:16:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EBE7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F7VOU0LZ
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f47a869962so23089765ad.3
        for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 18:16:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798510579; cv=none;
        d=google.com; s=arc-20260327;
        b=XUqPJbI4WbJkd1RutQu3UAHRThE9lbPaQffAgUcc/g7zQWEnEQMtsUVshtk6nTSwGK
         VoRhnQ/DQNnBa8zgJcymy18LnbHhuT47+MoGtaAlr6mGE6qk63W2REJuRl36mAfguly0
         WoGTQOcjgDzs9F3SgoBMV/yQsugui7asrX/OssuYKAAYI2kgdy13rohqvRWLyjzvN79+
         Pl09x/Sr/9x6QtApsbrKKd9MRuSAZKtmMAyJCsNXwzUvKTTZ0PUw870I4+mlcuOhQiWf
         ewyCIfztOeK9+J2VykbS8hRdFjDCceWeN5PLDyMIWmCnM6wmAGRYjQQuF0xVkQ1kbNbf
         BtoQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=JNZVoOuqOGfirGg/7nhiwkt+1jca686ngIdTt9Xrt5I=;
        fh=CEEuT8ekTYgUhIC1V2EQ0qIqTEZl+6Pyn6zUOley+bI=;
        b=nUpDyak0PkRT0ATNbycpnyLpeEOmUpm9PpbMFGmg9h14mPkULpokVooHPFuwdSOLMx
         1wEwNdSoMIiypeHnakK5c+6OOOoEUkcEnj+WW0RjBDyRaS+TVS5dqU0W79n9QBzbEPcn
         JgfBRyEl/kHUIMNEnjxv5GplbSv1PkReUNaCWIlUYlVCx5SWmTVvJTmNX7KQlFZFd009
         sENRtEMPNRyED5CWeUJgO2MhWPoaR1csrBRVffGeK/5ev6iPPwrs0m12xrWx0NdLkM/q
         /oJ4yr9sQDyH1ZuI5iz/y8Lh4qEqSS3hUPOIDYovOzC74Ms16CfgWtyS5OtfjFTScuyO
         ZrKg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798510579; x=1799115379; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JNZVoOuqOGfirGg/7nhiwkt+1jca686ngIdTt9Xrt5I=;
        b=F7VOU0LZjNfXdqVHH0EZtCYVUEOJSRH/hwodBNSmSG8s9N4VN7VUuyvuKtebZy38kx
         d2lU16DKbumPCnpuGGXnhYKAG5x7H3qrh/aRSTMKtViJFJQHVk7SgR6E+gwWEcmn+LcJ
         zCX3iV2OoKKKFtvWIoF2top0MiNBenLjx0V24W4tXrkyO3I45wDlvW+XR+Vj4ezYTkz7
         YcNBHXvZGWrc6sAeSmyQYLtDEFdQBFhrXWK0UDkL4OQya+a8YpuPUp+JQSpjcp2i27Wq
         ApWW4gyDlEj7oosNhbArcA3S8XE18k6FSBHMi8tP34hLDXeY7hN88jHyhWT6t8zuX1XZ
         sjbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798510579; x=1799115379;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=JNZVoOuqOGfirGg/7nhiwkt+1jca686ngIdTt9Xrt5I=;
        b=DWxcvlTPDfrpS1Dk8B7UaUt23pPyfBkrk8FJUmvD1en9A4RVKdJejsvQgKk1B2++hR
         A/d9lab/UWwlNM5qyvUWYMvRxkbTaNE1v8TJRmSOFthYDdBW2jjclf4xsfeq1VOtoQ3y
         Bu/nQNbWvrOZLQ1RUTRDmnFRprpOjgLH4XhHhYBgjRoTGI4Wn6ODjnNIRiGkk9DzJJdf
         uPuLG8Geaiz5cAC/AXlrAhniKdp3cVgUQJCaOpvm3Z00UEA7q6ltWm4CelOyIsm2p2dN
         bBZRgam8XlNuNeLVbJ7cqy/rS3Hy8jjESLLQ4XSSzykfvL2A9nD0yObeWpteLH3i3rMQ
         Hvng==
X-Gm-Message-State: AB4q+uFGhWvozaTRG90BpQXCcglAjg1ev9qpNn79/fS94zfyZmYbUmOv
	1SOx9gHJZb3Kp2j7dYqLQ4WZsgHR1QH1ivElLcARvPnI8U2Y3pYnrOhkikGxUishIdVrPvzqLdM
	b5OTne012WslLYQ8ya5oItYIA0Pe+EhHwpkO4BOE=
X-Gm-Gg: AZFdTZfbjbbrQmnG7j5glxN7gtAbtyWD+vBINJ1EVwySYB8XRCFXSJuRO8BZcollebW
	L9kCsV8jfpuQoVMr79cRr7r9zClSzYldaUlfk6Br4RWHrJQ+HLMNzjnplnKapXP4KBZpvaTp9EU
	fEQg4EJwM6y8GSabrTfph2xF/zu1aD0ZQbTmCGtJfDoJrPlKYmW/8tik8c3LXySC4tLy1Eo3VrJ
	3ZohC+z3la6pp0i/DGcxIp6U3kgVA4Njf3rI2gsrBGVHjCRGcoYYyA9vkFu8lWpBzEdDfAPtvyY
	hDL2yMFUePraSm2loEgeiaZaTQEynPdgjHxDeseFPQ0hvDd9v9Sv4We0BYH91dYQZth14VPEk+w
	Ef0rhvCSH23MRf2ZPpAU/d8tjil+eV6qa6jg5A5nqJlDIZtC5E6Tb7gJdBFR3ioOv00k/35ZgYx
	erjbQaSDabte28jyjugRw1zGtUSODQtWxOtGvHJb4YPieTwWO/UcI2NgMgbUq8QznY868NHd40N
	Q==
X-Received: by 2002:a17:902:d4ce:b0:2f7:ca15:86a with SMTP id
 d9443c01a7336-2f7ca150a9bmr99327455ad.6.1798510578625; Mon, 28 Dec 2026
 18:16:18 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: nxn <nxn3232@gmail.com>
Date: Tue, 29 Dec 2026 11:16:06 +0900
X-Gm-Features: Aa3M54p1MRlBigIZ_FhmErDbNxtWIVodgLzwIpKXFvB2kA4GF5917ugw6-vNyR4
Message-ID: <CAK08JubjgUfVD2OVicD=7uA7LojzsnbXGUoODsRsyh6dh=xv-w@mail.gmail.com>
Subject: [PATCH bpf-next] libbpf: index extern BTF lookups to avoid quadratic
 object open
To: bpf@vger.kernel.org
Cc: andrii@kernel.org, daniel@iogearbox.net, ast@kernel.org
Content-Type: text/plain; charset="UTF-8"

bpf_object__collect_externs() rescans all BTF types for every extern
symbol (find_extern_btf_id()), rescans DATASEC var_secinfos for every
extern (find_extern_sec_btf_id()), and rescans the externs array for
every DATASEC entry (find_extern_by_name()). Opening a crafted BPF
object with many __ksym externs is therefore quadratic in the number
of externs, before any program is loaded.

Measured with bpf_object__open() on objects containing N referenced
__ksym extern variables with long common-prefix names:

  N=8000 (3.4MB object): 1.15s -> 0.10s
  N=16000 (6.6MB object): 3.80s -> 0.35s
  N=32000 (13MB object): 13.13s -> 0.68s

Build name->BTF-ID, type-ID->DATASEC-ID and name->extern hashmap
indexes once in bpf_object__collect_externs() and use them for the
per-extern lookups. First-match semantics of the previous linear
scans are preserved (HASHMAP_ADD). Normal objects with __kconfig and
__ksym externs (variable and function) open unchanged; ASan/UBSan
clean on the reproducer and the normal object.

AI assistance disclosure: this patch was prepared with AI assistance
and verified locally as described above.
Assisted-by: Muse (Meta Muse Spark)
Signed-off-by: Mitsuyoshi Nagahara <nxn3232@gmail.com>
---
 tools/lib/bpf/libbpf.c | (see diff below)
 1 file changed

diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
index 1efdd4b..2315bf6 100644
--- a/tools/lib/bpf/libbpf.c
+++ b/tools/lib/bpf/libbpf.c
@@ -4326,63 +4326,7 @@ static bool sym_is_subprog(const Elf64_Sym
*sym, int text_shndx)
  return (bind == STB_GLOBAL || bind == STB_WEAK) && type == STT_FUNC;
 }

-static int find_extern_btf_id(const struct btf *btf, const char *ext_name)
-{
- const struct btf_type *t;
- const char *tname;
- int i, n;
-
- if (!btf)
- return -ESRCH;
-
- n = btf__type_cnt(btf);
- for (i = 1; i < n; i++) {
- t = btf__type_by_id(btf, i);
-
- if (!btf_is_var(t) && !btf_is_func(t))
- continue;
-
- tname = btf__name_by_offset(btf, t->name_off);
- if (strcmp(tname, ext_name))
- continue;
-
- if (btf_is_var(t) &&
- btf_var(t)->linkage != BTF_VAR_GLOBAL_EXTERN)
- return -EINVAL;

- if (btf_is_func(t) && btf_func_linkage(t) != BTF_FUNC_EXTERN)
- return -EINVAL;
-
- return i;
- }
-
- return -ENOENT;
-}
-
-static int find_extern_sec_btf_id(struct btf *btf, int ext_btf_id) {
- const struct btf_var_secinfo *vs;
- const struct btf_type *t;
- int i, j, n;
-
- if (!btf)
- return -ESRCH;
-
- n = btf__type_cnt(btf);
- for (i = 1; i < n; i++) {
- t = btf__type_by_id(btf, i);
-
- if (!btf_is_datasec(t))
- continue;
-
- vs = btf_var_secinfos(t);
- for (j = 0; j < btf_vlen(t); j++, vs++) {
- if (vs->type == ext_btf_id)
- return i;
- }
- }
-
- return -ENOENT;
-}

 static enum kcfg_type find_kcfg_type(const struct btf *btf, int id,
          bool *is_signed)
@@ -4506,12 +4450,97 @@ static int add_dummy_ksym_var(struct btf *btf)
  return dummy_var_btf_id;
 }

+static size_t extern_name_hash_fn(long key, void *ctx)
+{
+ return str_hash((const char *)key);
+}
+
+static bool extern_name_equal_fn(long key1, long key2, void *ctx)
+{
+ return strcmp((const char *)key1, (const char *)key2) == 0;
+}
+
+static size_t extern_id_hash_fn(long key, void *ctx)
+{
+ return key;
+}
+
+static bool extern_id_equal_fn(long key1, long key2, void *ctx)
+{
+ return key1 == key2;
+}
+
+/*
+ * Build name -> BTF type ID index of all VAR/FUNC types and
+ * VAR/FUNC type ID -> containing DATASEC type ID index, so that
+ * per-extern lookups in bpf_object__collect_externs() are O(1)
+ * instead of rescanning all BTF types for every extern symbol
+ * (quadratic in the number of externs for crafted objects).
+ * First match wins, matching the previous linear scans.
+ */
+static int build_extern_btf_maps(const struct btf *btf,
+ struct hashmap **btf_id_map,
+ struct hashmap **sec_map)
+{
+ int i, j, n, err;
+
+ *btf_id_map = hashmap__new(extern_name_hash_fn,
+ extern_name_equal_fn, NULL);
+ *sec_map = hashmap__new(extern_id_hash_fn, extern_id_equal_fn, NULL);
+ if (!*btf_id_map || !*sec_map)
+ return -ENOMEM;
+
+ n = btf__type_cnt(btf);
+ for (i = 1; i < n; i++) {
+ const struct btf_type *t = btf__type_by_id(btf, i);
+ const struct btf_var_secinfo *vs;
+
+ if (btf_is_var(t) || btf_is_func(t)) {
+ err = hashmap__add(*btf_id_map,
+ btf__name_by_offset(btf, t->name_off),
+ i);
+ if (err && err != -EEXIST)
+ return err;
+ }
+ if (!btf_is_datasec(t))
+ continue;
+ vs = btf_var_secinfos(t);
+ for (j = 0; j < btf_vlen(t); j++, vs++) {
+ err = hashmap__add(*sec_map, vs->type, i);
+ if (err && err != -EEXIST)
+ return err;
+ }
+ }
+ return 0;
+}
+
+static int find_extern_btf_id_map(const struct btf *btf,
+ const struct hashmap *btf_id_map,
+ const char *ext_name)
+{
+ const struct btf_type *t;
+ long id;
+
+ if (!btf)
+ return -ESRCH;
+ if (!hashmap__find(btf_id_map, ext_name, &id))
+ return -ENOENT;
+ t = btf__type_by_id(btf, id);
+ if (btf_is_var(t) && btf_var(t)->linkage != BTF_VAR_GLOBAL_EXTERN)
+ return -EINVAL;
+ if (btf_is_func(t) && btf_func_linkage(t) != BTF_FUNC_EXTERN)
+ return -EINVAL;
+ return id;
+}
+
 static int bpf_object__collect_externs(struct bpf_object *obj)
 {
  struct btf_type *sec, *kcfg_sec = NULL, *ksym_sec = NULL;
  const struct btf_type *t;
  struct extern_desc *ext;
- int i, n, off, dummy_var_btf_id;
+ struct hashmap *btf_id_map = NULL, *sec_map = NULL;
+ struct hashmap *extern_map = NULL;
+ int i, n, off, dummy_var_btf_id, err = 0;
  const char *ext_name, *sec_name;
  Elf_Scn *scn;
  Elf64_Shdr *sh;
@@ -4531,11 +4560,19 @@ static int bpf_object__collect_externs(struct
bpf_object *obj)
  n = sh->sh_size / sh->sh_entsize;
  pr_debug("looking for externs among %d symbols...\n", n);

+ if (obj->btf) {
+ err = build_extern_btf_maps(obj->btf, &btf_id_map, &sec_map);
+ if (err)
+ goto cleanup;
+ }
+
  for (i = 0; i < n; i++) {
   Elf64_Sym *sym = elf_sym_by_idx(obj, i);

- if (!sym)
- return -LIBBPF_ERRNO__FORMAT;
+ if (!sym) {
+ err = -LIBBPF_ERRNO__FORMAT;
+ goto cleanup;
+ }
   if (!sym_is_extern(sym))
    continue;
   ext_name = elf_sym_str(obj, sym->st_name);
@@ -4544,31 +4581,45 @@ static int bpf_object__collect_externs(struct
bpf_object *obj)

   ext = obj->externs;
   ext = libbpf_reallocarray(ext, obj->nr_extern + 1, sizeof(*ext));
- if (!ext)
- return -ENOMEM;
+ if (!ext) {
+ err = -ENOMEM;
+ goto cleanup;
+ }
   obj->externs = ext;
   ext = &ext[obj->nr_extern];
   memset(ext, 0, sizeof(*ext));
   obj->nr_extern++;

- ext->btf_id = find_extern_btf_id(obj->btf, ext_name);
+ ext->btf_id = find_extern_btf_id_map(obj->btf, btf_id_map, ext_name);
   if (ext->btf_id <= 0) {
    pr_warn("failed to find BTF for extern '%s': %d\n",
     ext_name, ext->btf_id);
- return ext->btf_id;
+ err = ext->btf_id;
+ goto cleanup;
   }
   t = btf__type_by_id(obj->btf, ext->btf_id);
   ext->name = strdup(btf__name_by_offset(obj->btf, t->name_off));
- if (!ext->name)
- return -ENOMEM;
+ if (!ext->name) {
+ err = -ENOMEM;
+ goto cleanup;
+ }
   ext->sym_idx = i;
   ext->is_weak = ELF64_ST_BIND(sym->st_info) == STB_WEAK;

- ext->sec_btf_id = find_extern_sec_btf_id(obj->btf, ext->btf_id);
+ {
+ long sec_id;
+
+ if (sec_map &&
+ hashmap__find(sec_map, ext->btf_id, &sec_id))
+ ext->sec_btf_id = sec_id;
+ else
+ ext->sec_btf_id = -ENOENT;
+ }
   if (ext->sec_btf_id <= 0) {
    pr_warn("failed to find BTF for extern '%s' [%d] section: %d\n",
     ext_name, ext->btf_id, ext->sec_btf_id);
- return ext->sec_btf_id;
+ err = ext->sec_btf_id;
+ goto cleanup;
   }
   sec = (void *)btf__type_by_id(obj->btf, ext->sec_btf_id);
   sec_name = btf__name_by_offset(obj->btf, sec->name_off);
@@ -4577,7 +4628,8 @@ static int bpf_object__collect_externs(struct
bpf_object *obj)
    if (btf_is_func(t)) {
     pr_warn("extern function %s is unsupported under %s section\n",
      ext->name, KCONFIG_SEC);
- return -ENOTSUP;
+ err = -ENOTSUP;
+ goto cleanup;
    }
    kcfg_sec = sec;
    ext->type = EXT_KCFG;
@@ -4585,19 +4637,22 @@ static int bpf_object__collect_externs(struct
bpf_object *obj)
    if (ext->kcfg.sz <= 0) {
     pr_warn("failed to resolve size of extern (kcfg) '%s': %d\n",
      ext_name, ext->kcfg.sz);
- return ext->kcfg.sz;
+ err = ext->kcfg.sz;
+ goto cleanup;
    }
    ext->kcfg.align = btf__align_of(obj->btf, t->type);
    if (ext->kcfg.align <= 0) {
     pr_warn("failed to determine alignment of extern (kcfg) '%s': %d\n",
      ext_name, ext->kcfg.align);
- return -EINVAL;
+ err = -EINVAL;
+ goto cleanup;
    }
    ext->kcfg.type = find_kcfg_type(obj->btf, t->type,
        &ext->kcfg.is_signed);
    if (ext->kcfg.type == KCFG_UNKNOWN) {
     pr_warn("extern (kcfg) '%s': type is unsupported\n", ext_name);
- return -ENOTSUP;
+ err = -ENOTSUP;
+ goto cleanup;
    }
   } else if (strcmp(sec_name, KSYMS_SEC) == 0) {
    ksym_sec = sec;
@@ -4606,17 +4661,37 @@ static int bpf_object__collect_externs(struct
bpf_object *obj)
             &ext->ksym.type_id);
   } else {
    pr_warn("unrecognized extern section '%s'\n", sec_name);
- return -ENOTSUP;
+ err = -ENOTSUP;
+ goto cleanup;
   }
  }
  pr_debug("collected %d externs total\n", obj->nr_extern);

- if (!obj->nr_extern)
- return 0;
+ if (!obj->nr_extern) {
+ err = 0;
+ goto cleanup;
+ }

  /* sort externs by type, for kcfg ones also by (align, size, name) */
  qsort(obj->externs, obj->nr_extern, sizeof(*ext), cmp_externs);

+ /* index externs by name for DATASEC processing below, avoiding
+ * a linear find_extern_by_name() scan per DATASEC entry
+ */
+ extern_map = hashmap__new(extern_name_hash_fn,
+ extern_name_equal_fn, NULL);
+ if (!extern_map) {
+ err = -ENOMEM;
+ goto cleanup;
+ }
+ for (i = 0; i < obj->nr_extern; i++) {
+ err = hashmap__add(extern_map, obj->externs[i].name,
+ &obj->externs[i]);
+ if (err && err != -EEXIST)
+ goto cleanup;
+ }
+ err = 0;
+
  /* for .ksyms section, we need to turn all externs into allocated
   * variables in BTF to pass kernel verification; we do this by
   * pretending that each extern is a 8-byte variable
@@ -4650,11 +4725,13 @@ static int bpf_object__collect_externs(struct
bpf_object *obj)

    vt = (void *)btf__type_by_id(obj->btf, vs->type);
    ext_name = btf__name_by_offset(obj->btf, vt->name_off);
- ext = find_extern_by_name(obj, ext_name);
+ if (!hashmap__find(extern_map, ext_name, &ext))
+ ext = NULL;
    if (!ext) {
     pr_warn("failed to find extern definition for BTF %s '%s'\n",
      btf_kind_str(vt), ext_name);
- return -ESRCH;
+ err = -ESRCH;
+ goto cleanup;
    }
    if (btf_is_func(vt)) {
     const struct btf_type *func_proto;
@@ -4705,17 +4782,23 @@ static int bpf_object__collect_externs(struct
bpf_object *obj)

    t = btf__type_by_id(obj->btf, vs->type);
    ext_name = btf__name_by_offset(obj->btf, t->name_off);
- ext = find_extern_by_name(obj, ext_name);
+ if (!hashmap__find(extern_map, ext_name, &ext))
+ ext = NULL;
    if (!ext) {
     pr_warn("failed to find extern definition for BTF var '%s'\n",
      ext_name);
- return -ESRCH;
+ err = -ESRCH;
+ goto cleanup;
    }
    btf_var(t)->linkage = BTF_VAR_GLOBAL_ALLOCATED;
    vs->offset = ext->kcfg.data_off;
   }
  }
- return 0;
+cleanup:
+ hashmap__free(btf_id_map);
+ hashmap__free(sec_map);
+ hashmap__free(extern_map);
+ return err;
 }

 static bool prog_is_subprog(const struct bpf_object *obj, const
struct bpf_program *prog)

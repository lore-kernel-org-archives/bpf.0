Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667767;
	b=dILMQWNheKzcN1bVWuwOxSpSy89BEqtv/C3rnzGTABKhKQn+szXuVrys5fl9bxGYuGKq
	 LG6pXNJSau2bJxu9qLLwEDPLTqF1SH/6nLtOmgwb1YitIPvC0FGsnFZ7DI+zedn1j8Hn8
	 RukNMdgbUj8v9eRVdGZGGusiZvzZ4jeJAXypgH6Utw1fFwZMDXvpUUfsAxd6DjzFCO9Yk
	 8pFiSKyrqyU4MJMFXHz7GEyjsWL7D+AejKve94P2SrqjrEwZwG50Mwf8ZqqldpZFXd/57
	 U3b74Va64wnE5b1/7MhVuZWp3v2X6qif+FhATRB/cLdnbqgSzQ1r2txlkVKVu8CcAxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667767;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Ig6qizsfv0wiYKYchbyh0WShrE8rxKyQ5ynN0YppeQ8=;
	b=SpJX3PpwOd2mdhRrfY2BJ+itW/ngZqUTV6rOLa71jK/S2XW3cmLsJzMk5lpXsf2eSzXT
	 Ox2yVuKa8aV47Fy1MbZRk8Xs+OLvNuZI5Nlz0uMgcFgrG68ED2bDinHz/7sLjD4QiOLbs
	 v4zPsg6ZOYbJVl786RFq5EAG52WXvr/bNU5UJkWHEqMEUGmZpwBsVz4h5EkQ5UeOEunEx
	 q5BCbfmaUfblemSjJYMdd2iuEyqvBE8W7Lp5mMXE3mS9RGcQaisde00KwbGLLWT2bReE7
	 458gQkwtTlcLCqVUtwAO8KaNSeoz3z0YBCy0XH09W1KwczAoD429nUVad79h3VE41pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PJlCT4+v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38549606A32D
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 18:22:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PJlCT4+v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AFFEB1F00936;
	Mon,  7 Dec 2026 18:22:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796667766;
	bh=Ig6qizsfv0wiYKYchbyh0WShrE8rxKyQ5ynN0YppeQ8=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=PJlCT4+vuSkPgoe26pYgDDHjty27gIxXp3QccQEfem0rVHf0ETA7iJY4xWFsvwRFU
	 5H+YjIZy+xhxRu+sKaLWKQamWypipIjNFGgj4sxcEb8MPcI1aGyRzEHgll7R0hascU
	 osHGJ9ym+bzwyaG5eAfS97BhJGkIvjRJeSRO+yPnwiwdH6g8wlyuliyyBacNLULFpF
	 0UkpgVMV4jSWWwXgRj2kIXYoZ7xcHF24Q4nJfSGqZvndyZyl4HgJwQ5eT4rCf/2197
	 txajtU5KtOk+LDbc5gg1tUkoW5SELub/EhXDR5RmTOjAG4vl9r7XJV1oVY52oxrGoE
	 7DWtwiOlnyDQQ==
Message-ID: <sashiko-outbox-254719@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 bpf-next 4/5] libbpf: Take only functions of a module
 for a module glob
Reply-To: sashiko-reviews@lists.linux.dev
To: "Anton Protopopov" <a.s.protopopov@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <20261207162225.83915-5-a.s.protopopov@gmail.com>
References: <20261207162225.83915-1-a.s.protopopov@gmail.com>
 <20261207162225.83915-5-a.s.protopopov@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 18:22:46 +0000
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] libbpf: load_module_syms() ignores /proc/kallsyms symbol type
- [Medium] libbpf: add_func_id_by_glob() misattributes module kallsyms
  to vmlinux BTF
- [Low] libbpf: NULL passed to qsort() and bsearch() when module has no
  symbols
- [Low] libbpf: load_module_syms() sym_name buffer smaller than
  KSYM_NAME_LEN
- [Low] libbpf: qsort() and bsearch() called with NULL when mod_syms.cnt
  is 0
--

commit 46e6a30e975a0c3feb897c79bac1645fad2784e6
Author: Anton Protopopov <a.s.protopopov@gmail.com>

libbpf: Take only functions of a module for a module glob

When resolving a tracing_multi glob for a kernel module, this commit
loads the module's symbols from /proc/kallsyms and includes a vmlinux
BTF_KIND_FUNC only when its name appears among those symbols.

> diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
> index 0384057b54dc0..eca9b22f625b5 100644
> --- a/tools/lib/bpf/libbpf.c
> +++ b/tools/lib/bpf/libbpf.c
> @@ -13924,8 +13924,67 @@ bool btf_type_is_traceable_func(const struct btf=
 *btf, const struct btf_type *t)

[ ... ]

> +static int load_module_syms(const char *mod_name, struct module_syms *sy=
ms)
> +{
> +	char line[1024], sym_name[500], sym_mod[64];

[Severity: Low]
Should sym_name be sized to KSYM_NAME_LEN (512) with %511s instead of
500 and %499s?

The kernel allows module symbol names up to 511 characters in
/proc/kallsyms.  For a 500-to-511-character name, %499s stops mid-name,
so the following "[%63[^]]]" fails to match and the symbol is silently
skipped.

[ ... ]

> +	while (fgets(line, sizeof(line), f)) {
> +		if (sscanf(line, "%*x %*c %499s [%63[^]]]", sym_name, sym_mod) !=3D 2 =
||
> +		    strcmp(sym_mod, mod_name))
> +			continue;

[Severity: Medium]
Should this check the symbol type character instead of discarding it
with %*c?

Under CONFIG_KALLSYMS_ALL=3Dy, /proc/kallsyms includes non-executable
module symbols (data, rodata, bss, percpu), and livepatch modules also
expose undefined (u/U) imported symbols.  If any such symbol shares a
name with a matching vmlinux BTF_KIND_FUNC that is absent from the
module's own BTF, add_func_id_by_glob() includes the vmlinux BTF ID and
bpf_check_attach_btf_id_multi() rejects the entire tracing_multi link
with -ENOENT.  Restricting to executable function types (t, T, w, W)
avoids those failures and avoids storing and sorting non-function
symbols.

[ ... ]

> +	qsort(syms->names, syms->cnt, sizeof(*syms->names), avail_func_cmp);
> +	return 0;
> +}

[Severity: Low]
Can syms->names be NULL here when no /proc/kallsyms entries match
mod_name?

If a module is unloaded before /proc/kallsyms is read (or exposes no
core symbols), syms->cnt stays 0 and syms->names stays NULL.  Passing a
NULL base pointer to qsort() here and to bsearch() in
add_func_id_by_glob() is undefined behavior under C11 and triggers
UBSan nonnull-attribute failures.  Guarding qsort() with if (syms->cnt)
and skipping the vmlinux loop when !mod_syms.cnt matches the other
qsort()/bsearch() callers in libbpf.c.

[ ... ]

> @@ -13937,7 +13996,10 @@ static int add_func_id_by_glob(const struct btf =
*btf, __u32 type_id, const char
>  		return 0;
>  	if (!btf_type_is_traceable_func(btf, t))
>  		return 0;
> -	if (skip_own && btf__find_by_name_kind_own(btf, name, BTF_KIND_FUNC) > =
0)
> +	if (mod_syms &&
> +	    (btf__find_by_name_kind_own(btf, name, BTF_KIND_FUNC) > 0 ||
> +	     !bsearch(&name, mod_syms->names, mod_syms->cnt, sizeof(*mod_syms->=
names),
> +		      avail_func_cmp)))
>  		return 0;

[Severity: Medium]
Can matching a vmlinux BTF_KIND_FUNC by /proc/kallsyms name attach a
mismatched trampoline to a module function whose BTF was omitted by
pahole?

Kernel builds pass optimized_func, consistent_func, and
--lang_exclude=3Drust to pahole (scripts/Makefile.btf), intentionally
omitting BTF_KIND_FUNC entries for module functions with inconsistent
prototypes, optimized ABIs, or Rust definitions.  When such an
ftraceable module function shares a name with an unrelated vmlinux
BTF_KIND_FUNC matching the glob, btf_remap_func_id() keeps the vmlinux
BTF ID and bpf_check_attach_btf_id_multi() builds a trampoline at the
module function address using vmlinux's btf_func_model.

If the module function takes more arguments or uses a different ABI, the
trampoline fails to save and restore live argument registers across BPF
execution, risking kernel memory corruption or a crash.  Similarly, if a
non-ftraceable module function (such as notrace or assembly) collides
with a matching vmlinux BTF_KIND_FUNC, !ftrace_location(addr) rejects
the entire tracing_multi link with -ENOENT.

[ ... ]

> @@ -13963,15 +14027,25 @@ collect_btf_func_ids_by_glob(const struct btf *=
btf, const char *pattern, __u32 *
>  	 */
>  	start_id =3D base_btf ? btf__type_cnt(base_btf) : 1;
>  	for (type_id =3D start_id; type_id < nr_types; type_id++) {
> -		err =3D add_func_id_by_glob(btf, type_id, pattern, false, ids, &cap, &=
cnt);
> +		err =3D add_func_id_by_glob(btf, type_id, pattern, NULL, ids, &cap, &c=
nt);
>  		if (err)
>  			goto err_out;
>  	}
> +	if (!base_btf)
> +		return cnt;
> +
> +	/* The FUNCs of vmlinux only for the symbols of the module */
> +	err =3D load_module_syms(mod_name, &mod_syms);
> +	if (err)
> +		goto err_out;
>  	for (type_id =3D 1; type_id < start_id; type_id++) {
> -		err =3D add_func_id_by_glob(btf, type_id, pattern, true, ids, &cap, &c=
nt);
> +		err =3D add_func_id_by_glob(btf, type_id, pattern, &mod_syms, ids, &ca=
p, &cnt);
>  		if (err)
> -			goto err_out;
> +			break;
>  	}
> +	free_module_syms(&mod_syms);

[Severity: Low]
Should this skip the vmlinux BTF loop when mod_syms.cnt is 0?

When /proc/kallsyms has no symbols for mod_name (for example, if the
module was unloaded after load_module_btfs() cached its BTF), no vmlinux
function can match, yet this loop still walks every base vmlinux BTF
type and calls bsearch() with mod_syms.names =3D=3D NULL.  Returning cnt
early when !mod_syms.cnt avoids both the wasted scan and the NULL
bsearch() call.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207162225.8391=
5-1-a.s.protopopov@gmail.com?part=3D4

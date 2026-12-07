Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662030;
	b=pxvE7/kkZV0QjxjDlQwfZhcKKraeiArvY6RAzlKUmJAfjeVv/tgEpS1JwC/9d0UFeBni
	 goudtPL5Y+lv5xxhdCqHEyA76gWaeuFmPDQ+nTdI1IzuuND1+BWwjuOieg8bMQ4BZnEs5
	 jrma9s2GcRpxE4S6b/w3j+N+63BKAg1P9d5yMhMy8TH8HruO9r7RkPpBL2knVz1Yxxeje
	 C8++QGCfqjsBQYYajW+quUDG84AM/vV9knBturw7Fj/uCt6z0MMoe5NJeYpqoDMxTNNoO
	 ICtEhjgsd6i340kf3BmWXihBZFIEFw6fH6yl70k79LfAciXs9EgSCJsUxfznd6hvotw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662030;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=+E0h+3WF5n8oWPPmr5M3vlTQPR2MaYkkHi5wJ8GGsQ8=;
	b=lriIdL0WHo0RZOMNDGCREOzY7KP9X/bTDbGpe7eIlGHhViCKcUKEy6wFztFCEnHNKQ1l
	 0KRPd6+L0IKrjPVV/SAiZ+zXvz105ikMWBckaJ8YCJ85/e/2DtaNvATfZHmhiFXR8YdgR
	 dt498q3SeZcpJOHfWAIPU+It28dcdHayD05ToyIyM8KntB1g46mxycgK2Bcmpq+HKubOV
	 1PGTaAZz0E6eUAVxnDn85WslcbEAS9n5R+FHOigjKioCQOkYvDvLyY/eoIcY/DiYaQHdX
	 HzWh9Madfnvz6WgW7uFCrtx9ETvcAbd2mpuh2fl4XqWezUdQcidAHewLxgdsUICdxGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="D9gX//SV";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACA81606A31D
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 16:47:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D9gX//SV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B929A1F00A13;
	Mon,  7 Dec 2026 16:47:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796662030;
	bh=+E0h+3WF5n8oWPPmr5M3vlTQPR2MaYkkHi5wJ8GGsQ8=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=D9gX//SVLL/qmj2wy606AKg90MwG/gqvenMR5cizHlw/XH/Rd0PIzxcKydbdsw0kl
	 ZdCilnvELNJjAd4yMVYFnSK3VWwWAdTTd0G6+jfIIhC3OdUYHj2iIAGBlnftH0/9n4
	 i0YYRvduyyIupB+tF7pyAndxyZDd5qUtovDXiELt4aRFM1DKUi4784ucq0vLGTwQKA
	 E/mS0HdhlzpRFE0dTaDRDEuKgpEd5XS97Dz2I+ZZ5fggS34D+6e0T8PEuM/icd27Fq
	 uZySbiz7y8y/dOAmhbvOfg+JGc950hojUvOOD5b1ebd7uFV2eGryQc2omn+3B82L1z
	 UXq0wzqDBw93w==
Content-Type: multipart/mixed; boundary="===============2448889022157633251=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <1a56ba08eea3ae7eea86f1f18c83d48f4df3b859defaf6df59e5ef173db580d2@mail.kernel.org>
In-Reply-To: <20261207162225.83915-5-a.s.protopopov@gmail.com>
References: <20261207162225.83915-5-a.s.protopopov@gmail.com>
Subject: Re: [PATCH v3 bpf-next 4/5] libbpf: Take only functions of a module for a module glob
From: bot+bpf-ci@kernel.org
To: a.s.protopopov@gmail.com,bpf@vger.kernel.org,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,john.fastabend@gmail.com,vmalik@redhat.com
Cc: a.s.protopopov@gmail.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Mon,  7 Dec 2026 16:47:08 +0000 (UTC)

--===============2448889022157633251==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> libbpf: Take only functions of a module for a module glob

TL;DR: Module glob attach now reads /proc/kallsyms eagerly, so it may fail
where it worked before (no /proc, LSM denial), even for globs matching only
module functions. Suggests lazy loading; commit message omits this dependency.

> diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
> --- a/tools/lib/bpf/libbpf.c
> +++ b/tools/lib/bpf/libbpf.c

[ ... ]

> @@ -13963,15 +14027,25 @@ collect_btf_func_ids_by_glob(const struct btf *btf, const char *pattern, __u32 *
>  	 */
>  	start_id = base_btf ? btf__type_cnt(base_btf) : 1;
>  	for (type_id = start_id; type_id < nr_types; type_id++) {
> -		err = add_func_id_by_glob(btf, type_id, pattern, false, ids, &cap, &cnt);
> +		err = add_func_id_by_glob(btf, type_id, pattern, NULL, ids, &cap, &cnt);
>  		if (err)
>  			goto err_out;
>  	}
> +	if (!base_btf)
> +		return cnt;
> +
> +	/* The FUNCs of vmlinux only for the symbols of the module */
> +	err = load_module_syms(mod_name, &mod_syms);
> +	if (err)
> +		goto err_out;

Can this make a module glob fail where it used to work?

load_module_syms() runs as soon as base_btf is set, before any vmlinux
FUNC has passed glob_match(), btf_type_is_traceable_func() or the own-FUNC
check.  If fopen("/proc/kallsyms") fails, the error is returned through
err_out and bpf_program__attach_tracing_multi() fails, even for a glob
that matches only FUNCs owned by the module.

For example, "bpf_testmod:bpf_testmod_fentry_test*" in
test_module_link_api_pattern() never needs the symbol list, but would now
fail in a mount namespace without /proc, with ProcSubset=pid, or when an
LSM denies the read.

This also adds a full /proc/kallsyms read and parse to every module glob
attach, even when no vmlinux FUNC matches.

Would it work to load the symbols lazily on the first vmlinux FUNC that
passes the other checks in add_func_id_by_glob()?  bpf_fentry_test1()
would still be rejected for "bpf_testmod:bpf_fentry_*", and globs that
match only the module's own functions would not depend on /proc/kallsyms.

The commit message also does not mention the new dependency on
/proc/kallsyms or what happens when it is unavailable.

>  	for (type_id = 1; type_id < start_id; type_id++) {
> -		err = add_func_id_by_glob(btf, type_id, pattern, true, ids, &cap, &cnt);
> +		err = add_func_id_by_glob(btf, type_id, pattern, &mod_syms, ids, &cap, &cnt);
>  		if (err)
> -			goto err_out;
> +			break;
>  	}

[ ... ]


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/47866788067
--===============2448889022157633251==--

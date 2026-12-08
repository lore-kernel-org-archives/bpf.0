Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796695101;
	b=ehLgacnllUL6rRFbBO69nj2ID+ZrDqkIdxR2eVZQK5pDVSWuG7p9x8281IrJqZge733i
	 smEQ9/bbG4hQzvpUJDAdyvqTcB/DBc5tx7gYXSmpJhXrZMspIpUwfyTaAmB78BdUSZYxa
	 hcTNL0hmsz1EC/T1PbRrq7V+qma2EAd8XTdhe7CYWPG/9jRey7ry9Jvj+EZnIl8gTlV+v
	 WlG3LEJUN5eH1Z9mXeMaDfqGCqRhsmjvM3Mf6AC2UlzfKAKLA1YpSXfJVvhEY5Df7+noe
	 RRZD+NbcO6M1U/qTrAx+ulkf1yzIKQ3B/GBOykdFVPzfrHvISr7saJcC4gM0VKo9oFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796695101;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4I9D4icyVzG5qpm610853FW7m+D9tCenKQYu9+Snwjo=;
	b=ZFdkoHTN6Gvv2IgQkGfSHg4avKxcmErAxg/67jcqxrfUsc6mxf+jWe/zi8dql8wDllwb
	 ThziQ5uSiJM2oJYC4LhdKKzSUFVCkIJ7z/QvGmfEqhaJ1ch6ezqjbgJK3YcBVj8mC4537
	 4APIPIFacq5GjP/Ymc6t0koeTUV9l31vupUMdz/olBxkRY4L3tO8Mv9X+d8wl7/oz1SIu
	 z7gOeIL41NtpWne2WjYTAi7e+XMpaDzmQZNIR7895UoZvUTRcDVZ+m5LebhrC0QSFR89B
	 DlPQc8ksIZ+4ykC/W59ibmx2g8O2q65x+Lre5fpDJMBvJmU2hpI/Pq/ii/DAp8utrCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HlBlEHRN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48913606A31D;
	Tue,  8 Dec 2026 01:58:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HlBlEHRN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 08AC01F0092B;
	Tue,  8 Dec 2026 01:58:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796695100;
	bh=4I9D4icyVzG5qpm610853FW7m+D9tCenKQYu9+Snwjo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HlBlEHRNXeeXZuUVheDfTycLfmymWtoBm7UZzR8uCiZVCuGpKnIVj+SSHjGUa+8VJ
	 5Vh/hO7voH7NTF6PYMoAMm+mQBA7TXmaRbpa3ufA1mqCPpnbCMcwl7UelaVWyJzJja
	 5mRczKdYlKBUpAcD0FA5xl4w3JriKWjHVlCb3FmyTTk2dAYBF7tlTNkZ79dHn2uvcK
	 Z+QXlOG225PQ0x4YzZmaOfcSM33rUuur6t9S1wAqoL7GfQNVZVcQYErVG3Oa4xTt0C
	 oi2NrNstSZxKOPf0Exm1wk4hVaeQYU+TDanK3GTimpZRPVQ7bN0eoQRIxXWk5avfGh
	 7zGMB1n7CpmZA==
Message-ID: <sashiko-outbox-255579@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 2/6] libbpf: Deduplicate DATASEC var_secinfo
 entries
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stephen Brennan" <stephen.s.brennan@oracle.com>, bpf@vger.kernel.org, linux-kbuild@vger.kernel.org, linux-modules@vger.kernel.org
Cc: "Aaron Tomlin" <atomlin@atomlin.com>, "Alexei Starovoitov" <ast@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Andrii Nakryiko" <andrii@kernel.org>, "Arnd
 Bergmann" <arnd@arndb.de>, "Daniel Borkmann" <daniel@iogearbox.net>, "Daniel
 Gomez" <da.gomez@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai" <ihor.solodrai@linux.dev>, "Jiri
 Olsa" <jolsa@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "Luis Chamberlain" <mcgrof@kernel.org>, "Martin
 KaFai Lau" <martin.lau@linux.dev>, "Nathan Chancellor" <nathan@kernel.org>, "Nicolas
 Schier" <nsc@kernel.org>, "Petr Pavlu" <petr.pavlu@suse.com>, "Randy Dunlap" <rdunlap@infradead.org>, "Sami
 Tolvanen" <samitolvanen@google.com>, "Shuah Khan" <shuah@kernel.org>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Song Liu" <song@kernel.org>, "Yonghong
 Song" <yonghong.song@linux.dev>
In-Reply-To: <20261208010400.2462647-3-stephen.s.brennan@oracle.com>
References: <20261208010400.2462647-1-stephen.s.brennan@oracle.com>
 <20261208010400.2462647-3-stephen.s.brennan@oracle.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 01:58:18 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] libbpf: split DATASEC refs to base VARs break
  btf__distill_base()
--

commit fe39064d398f250a863a2c6acc01546bad3daa4f
Author: Stephen Brennan <stephen.s.brennan@oracle.com>

libbpf: Deduplicate DATASEC var_secinfo entries

This commit adds a btf_dedup_datasecs() pass to btf__dedup() that
deduplicates and sorts var_secinfo entries within DATASEC types, warning
on overlapping variables with the same name.

> diff --git a/tools/lib/bpf/btf.c b/tools/lib/bpf/btf.c
> index 2e4ebc43dbe65..c94997b1b6fea 100644
> --- a/tools/lib/bpf/btf.c
> +++ b/tools/lib/bpf/btf.c

[ ... ]

> @@ -6067,6 +6074,96 @@ static int btf_dedup_decl_tags(struct btf_dedup *d)
>  	return 0;
>  }
> =20

[ ... ]

> +static int btf_dedup_datasecs(struct btf_dedup *d)
> +{
> +	struct btf_dedup_secinfo *entries, *prev;
> +	struct btf_var_secinfo *vars;
> +	struct btf_type *t, *var;
> +	__u32 id, i, n, nr, name;
> +	__u64 end;
> +
> +	for (id =3D d->btf->start_id; id < btf__type_cnt(d->btf); id++) {
> +		t =3D btf_type_by_id(d->btf, id);
> +		if (!btf_is_datasec(t))
> +			continue;
> +		nr =3D btf_vlen(t);
> +		if (!nr)
> +			continue;
> +		entries =3D calloc(nr, sizeof(*entries));
> +		if (!entries)
> +			return -ENOMEM;
> +		vars =3D btf_var_secinfos(t);
> +		for (i =3D 0; i < nr; i++) {
> +			if (vars[i].type >=3D btf__type_cnt(d->btf)) {
> +				free(entries);
> +				return -EINVAL;
> +			}
> +			entries[i].var =3D vars[i];
> +			entries[i].var.type =3D resolve_type_id(d, vars[i].type);

[Severity: Medium]
Can resolving var_secinfo.type to a base BTF_KIND_VAR break
btf__distill_base() during external kernel module builds?

In commit "libbpf: Deduplicate VARs, respecting DECL_TAG",
btf_dedup_vars() indexes base BTF VARs (starting at id =3D 1), so a split
VAR matching a vmlinux VAR resolves to a base type ID.  This loop writes
that base ID into the split DATASEC entry.

External module builds pass --distill_base to resolve_btfids, which calls
btf__dedup() followed by btf__distill_base().  Neither
btf_add_distilled_type_ids() nor btf_add_distilled_types() handles
BTF_KIND_VAR, so distillation returns -EINVAL and fails the build.

Deduplicating a module VAR against a base VAR also drops it from the
module's own type ID range searched by btf__find_by_name_kind_own() in
find_ksym_btf_id(), and copying a base VAR into distilled split BTF would
lose its incoming base BTF_KIND_DECL_TAGs.

Restricting btf_dedup_vars() to id >=3D d->btf->start_id would prevent
split VARs and DATASEC entries from aliasing base VARs; otherwise
btf__distill_base() would need to support base BTF_KIND_VAR references
and their incoming decl tags.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208010400.2462=
647-1-stephen.s.brennan@oracle.com?part=3D2

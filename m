Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796694253;
	b=M+7QVVk8oJZexeMEMG70/zynehN+yJ0vm2AnX4M7MWwWAiBFiV5a0wCrCQebOKiE+53G
	 94eBUXOQkDe/TQF3yI7qhhHpoc+5Wi3h/xm5lZ5lvIQXIB3BwAKKZdNJzRMA5L5yHWh3/
	 Z3kVIrmhVoQnAH8S9xPKLIEpU54qu3dYZsaATtn3dYI5N5tYysL70OG9W5+g4f2G/jP0M
	 +YjBeVu4nC8D/t8Ad0bBJWHv/UGkbU5hlsf4Jinm/71/OZCCGtDepiV764UVsvFPSv6r7
	 UcWMb52yVJllEqSWgkKBM4L6nLHM2h+r1npSG+M7zXEw7xPfboochLU6k1UO0RWKVPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796694253;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nxObvUdSTjUCDFGD9PMxgKFSJtuyJ/7woRVS5PmFC+A=;
	b=BX/0ajrSP7jaKNasUEb/tIfeu5uBkBrFNpDUUxxyGgLPzHFWNtnT2oJSt2ufmjAYoWfZ
	 qMbUntvRww1TQ5BUyBHwqXlq7o6jtDJ0h8N1sS5dbfIm/6tR6rYFXXkhpdnl9ZVxiqzMB
	 pbRKhMdIj+OcpHbbwG01fDRWWE+SlcQ1cfCJkXJczZbgfnAzo2GCjYP4SNgZ78a7fJvnl
	 6D9+GhafE9HNsP4L7VlBEb4JzlyfEoh+dznrwj0lgfxAmpTNGDbcAvZCJKZb1irlXVZ3Q
	 qvSIk7KHz0lDz9V3Bb1Jg2cln62869ZxP2fAokLEgJC3XJNUdzq1sg7gxJ7TRXq5N1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DNY6hci1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCFBA606A31D;
	Tue,  8 Dec 2026 01:44:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DNY6hci1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 340841F0092B;
	Tue,  8 Dec 2026 01:44:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796694253;
	bh=nxObvUdSTjUCDFGD9PMxgKFSJtuyJ/7woRVS5PmFC+A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DNY6hci1OID/AIdtzN/BpxOUN2SCBJmBH4lQc2DQlRAM7RtNsqR65zCfbaO+zqiMm
	 xLUtElRi+PJWPcyr8+PbyviRNdlKG+h0XWCYhAQUiI/LN4PdiLbchHIL2xzdc3QtAR
	 YEsP3ZWpE+2Al7Ji1xLwmt5Z5ndHykOp1cOzPsZupDv+UkOptV3sqJn/ulm6q2b+Bx
	 BzcT9hB8N4/0IKj5nclaF0J/kyywUPNCUjJ3sOWLsMxl8KJBasFIOwKo1gSfCNvXLF
	 rtzvwuZtD1jGVFZ3yrRGBm5JDPeuACVUFmU4Eq7m6PiukkmQczLkLPZrCcKhwVbhwk
	 r2g4qa7c0/6dw==
Message-ID: <sashiko-outbox-255549@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 1/6] libbpf: Deduplicate VARs, respecting
 DECL_TAG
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
In-Reply-To: <20261208010400.2462647-2-stephen.s.brennan@oracle.com>
References: <20261208010400.2462647-1-stephen.s.brennan@oracle.com>
 <20261208010400.2462647-2-stephen.s.brennan@oracle.com>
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
Date: Tue, 08 Dec 2026 01:44:11 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] libbpf: btf_dedup_vars() breaks btf__distill_base() on split
  BTF
- [Medium] libbpf: deduplicating VARs corrupts shared types in
  map_btf_datasec_resize()
--

commit 3b7f8e5620d8e8bbdca045fcc38bfc03ed969567
Author: Stephen Brennan <stephen.s.brennan@oracle.com>

libbpf: Deduplicate VARs, respecting DECL_TAG

This commit adds a btf_dedup_vars() pass to libbpf's BTF deduplication so
identical BTF_KIND_VAR types with matching incoming BTF_KIND_DECL_TAG sets
are merged, and splits DECL_TAG deduplication into a separate pass after
VAR deduplication.

> diff --git a/tools/lib/bpf/btf.c b/tools/lib/bpf/btf.c
> index a4bf01403a433..2e4ebc43dbe65 100644
> --- a/tools/lib/bpf/btf.c
> +++ b/tools/lib/bpf/btf.c

[ ... ]

> @@ -5903,12 +5920,144 @@ static int btf_dedup_ref_type(struct btf_dedup *=
d, __u32 type_id)

[ ... ]

> +static int btf_dedup_vars(struct btf_dedup *d)
> +{

[ ... ]

> +	for (id =3D 1; id < type_cnt; id++) {
> +		t =3D btf_type_by_id(d->btf, id);
> +		if (!btf_is_var(t))
> +			continue;
> +		if (id >=3D d->btf->start_id)
> +			t->type =3D resolve_type_id(d, t->type);
> +		h =3D hash_combine(btf_hash_common(t), btf_var(t)->linkage);
> +		count =3D starts[id + 1] - starts[id];
> +		h =3D hash_combine(h, count);
> +		for (i =3D starts[id]; i < starts[id + 1]; i++) {
> +			h =3D hash_combine(h, tags[i].name);
> +			h =3D hash_combine(h, tags[i].kflag);
> +		}
> +		d->map[id] =3D id;
> +		if (id >=3D d->btf->start_id) {
> +			for_each_dedup_cand(d, entry, h) {
> +				cand_id =3D entry->value;
> +				cand =3D btf_type_by_id(d->btf, cand_id);
> +				if (!btf_is_var(cand) || !btf_equal_common(t, cand) ||
> +				    btf_var(t)->linkage !=3D btf_var(cand)->linkage ||
> +				    count !=3D starts[cand_id + 1] - starts[cand_id])
> +					continue;
> +				for (i =3D 0; i < count; i++) {
> +					struct btf_var_tag *a =3D &tags[starts[id] + i];
> +					struct btf_var_tag *b =3D &tags[starts[cand_id] + i];
> +
> +					if (a->name !=3D b->name || a->kflag !=3D b->kflag)
> +						break;
> +				}
> +				if (i =3D=3D count) {
> +					d->map[id] =3D cand_id;
> +					break;
> +				}

[Severity: Medium]
Can merging distinct static BTF_KIND_VAR entries corrupt unrelated maps in
map_btf_datasec_resize()?

When bpf_linker statically links multiple BPF objects containing identical
static array variables, finalize_btf() runs btf__dedup() and now maps both
btf_var_secinfo entries to one shared BTF_KIND_VAR.

If userspace later resizes one of those global data maps via
bpf_map__set_value_size(), map_btf_datasec_resize() in
tools/lib/bpf/libbpf.c updates var_type->type =3D new_array_id in place,
corrupting the other map's array type relative to its DATASEC size.

> +			}
> +		}
> +		if (d->map[id] =3D=3D id && btf_dedup_table_add(d, h, id))
> +			goto out;
> +	}

[Severity: Medium]
Does indexing base BTF VARs (id < d->btf->start_id) break
btf__distill_base() on split BTF?

When a split BTF VAR matches a base BTF VAR, remapping rewrites split
BTF_KIND_DATASEC and BTF_KIND_DECL_TAG entries to reference that base VAR.
Out-of-tree module builds (make M=3D...) run resolve_btfids --distill_base,
which calls btf__dedup() followed by btf__distill_base().

Neither btf_add_distilled_type_ids() nor btf_add_distilled_types() handles
BTF_KIND_VAR, so both fail with -EINVAL.  Simply copying a base VAR into
distilled base BTF would also drop its incoming DECL_TAGs, and merging it
into base BTF hides it from btf__find_by_name_kind_own().

Skipping base BTF VARs here (starting the loop at d->btf->start_id), or
updating btf__distill_base() and split BTF VAR lookups consistently, would
avoid this regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208010400.2462=
647-1-stephen.s.brennan@oracle.com?part=3D1

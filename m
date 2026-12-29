Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798504557;
	b=w+vIvR+2K7cwb3SJOkW1UNabby8CYoKYw6LxKroECfi77OvgqVV06Om9rE1x98NUNNU4
	 G58maL7ZEhHA/jRoz9+8dhRw4lydJUeGHlpE9SFPFWohMryx37ddudtfeT1Hikkin0ZW1
	 FKE9hfFWMGRLuXL+2FJ1lFrBxMLYmdVrzA4hMkBgL4tDwkdm/j5ep4Q+eZRfU5w1/S6br
	 0CE4nddiPR2YLPvZE17ARvW6T/X2ilCoc0gPk+iADLiScWDqgc96TRc/oma626wNkaaSm
	 ODdoBTN51Snz/AVbPljOaztwYwlpEp6L18Gv8pMzu+CF1n9yp7zpQk30qyKMaS8ZYhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798504557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=W2nv88jpIdv2g5ZGNaqXayz7/DoUdnEzXLMYdJTQK5E=;
	b=BtY3brFWMG0YDsqhcOIGhXqAh8tHIFFZrwaaM89nEYE3vG5EnQSvA+welH4tzEsFwOPb
	 0pyjHs6cfcHBOuvqVqgwBacW7GP30CH/WGXb83C40p5N5op3ouyBV3n5Prwd7UBgBmOef
	 9JWQQZXIXZvu4HY5wApnKojrC5Ys1LsEOguwDXlu3DbzeZGaKp21YXy6jEp0GmsKcKkYR
	 CAY3zoWxQfKn2uFvJgK0NOBN3I65kUAx5Rcv88Dpl4TXNGQJAqX6r6Y3T2I5IfnooC6QN
	 m6o8rRA3JeDK69ymjyOFk5Pd2m4/4kNbtk48DUsn1fH3JKveK+Ov9jDwh9xHc9AssNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tvnPTOdA;
	arc=none smtp.remote-ip=209.85.208.173
Received: from mail-lj1-f173.google.com (mail-lj1-f173.google.com [209.85.208.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27E11606A330
	for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 00:35:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27E11606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tvnPTOdA
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3c4c09c0cf6so24929421fa.3
        for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 16:35:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798504555; x=1799109355; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=W2nv88jpIdv2g5ZGNaqXayz7/DoUdnEzXLMYdJTQK5E=;
        b=tvnPTOdA5Cra2dG0zLJQfKv9frdHQPKUQEk9PQht7s+8UqQ6HvsIoGu01s7BTBra6Q
         Ks4sxuJXAnPucwLt1fOy0Bm0s2/8B4kQrUc9cs15cUNEM3TI+WCNX3w58knbK0Tc1lZj
         xg/EyK6tpmigwi3cIEhXmt7yVRJj4enfDGwfLzXDFJTXy09sQOUoNfvk13U1uPVijyON
         usPnCU+TaJXEOVv39BUFwXiwzLBH64f/YS1AbcCwoncBM1msG3MGNMCeNF73EJTxuDXj
         IXQbzpirGWD8d8HWhsby02QE1/sUd7kxREFj5Vwp/wqy6Lpc4RBQfgnhsO52VfrB6kWR
         +jFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798504555; x=1799109355;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W2nv88jpIdv2g5ZGNaqXayz7/DoUdnEzXLMYdJTQK5E=;
        b=H8htvjJ2jJRrMBpS2PzUpOmTgxOrJlj4G9uOBgJ3bKcIX6NxpBG1I5DMw+N3SFffUu
         Z6nVFjy1Ak4je4SNA0Zu9kkxGUtEEHlWqu4OwAPzSMWeNrQQNzxZunQM3Kr6+ftBw8tc
         utdN6IPttzOqalbHaNZifR+RtMu1FV3G8DTguZP1QAX5RxtOj1nqKdHKQCi6H8jFvpZX
         bAMOg9T9cHgo1Gk5/NqGBINepwKDr9VmIDvxhsNYpsfSHO6Pu2uAppujjrHZan7ABklc
         fkumT84OIOEqgzTlErlsJq5U8+/i/s+iVhEzlBThVJYer+wkd8PJybCnol3VAPFzfT2q
         AtJg==
X-Gm-Message-State: AB4q+uEsGBZZiAXdBGQsvRpHScb1Vb7azyUtNdbUC6SXE5UenHwuG6IK
	UEYI0kDHqqnP8jkW0Vs3AcFq0ynGb/4DK6ySGs60CP8UBq+tr+Vl+VSINSP/UaUEOXQ=
X-Gm-Gg: AZFdTZetrQrHBq26FHbW/gT7SBI5CCXNnftgYPu/n9j4q2Q+/gCuRDegQXSEcdUyN5i
	+yppDc55/U+tlp7vzuorUqz4zuQV1Z3i32wYmtZmO0rBnajaKK3DdXeXW8hTJoYx6VNYl23n6zH
	kSLQhnZG15WVwgSpLOXGycIzi0vof8izcq1iRoob90s14bv5h1NDzMb33NZGwoSI1E+Cqx1OKFI
	OjGSw7ime+KT+7Elc7S4tYtX/tGsmAKXMFJDLxJUDssvuoE+BW6o0jVdWAYltGGotDQlPtHYwLK
	jwzldRJlPGsUC37A3Mq+zGDyICYSRDr9/s/R77Nq/ZUNvigUbtdivS9Gx9BKCt2FRDjDy8Rf7zg
	S2AbzKRhVlPn4FUEngSzHZ1gJTUCw9T1KLxmlFDDvALyAZgQPrPBG8bi4bhPdCLHS+8Z6hAQL/X
	9sNf+ZkYhKp711KfnsdQ2DX0riDMZlCGZZ1c5f8/20oKm9raG+evm4RM2/JuOxJM7Bzyqt+VaRQ
	UloV4umhDr5ljidz+R7SJC/4DOhnB6wfvEn8oRyxkc3DbZ8W5EZGR8Ru+lDCjYWqBs7C+xvr856
	y0XApnV3zXz0WC4Mkb12IVQc2pexdpvxQ35lRP0tHDqcsVBLjxSQjvkhksy7M26jw++sdNUMIp4
	CsGf13nIF2t5rIMimGyFNijjSjAyVbz/AclK0WIrRSq1HXGcm3aOn4a+5jY/qcok8lzWR9iCWwQ
	==
X-Received: by 2002:a2e:be0e:0:b0:3c2:87a9:dfc4 with SMTP id 38308e7fff4ca-3c287a9e1e6mr45181571fa.8.1798504555017;
        Mon, 28 Dec 2026 16:35:55 -0800 (PST)
Received: from localhost.localdomain ([144.31.74.242])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e8b2sm72012261fa.24.2026.12.28.16.35.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 16:35:54 -0800 (PST)
From: Ichimoku Kagenou <elmokinghamae259@gmail.com>
To: Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Alan Maguire <almagui@kernel.org>,
	Arnaldo Carvalho de Melo <acme@kernel.org>
Cc: bpf@vger.kernel.org,
	dwarves@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Yonghong Song <yonghong.song@linux.dev>,
	Miguel Ojeda <ojeda@kernel.org>,
	Gary Guo <gary@garyguo.net>
Subject: Re: [BUG/PERF] libbpf: btf__dedup() approaches O(N^2) on Rust enums (+ ~9% in discarded pr_debug)
Date: Mon, 28 Dec 2026 19:35:41 -0500
Message-ID: <20261229003544.23369-1-elmokinghamae259@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261227230048.7236-1-elmokinghamae259@gmail.com>
References: <20261227230048.7236-1-elmokinghamae259@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

Following up on the synthetic benchmark above with numbers from a
real-world Rust binary — ripgrep (496a9db, rustc 1.101.0 (4fe83d837 2026-12-22),
pahole v1.32; target/release/rg built with -O2, debuginfo=2,
no strip/LTO, 16 codegen units: 49.16 MiB ELF, 333 CUs,
1,957,418 DIEs, 9,616 DW_TAG_variant_part, 25,933 DW_AT_discr,
12 DW_FORM_ref_addr entries in .debug_abbrev; .debug_info=15.44 MiB,
.debug_str=10.54 MiB).

Short version: the same shallow-equal collision pattern shows up in
real Rust code, though at ~18.5k BTF types it is still small
compared to DWARF loading.  The bigger immediate wall is non-C type
names in btf_dump output.

1. Real-world pahole / btf__dedup() profile

Median of 3 runs per mode (pahole release build, -O2 -g):

  dwarf-default:  1.690 s wall, 363.77 MiB peak RSS, rc=0 (stderr=1)
  btf-default:    1.070 s wall, 249.17 MiB peak RSS, rc=0 (stderr=0)
  btf-merge:      1.080 s wall, 249.17 MiB peak RSS, rc=0 (stderr=0)
  btf-single -j1: 1.100 s wall, 249.12 MiB peak RSS, rc=0 (stderr=0)

The three BTF modes are nearly identical, which matches the presence
of DW_FORM_ref_addr in .debug_abbrev (forcing the serialized
merged-CU path).  PMU counters on btf-default: IPC 1.664, branch
miss 0.676%, L1D miss 2.223%, ~1,962.4 cycles/DIE, ~207,722
cycles/BTF type.

Flat perf record attribution (btf-default, symbols >= 0.2%; the
remaining ~23% is spread across smaller symbols):

  12.07%  libdw pthread_rwlock_*
  27.66%  libdw / libelf parsing
   7.59%  libdwarves hash / lookup / mem
  20.32%  libdwarves walk / recode / encode
   3.77%  libbpf btf__dedup() & helpers
   0.83%  kernel page alloc
   3.73%  kernel other
   0.65%  libc other

So on a single binary of this size, libdw/libelf (~39.7%, including
~12.1% in uncontended rwlock) and libdwarves (~27.9%) dominate;
btf__dedup() is 3.77% and pr_debug overhead stays below 0.2%
(compared to ~9% in the colliding synthetic case).

2. Collision buckets and FWD-safe 1-hop hash simulation

The produced BTF is 1.39 MiB with 18,492 types (12,994 STRUCT,
166 UNION, 3 ENUM64 — all 8-byte; 2 INTs > 64 bits; 1,176 ZST
structs).  Grouping surviving STRUCT/UNION types by the current
btf_shallow_equal_struct() key (kind, name, size, vlen, kflag,
member name + offset):

  distinct buckets: 11,188 (49 with >= 10 entries, 3 with >= 100)
  max bucket:       292 (STRUCT 'Some', size=8, vlen=1, [__0@0])
                    followed by 163 (size=16) and 119 (size=24)
  min pairwise comparisons: 79,648

At 18.5k types that quadratic term is still quiet, though it would
grow quickly if multiple large Rust crates/drivers end up in one
BTF image (e.g. a 10x larger 'Some' bucket means ~100x more scans).

In a static simulation on the same .btf, adding a 1-hop signature
from each member's referenced type — intentionally grouping FWD,
STRUCT, and UNION into the same class and omitting size for them to
avoid breaking FWD -> STRUCT/UNION equivalence — drops the collisions
sharply:

  max bucket:               292 -> 8
  min pairwise comparisons: 79,648 -> 142 (560.9x reduction)

(Obviously a real C implementation in btf_hash_struct() would still
need care around unresolved references, typedef chains, and
anonymous types; this is just to show that most of the entropy is
already one hop away.)

3. Static BTF name audit and btf_dump -> gcc -fsyntax-only

Static checks on rg_default.btf:

  Non-C-identifier type names:   9,033 (8,869 STRUCT, 164 UNION)
  Non-C-identifier member names: 0 (0 duplicate member names)
  Non-printable ASCII names:     0
  Names >= 128 bytes:            2,149 (2,117 STRUCT, 32 UNION)
  Names >= 512 bytes:            167 (all STRUCT; longest: 957 bytes)
  Unbalanced '<' vs '>':         115 (e.g. fn() -> ...)

Running libbpf's btf_dump__dump_type() over rg_default.btf produced
an 88,360-line (2.52 MiB) C header in 0.039s.  Duplicate names are
already disambiguated cleanly (4,031 'struct *___N' entries,
including 857 'Some___N' + 1 'struct Some {'), and it emitted 999
empty ZST structs '{};' and 17 mentions of __int128/u128/i128.

Feeding the header to 'gcc -x c -fsyntax-only -fmax-errors=2000'
exits with rc=1 (3.435s).  Breakdown of the first 2,000 errors:

  1,342  generics ('<' in type names)
    332  other / cascading syntax errors
    193  missing Rust primitive typedefs (unknown type name)
     54  tuple / dyn syntax ('(' in type names)
     45  closure environment names ('#' in {closure_env#0})
     34  reference / slice syntax ('&' / '[')

Hopefully the real-world numbers help calibrate priorities between
the btf_hash_struct() scaling issue and the Rust naming/btf_dump
side as BTF-for-Rust progresses.

Best regards,
Ichimoku Kagenou

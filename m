Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796184585;
	b=bM+5kIrlvbhUctUSPBd2WUbJQFGBVIJU5zRX+gecdfaxa5YvVIV527iqBfJVNA4tGIpx
	 hH2vnNncyXzB9E/Yp6CAsXn3KgIoB2HeNIMFNWv38crtnAsKiDRalzyuHdlxLPQ5ysRn4
	 CpBHg6RPBn/RY2nusel1kS9dBifjK90b+wDkLG1dAsDwjsiY/IMl97bOlpMxslqwJ/tDV
	 GaXsbltyH/LNM2UAe3ugm6bfTXHWWymLttUfoZFVYydkRcDm70fL1ZyJwM5+pQSUDv5BH
	 jX/TRjWDOaTWRcOANpWGvo+ZmDSTVaW+QmGrP6ywattklPahmQlrDXZEwRr9Gku/Utg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796184585;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ewdRtsNQvpdlVRreYM0A0yaCaSbwzE5w8REJtYGISnw=;
	b=UZKKyqxsL3aRIijqOPxtMPUKkdo90uWJ6+k5ED0JRCVWOIf/sYRsNc27n4AqRXPZ5wke
	 FP9/FL2Pn4QfBnNqFnafbw71zLjr2gFRWOeSbpa83wVdMDiKrrcz7o7+hsFFJw6spsF6i
	 /c8GISs9QK0DsxGFAXTcozfzqyyyBoAI8nRBkJI8QqgxkRpp8VbRjYD5CQAq38EUPsQBy
	 HuAsb1jPLv3O1vFsxmmvnt6LQkLZqdH6GizscfbliJ6XtXmM0+ye1K8gME+NZS8qo9kl6
	 EscPB0+TuzERYPQ2vgq1vi5q7fkVttFh6r9loZjjP/V+dHW1DDy5PhvLEvdiQk/bZhA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=osj5kjSi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17240606A31A
	for <bpf@vger.kernel.org>; Wed,  2 Dec 2026 04:09:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17240606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=osj5kjSi
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-71ad099391dso5940095eaf.3
        for <bpf@vger.kernel.org>; Tue, 01 Dec 2026 20:09:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796184584; cv=none;
        d=google.com; s=arc-20260327;
        b=q+kezt0ON+vrlNf45BqBgmjiD7H0sZQD0M/3VYCiapMjoncNeTGur8k1SswFioyYg0
         blBHUiDOqRk4lhdr7iV26iSiL0la+Rt1Hej6jv+05l9KoBRfBRjxNdd//pIuCedJpy4k
         TtfsyrVB84lsFQubbmgIMN/TI8w2RQC3h2o03sOxcvAZhocwRJIj3PeCo15Q4DKgQtwl
         k2K7xMY0e6N5ackDxmBpa7JKz2RaWMIAe3Ep1E9hB5tznnQSk8gaMK+Nx3AepepmqEbL
         DqUpnjK75iFvn+Ekao5ReV/8UUe9P39x/l5xvpT1bF5wAIzCJxA7KSFMrgdZd3oN/0IP
         i+0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ewdRtsNQvpdlVRreYM0A0yaCaSbwzE5w8REJtYGISnw=;
        fh=SxuE2rNiozO/wMzC+Ogb1/ljLlx8MjBX3nHpUWwDuws=;
        b=J9eLy9xroI9ziUygPVbI76ybwKA5BPtvrMT76vVRzc0voHal9HjZ/PIvw8h1ziSgXV
         yyMyDg3ezcbvdpMPMLMdqMb/ANQgeh9az1MbSrCcCrxhfn7kbWd/+cho/aKTvuW3Cj+o
         y7y/yn+Ya2XAHyPQhSIwhOdnOcTXLzFBeonS4Lvc+cjM+UnaQwsTw9KRyDpyTS6iZw9x
         J9u7ynZrXGA2QAs91eGNCA/atBBtSzcBWU80Ei1FXjFJOqRq1dbaQplaqEZvacikO2mB
         SWAGo4FpLjSfTvPG9jKRJXJL64PP2Wx0MYI5wtTEolCTUlgjNPCay7LevhsYReYgX4d7
         mWvw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796184584; x=1796789384; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ewdRtsNQvpdlVRreYM0A0yaCaSbwzE5w8REJtYGISnw=;
        b=osj5kjSi8VKh+csqcmfrqe+qqSgBtrXl8vrPzuEgxti310CStcLKQmkeLxfiBBsrRE
         91A6eK5AkfErh2HNji/epUEgJVniaUMSy5Ltqt4uKqcHahuW1/2tyVFuX4c9VIfT4TVg
         Y1GwtZauTeg9lL8qjHMq8Xm09JQ8k7tLk6eqNQ+TuZG033HNyW+Wi4uBtWlYStl2yBCv
         rrwsQrBC0ddkiiCxUqgh15TuJ4avuciXPua94gfLar3sOo+Wu+5fcz5BMJzqqKfNtx//
         lwoBhaZ/NyKpZz1qg4PoRIUD0tF7LuAnqUfkANLN53JbY0QhT6wW7ergppNjbhz51pB5
         zWnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796184584; x=1796789384;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ewdRtsNQvpdlVRreYM0A0yaCaSbwzE5w8REJtYGISnw=;
        b=Na0mFCutNRoCNFQSR7cx+DRYtUe9tYl/DFEv77Bm+DiCidXzHMAKXZHHKoZbV/6DGU
         Wrgfjbm6W8cWNO1LHs4DLHjef3SRWQaZ+ix6qdMLiNq6RzQSKj7rECr+XYv7g3D0nxiu
         01iluZ3A9m5wa5iw3O4krhJC793vR+jbgBBRcNhQyzxFyD8E2GHYG+XnMShqAhkFaKRD
         Ui82ElQTHk2yDl8lI8JzRdZs9GZeupbdEzNqxaclfyVdnHmjw0enPmRXfX3tihwkEPdR
         n73kkAhkAyG3GvmTDzVFs4RPw6s5h/fxaL7x1d1A+ej4szltXXovRSC0cDW3gh/M9DvY
         Tsbg==
X-Forwarded-Encrypted: i=1; AL+hErEY2uXkx0gIPVpVF5lvHXyJ0/PqyLzLzo/7yGVIKd9DjmlnMeX1zeLeXfpz7Y6CpFU+pLI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9rgemUmXcuuxsrIZgspyxQxyrSYJmd4prsEX4p3zCvoYjDIN3k
	6rO7YrGWly8uRdaKuYVkeV+3IEGQk6UXcfEufvhLKCpYGnPSI6O061SXFGTTpQXYP8IKQhSz3CB
	b38AQoHcaMEMouTlCbubF+3xFgnEh8Qw=
X-Gm-Gg: AZFdTZf1YE56Pkr9q8uLzTnp8h3zKAjAqdGeyjxgzb1Vd1bUn8GdMljyTeWs7xBizzh
	uNxdwewi+BqGg/Gd8WmJed9cRWBFpjSkJ1w3hcCkNriZW4ae8ynHZxtOr+cy7QupVDe/YrcgBQC
	KKKnFPFmMB6613DVQW/AYVAWxaIcmtrtn5ashW5kZCm8ducACpDqctnJF9gXPQXm8dzikhhGE0q
	VC14vUni4NkAoUXSxXQpbpyO2B27NoNsMvny2VntNbq/s9sNOfVOGP9ZbvOw5yDoqVsE7BNPgBH
	TGiJRK+V2AXQQATWkoGkpk8MkXXG+RAPmWI/dfWz0GqmvwG2eT63R5w20Npb7wyz9v+XUS6O9ie
	ALIfjfg7Lr7aISfzxotfKevp8FdZ2QOLKBzu66RA=
X-Received: by 2002:a05:6820:a29c:10b0:71b:50a:711e with SMTP id
 006d021491bc7-71b394a5b73mr24520194eaf.44.1796184584011; Tue, 01 Dec 2026
 20:09:44 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130140332.80373-1-flyingpeng@tencent.com> <DN92K6ZOESRF.3F4B146XQP25R@gmail.com>
In-Reply-To: <DN92K6ZOESRF.3F4B146XQP25R@gmail.com>
From: Hao Peng <flyingpenghao@gmail.com>
Date: Wed, 2 Dec 2026 12:09:32 +0800
X-Gm-Features: Aa3M54r7Bw0_wfo7n5Tjxn9b9ybLk9ZFa-B9MejmGhn8_byI5gvRspEUKiHz68M
Message-ID: <CAPm50aKE55mmQ6wmaJVcJxY-e+TK1N9p9CEwFu==aadr-NnKsw@mail.gmail.com>
Subject: Re: [PATCH] bpf: Mix the seed into 8-byte resizable hashtab keys
 before folding
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: ast@kernel.org, andrii@kernel.org, bpf@vger.kernel.org, yatsenko@meta.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 11:17=E2=80=AFAM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Mon Nov 30, 2026 at 2:03 PM UTC, Peng Hao wrote:
> > rhtab_hashfn_long() folds the two halves of the key together and only
> > then XORs in the seed:
> >
> >       return (u32)(k ^ (k >> 32)) ^ seed;
> >
> > Two keys that fold to the same value therefore collide under every seed=
,
> > so rhashtable's defence against long chains, a rehash with a new seed,
> > can't separate them. Keys with equal halves all hash to the seed itself=
;
> > bpf_get_current_pid_tgid() of a single-threaded task is such a key.
> >
> > Inserting 20000 keys of the form (i << 32 | i) into a
> > BPF_MAP_TYPE_RHASH map with max_entries 40000 on arm64:
> >
> >   random   n=3D20000 insert 0.285s lookup 0.154s (7.7 us/lookup) insert=
 failures 0
> >   collide  n=3D20000 insert 3.896s lookup 2.460s (123.0 us/lookup) inse=
rt failures 18447 [Device or resource busy x18447]
> >
> > Almost all inserts fail with -EBUSY once the chain is too long and the
> > rehash doesn't help, and lookups of the keys that did go in degrade to =
a
> > linear scan of one bucket.
> >
> > Use jhash_2words(), as htab_map_hash() does for 8-byte keys, so that th=
e
> > seed affects every bit of the result.
> >
> > Fixes: 9dcbb5045fe5 ("bpf: Optimize word-sized keys for resizable hasht=
able")
> > Signed-off-by: Peng Hao <flyingpeng@tencent.com>
> > ---
> >  kernel/bpf/hashtab.c | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> >
> > diff --git a/kernel/bpf/hashtab.c b/kernel/bpf/hashtab.c
> > index a2d0bfd4c3ec..6cdd8e1dc2bd 100644
> > --- a/kernel/bpf/hashtab.c
> > +++ b/kernel/bpf/hashtab.c
> > @@ -3029,7 +3029,7 @@ static __always_inline u32 rhtab_hashfn_long(cons=
t void *data, u32 len, u32 seed
> >  {
> >       u64 k =3D *(const unsigned long *)data;
> >
> > -     return (u32)(k ^ (k >> 32)) ^ seed;
> > +     return jhash_2words((u32)k, (u32)(k >> 32), seed);
>
> Looks like real issue, but please benchmark it first and cc Mykyta.
>
Benchmarked on a Kunpeng 920 (arm64) guest, non-debug kernels that only
  differ in rhtab_hashfn_long(), bpf-rhashmap-lookup --key_size 8, single
  producer, 3 alternating boots x 2 runs per kernel, M lookups/sec:

    keys  | max | nr   |  fold (current)  |      jhash       | delta
    ------+-----+------+------------------+------------------+-------
    seq   |  1K |  750 | 104.12 +- 3.48   |  44.70 +- 0.55   | -57.1%
    seq   |  1K |   1K |  94.17 +- 2.10   |  48.18 +- 1.67   | -48.8%
    seq   |  1M | 750K |  81.15 +- 3.34   |  18.42 +- 0.33   | -77.3%
    seq   |  1M |   1M |  78.18 +- 7.35   |  18.69 +- 0.70   | -76.1%
    rand  |  1K |  750 |  54.00 +- 1.24   |  42.36 +- 1.13   | -21.6%
    rand  |  1K |   1K |  60.79 +- 0.66   |  47.17 +- 0.90   | -22.4%
    rand  |  1M | 750K |  20.12 +- 0.19   |  17.62 +- 0.15   | -12.4%
    rand  |  1M |   1M |  19.39 +- 0.12   |  17.41 +- 0.10   | -10.2%

    seq  =3D the benchmark's default keys (low word i + 1, high word consta=
nt)
    rand =3D random 8-byte keys (getrandom())

  The "seq" rows mostly measure the key pattern rather than the hash: XOR
  folding maps the sequential keys to consecutive buckets, so a 1M lookup
  sweep walks the bucket array in order. With random keys the current fold
  drops to the same ~19 M/s at 1M that jhash gets with sequential keys.
  With random keys jhash_2words() costs about 5ns per lookup: 16.4 vs 21.2
  ns at 1K entries, 51.6 vs 57.4 ns at 1M.

  On the other side, inserting 20000 keys of the form (i << 32 | i), e.g.
  bpf_get_current_pid_tgid() of single-threaded tasks, into a map with
  max_entries 40000:

    current fold: 19845 of 20000 inserts fail with -EBUSY, 0.83 us/lookup
    jhash:        0 failures, 0.33 us/lookup


> pw-bot: cr

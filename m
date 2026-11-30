Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796047976;
	b=MsZ5nVV0ZgxPFRaZH/yON+vlWtwI98p7BEQBOh65Kk2lJo5433KcpVOSrs81CUQijYqR
	 d/Luc45QfRmD+TBmoZE6FQUIADAVGIKVDXubAdecmxn7ByfEZFX1jX3OQyRayo71eoHXz
	 fVW5rqHGR/rwmaSWAHikikuuJuNND47r7KMlPd8siAiB8cc0B4G+fNF7z+YtjIaAlh5dS
	 aMNHBD1oLpGUnYw32ila5teiBTMTCvsXOB7JnIFUHPKnUjj0Y2KRqLhHI31KSy5YHXdOG
	 B9x+W9a14O0BFx4Q84jW5gxTifuLWoEHKu4yjRmSCrGbBtF5VRLm9t7qtFBGttTVhmw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796047976;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=C4kvKVYu0jt96OLAlIgvP771bUHT/MuDTi64N9GfoqU=;
	b=1tD+h5W402ipHq5DeKp7ROKGH1EenpvHXDwh5BGWU02aSw3wndGnYiUNW2TB03xi2F7I
	 5hyJXMVGAk7OF6ITVDDDpHEkdB5Gjay7lEOB164DCg2QSlDZVECgmzd57IPmIL04Yr7ih
	 ekb7a6vuaKz791ppb39r/z8P63hJIF1hUJBA0ekYSzyZj75Zo/PhwJSKgUE089Xkd6E8g
	 MpCg2t8tDuKDGOppQqd0kTVoib+/pgkcaZbmDNYQoOSLrbhQRIUv/XXCyWtq2hCCQyJpr
	 u0ViThJRdJmlmkpAbV1YsRrO6Np6smVqhe8f0QJosPyLC5a1Eo0i+XpAGgQ+QGFJRfg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dH0xMmrS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9AC1606A31C
	for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 14:12:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9AC1606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dH0xMmrS
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-67da564d9f2so13441357d50.1
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 06:12:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796047975; cv=none;
        d=google.com; s=arc-20260327;
        b=nEsUVdKn35BmLYwy0NX3ZI8VnSGr3+MxheQ8WYJ0vrSY/B+TCIqVlgZo0e1uPq0DL2
         njSBky+n2x13LqTP7WdkvPIQx3yhjshPl7aVhdJdJjXJNcn+VCByvs1Ho+DmfNFz2Wo1
         CTYCW+Wkr8eXCMZ+v5/nbbeyE+DaqdROt5FUpil+2UqTJDgB42OvAOsGAMXnoYmVJGCq
         OQo1hiiMPgQQgcpmcnKzCBoXsijR4T4srD25cDQpzXGWaF+b24Bt0dlDVe8EEXUxUFhF
         1nuF0DW3FnuzsnqZ9b8wH4pnSaZumXF9GbUH9xgZdNdCZjIiSgnCkHGSmNj4dfb8RlrA
         KX7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=C4kvKVYu0jt96OLAlIgvP771bUHT/MuDTi64N9GfoqU=;
        fh=PfooEXcENqseqrGmlUQt3+x0/3XjxRkimcYaMtJ3tC8=;
        b=D3VApDhM3NR3QPaxrLrfkqh/+ZDJ1Qm12vHn4YFcwTYEIaq0IlXvkb4ulXyOPa4f06
         Zr6u76gfQQnNeF78aG4CjyMSLUBwczi/6Fa5OG4hCNoBJPJCySHbnUBoiHNPk0VLZ5x1
         PYC6b1j/C38pKRUo5kM10tLSEBbOLKN0QrjquN3GXYxtDLFPhjsV5GFS1dypYgCG/gTV
         ymqhNXaSD2sjHezRYJo8G66v1ntKQtbacHacJ1DP8MhR/UsdiVS+5p1EZ/4JezY4vUyh
         JdCFLDKdrOygV+M0OG4iED2SiF2d8UGQ6T5JOSMWLkskKptx/+6CSz0RyLx+eC7cHHXh
         BssA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796047975; x=1796652775; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=C4kvKVYu0jt96OLAlIgvP771bUHT/MuDTi64N9GfoqU=;
        b=dH0xMmrSQ6YAc+Xl72mG49xx3vsBgrRsUPGrQWv87WIVrArtNurVvXAfkx5cXpbgxb
         vpaVGx8zRfXgIIIJoxHxD/Sa1532EcsZyKgUQyM7uU8TOJPY9DfaNLYruZE84wN8kPlD
         ByDnV60ZcOB2UrARPu9r1GL4wfo7wgKEw8cobKCoWu8O1087kM3r8OkiRRNrF0/g82gq
         oHxAjKVU4CYdsuKsHiUcid0lPkb0A9nBtzDLg8ZVN+HiTsvqs+kzeV6u+wBPdZ6iXw1W
         EBjkqkzHBa8xh1vjJOzGbIKQ2XUX5PYIVqRNcIirrWjb5dy9Ei5GsK5fDtveYzANfmdD
         U0iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796047975; x=1796652775;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C4kvKVYu0jt96OLAlIgvP771bUHT/MuDTi64N9GfoqU=;
        b=HryClndi0vJuHCP7ogNHYhaRI9E6VKqK2NmdPobjVue1L75uY9zEX+ZKe6+V39rIO4
         iboCbgnkBCziF/6Wscglg83/vm0mu4sTnx7vZE50FsfqOHdCW6jGN07ezDJMkp81hXuD
         A6I6GhO6M6unl4lGhubt6oYcJcpjOtz8Yn9m0wOiUfX5p6kB56FivjXDhpkOhgDAfW6G
         avlWmQn0RoUeLsNx0FiP4t7dmbyuOvp/+tgDvL2jQ7oN/3uggqoIhz12W7LwNDqD+HIS
         D7jg7fi7TI7Sdz8e8W3+FHLwypb0Wkbyyh+doHKFCAKFZecFXEcLFagQxIx1okx4feUf
         AVaA==
X-Forwarded-Encrypted: i=1; AL+hErHbQz0X6KP+vqD9T4jkVt/qh318wJ4nSDcE3USa1+ql4Xh81ptJ+PzEomg5M4lk1Qt7jkU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+sv9hnxTFyG6+3jgsijinZpxeJ/v1xPcpjA4oGrwPaaezAsiPk
	jhCE2pcrF6lrxUuJ1+NqJf6tc9Yehznz4LGcg3cseVFRNDq8m0Ldztr+F6VBBh5XwDfGBlIzJog
	nL93/EF1NR7r+NP9MFmgpkUZ4PwTiY5M=
X-Gm-Gg: AZFdTZcrqIqt/YBB9h7hyw1S2Mdf9jm6rum5IkU8El/w/XDPYea7WGj8GqJaeod4Cio
	3B38C5RH+fzMOZGcBGyZM/J9cQ8/xqaPu54e9No6fepAUK1pgxHQNCOgWFjY2BXBm1i79hG4f/y
	dYyMgnBMP27LE5OmudI8zpUet4HL9QI+XHNoMdh+coqrDh9Srd68bIA+8CRVKk6t5pGc/Rr4qlc
	AqiooHBAKqplOJF4Jmn6TMyAtHbrNhkB0tT6WcL/Ii08Ir0ig/acMgTUUaPCu1aYDmWpKICKHVU
	T6SyLySFYPdCrVDYmACSPZqK2uUP7HpQM8+dk7hXJIX2iDezlGdfkyMJ9eBcITDywJsmxUJsAlX
	1+hjDThG6tSAxHB0w59et/mWHXfUP1XdTExFLFqGv/eEIKBf2DKdD+X8V/PiGWZhBLnAR5oJd1z
	uk213w90zuOrfF
X-Received: by 2002:a53:d044:0:20b0:67b:fce3:45f4 with SMTP id
 956f58d0204a3-67df44c4a65mr10794429d50.101.1796047974662; Mon, 30 Nov 2026
 06:12:54 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125102810.699464-1-a.s.protopopov@gmail.com>
 <20261125102810.699464-5-a.s.protopopov@gmail.com> <awbj1OVca5Ep-wuN@mail.gmail.com>
 <DN7AU6CJ9I9Y.JICC3ELDIMQN@gmail.com>
In-Reply-To: <DN7AU6CJ9I9Y.JICC3ELDIMQN@gmail.com>
From: Anton Protopopov <a.s.protopopov@gmail.com>
Date: Mon, 30 Nov 2026 15:12:43 +0100
X-Gm-Features: Aa3M54rMe0B-iRRgzXktC2ePN31NPMUq_XyLjwDc0ju5RkC7ECtvfr0saT9JhJM
Message-ID: <CAGn_itweykVh8GwLrgGiXmR+i-jfnJdZ+iQCtUxdn-UvntRXhw@mail.gmail.com>
Subject: Re: [PATCH v1 bpf-next 4/7] selftests/bpf: Test fmod_ret on a
 declared function that returns a pointer
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Alan Maguire <almagui@kernel.org>, 
	John Fastabend <john.fastabend@gmail.com>, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 29, 2026 at 2:21=E2=80=AFAM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Wed Nov 25, 2026 at 1:34 PM UTC, Anton Protopopov wrote:
> > On 26/11/25 10:28AM, Anton Protopopov wrote:
> >> Add bpf_testmod_modify_return_ptr() to the error injection list.
> >> Check that a program on it may return an error pointer but not
> >> another value, and that an extension of a global function of such a
> >> program loads.
> >
> > Once the https://lore.kernel.org/bpf/20261125032938.670542-1-alexei.sta=
rovoitov@gmail.com/
>
> it's in bpf-next now.
>
> > series loads this selftest will fail. So I will send v2 later. Just
> > in case, the new patch is (after removing freplace piece):
>
> Applied patches 1,2,3,5.
> I'm not sure we need this selftest. I feel the numbers of selftest is gro=
wing too fast.

Ack, will drop it.

> re: patch 6 and inet_frag_find()...
>
> > Its callers check the pointer with IS_ERR() and get the error with PTR_=
ERR().
>
> Not for the functions that got the tag by mistake, and that's not the sam=
e
> problem as with integers. Their callers test only for NULL, so any inject=
ed
> error is dereferenced. One injection each on x86-64:
>
>   inet_frag_find()                 clang      oops
>   xfrm_policy_inexact_alloc_bin()  gcc,clang  oops
>   __kmem_cache_create_args()       clang      oops
>
> Please fix it in this set instead of a follow-up. Don't count an error
> that the function itself compares with -MAX_ERRNO before it returns:
>
>   inet_frag_find:   mov $-12, %rbp; ...; cmp $-0xfff, %rbp;
>                     mov %rbp, %rax; cmovae %r14, %rax
> seq_file calls ->stop() after ->start() failed. kernfs_seq_start() return=
s
> -ENODEV with of->mutex held, so after a skip kernfs_seq_stop() unlocks a
> mutex that nobody took. ipmr_vif_seq_start() does the same with RCU and
> warns. Skip functions that take struct seq_file * and return void *.
>
> These have a correct tag, but a skip breaks the caller.
> Add them to excluded_by_name():
>
>   vfs_mkdir()              error path unlocks the parent        hang
>   lock_two_directories()   -EXDEV drops s_vfs_rename_mutex      hang
>   btrfs_lookup_csum()      caller uses path after -ENOENT       oops
>   ipc_obtain_object_idr()  do_shmat() doesn't check 2nd lookup  oops
>
> Add them to denylist.

All above makes sense. Will do in v2.

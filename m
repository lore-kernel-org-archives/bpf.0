Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796700023;
	b=t4niAcybibSGPxh96PGZTCSM6+o3U609deLo8qh0NlzWg4HrxfWRXEPLPOKrz+XsyyHq
	 USwZAMtyla5AqNxSaYhlkyletyCyz1db9qCA2mBv5LbvTx2CLp20pjhtc6zpnJpIZMeyD
	 CXzLQ4ES9Z9olVeufuB3sdxz5AcNADVC/FdT1TBb+3QWBpCYl1JewOZXr84jGUMFfs5PO
	 HGdqe/CZkzspiQliUJ/7vdn1nQ6RtofGGn+KRt7h+Cwp2mf2G+3GMcP5tDQgZpaDm+Yxt
	 gwhUZpCeabW4M+QuP1FrA4BtcloFKbi79ikBHxnRYLC2yHGdRnU8O7w6e06pDyKdPpQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796700023;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=uZDeMuCysnxWfK/9VKgV8Xc/nxCojuXKT+D5G1vVju0=;
	b=LshNcgoNiEoeqqa3ktrjDuB4zybY0r7Uvf0+N5POi21TgU1uLSIRWDDtvB72ywdY+7z6
	 B4xDeTFS6bxxKWGm2kMkJesUEF8QiS2GR9Oh+BO8mhOaCUjGIYc3M/4aBHJ7BrPCbqyY8
	 MKxkifwzD6NNeCZ8EOKN5UtnK15dYGNkkGcrlu8+oLdvCzJmrT2cxIOTS5iWrkrs/vVdn
	 731cKFjwNaiFhcXb+MO8x4lXA6WGgVP3ICcDzT3j/hp4GBUnPBqalkZVuh9EfODQJhuSS
	 HWP9z7EyOuQpOXoYEEhzvOVLQsqXBOdY5kwssB0AMowlsvixG/FKNw27Cq2p7ekCujg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LFycDHyw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0476606A32F
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 03:20:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0476606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LFycDHyw
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-55df91cf1e0so143931cf.0
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 19:20:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796700022; cv=none;
        d=google.com; s=arc-20260327;
        b=DjSm+2i5eP4k3vsTMR94IfwNqYtSm2ZNrkHMqjs4VdKAFElSBhQuHpxZhMaLFO3LtQ
         Bc6bk/5q/NYu/fWZJH8nhUbY3IGb2xv9jXAM/YKcRow7eDz8vGIYYVqpjkwo0gIwT5NG
         g3h6mJr5BvLYRVBP3C9DcaAkEtNgYU0STG16eT01suaCm80F6Q0SWiAAumINO4xT4jKj
         5NRaZoDJzQ4hFNyiGQXcHAo5jn1q0BBRpq04elsIJe0+Y/MH9Z1U8nkmogtfDedEOgsy
         hRxZi5pwkHBfqa9N9N+AFUjNvAn0nqBZjrkBorz+syYSU1B6UnXh61rbmYFDDQIq51+s
         OPzg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uZDeMuCysnxWfK/9VKgV8Xc/nxCojuXKT+D5G1vVju0=;
        fh=lLEaSvJkD4MJGWoF8VVipYIDlFyNTS9wDM1h54mbXWE=;
        b=mb1xY8M3Dva/ykfiJ5qGRkD1vIrluzzs8SKqlQVirviFnpnS9SfyD0wPZF0ywFTj0y
         OAqEsY6XGZoEpTXaoBasUcSv+dvt354QI3H5t/4anT4tbeS3YjX17f5sunowZcgH3IPZ
         PWUWVw5qpJuJGtr8j+NLd1OLjBm2dXckYnBLQUHVWX+GxPNB+VXBsKq3pkuQ1mD9IGoq
         wRINAlWd/EBU/BsHdhaD8fwc/D/zre3rtda09RgTsU8NWDxdOWj1KZ9y/U/l2KvUGJvY
         Y2hPVPFT08CYtsIEMCqjt5mXPIAPBhr7mhELVClQtQUJ8AW+ATPmIF7v885OiGXT3IZX
         4Nxw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796700022; x=1797304822; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uZDeMuCysnxWfK/9VKgV8Xc/nxCojuXKT+D5G1vVju0=;
        b=LFycDHywuvWCfEVpOM/AUbi9m8V6YFbTxLa8iu6GlJo8Z3iZSY8Q3Pg5uOMOEBvaDg
         eff9N5gaDXdfLp9Jks1DIVI2dZ40ck2CdUhGwf7ViXNrf/xH7GneoNvYwQRwtLT6KEPP
         h+TFcLPEyUCSvOKQxSQ1qWQAc9xmwFdEFEDSDUHiiVGMI6DVGhwNNvDj3lSON6KrCNXK
         blY3zmmAVK7kR+TwFv29yVXVAbwM63pzaLb3oArNd8eSbqICTkRl1WttIxyR1agSHmfd
         MEDgiI+P3adaVYOIXPXYXnHK+ctN206xumaDc/z9vCO5C/JjASJ2tIRvAYKNvcqQUUvX
         dotg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796700022; x=1797304822;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uZDeMuCysnxWfK/9VKgV8Xc/nxCojuXKT+D5G1vVju0=;
        b=oohRseXlljPVZs8cu8fYUWzVIbsm0KOJ54Co20aOe6/XmZopbwIfHfhJLKW4ehPKZP
         FNeg5dZaW5yIRQEKefr18yTygty9YrDSF6+BcR4QBZcjaC6ML/wCyTTP/+n1tAxW0gFT
         /TcWnAOlcL8hWX0a7JuCCGi7vZ8bRsPbfF9DWiX4l6DM1R83uultjDvNzfXkqMPehQVB
         C5ShKMN9ysK3amehhzzGEy0h5yAm4R4B2Ls5+21S2CAShb93pLyfccBLpm7FG+Xgoyug
         L/cY+kXRn9g5PZXpmHZOAh4KllMQAeVGrcr9Dnpbp2py8d+kX7HdNa9Wf4/0CNgSpHnn
         hp2w==
X-Forwarded-Encrypted: i=1; AL+hErEaGNZmwsY6mVz4tBnAYsJDLBK+OLCawiGCiNAVP01D892UIWw6mSuwKm4qgsHDv4sJAls=@vger.kernel.org
X-Gm-Message-State: APuU4Z/aCbyk2kwOHluetZgzNcE7trx8PcGcWJMrBkZK3BxcRvk8O8Mn
	5tO2C4b0dTxXKJGcSTU9wEJ7Wb0Osg7BRjNBloNzpa9+fJLmbYNA9fLalnMxPpVssEWnEz6Pl/n
	nk2bzx2oK7MVFmn6fBrMWNG2kePxIb7HzcRSR5ijT
X-Gm-Gg: AZFdTZf2jrLJDvpbwdxqGrBAANkNqKmHAPTbux4spbAIhr0FNosWJ+K2oGX+9AZaAsb
	Eq8WEcsQMjS6NSgRq4BDB8OWvitr2goW3eH+1mm0dobs6EIyoyxhJ7DbqcFVcucxPLUbIyvzrPO
	YZwQbnBDIJINq+6CcLIHYt7rVwFHWAcmytqp8sLbLSjhbh0NcVgatzwBXJ0DVl2BGGxelx6jaSi
	raXPar7VNyz38KMhEvYlyLJsGmgxMwQ+mQffdL/Ixvl5RHHxrOmF33mzzLONTJRaN0nl8bUvKEO
	0DeReYWt6zVn3rQdwyOTU4apmdtljJjetrluiywPCtDU9IIYw3WgHc5r9z84vyRHgRvskX/11/A
	k5ezChUxz/2ot20du7hn6nqhpGPVT0mVekzi5iFvv4K0hiqEQKmUKiejwYD+HjmwRCZEfJZKW6y
	PZjWpjpKXRi7NP+cZg
X-Received: by 2002:ac8:7606:0:b0:55e:6ee6:d0da with SMTP id
 d75a77b69052e-55e6ee6dbf0mr442991cf.20.1796700021149; Mon, 07 Dec 2026
 19:20:21 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205033951.1811578-1-hanchuanhua802@gmail.com>
In-Reply-To: <20261205033951.1811578-1-hanchuanhua802@gmail.com>
From: Suren Baghdasaryan <surenb@google.com>
Date: Mon, 7 Dec 2026 19:20:09 -0800
X-Gm-Features: Aa3M54p0JbLqtbuMnfGHzn_r4qdd98eUbfzRG9xaJ32hXhxmpIbkCOVLujt5gGc
Message-ID: <CAJuCfpFJszXAKgoHiAVRGrfC5A1Gi3f-OqgqSdepgpArX3vqJw@mail.gmail.com>
Subject: Re: [RFC PATCH 0/2] mm: add try_lock_next_vma() and use it in the BPF
 task_vma iterator
To: Chuanhua Han <hanchuanhua802@gmail.com>
Cc: Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Yonghong Song <yonghong.song@linux.dev>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Chuanhua Han <hanchuanhua@xiaomi.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Pedro Falcato <pfalcato@suse.de>, David Hildenbrand <david@kernel.org>, Jann Horn <jannh@google.com>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Barry Song <baohua@kernel.org>, linux-mm@kvack.org, bpf@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 7:40=E2=80=AFPM Chuanhua Han <hanchuanhua802@gmail.c=
om> wrote:
>
> From: Chuanhua Han <hanchuanhua@xiaomi.com>
>
> This series adds try_lock_next_vma(), a variant of lock_next_vma()
> that never falls back to mmap_lock and skips a VMA it cannot lock, and
> converts the BPF task_vma iterator to it.
>
> In the discussion of the RFC "mm/mglru: walk page tables under per-VMA
> locks" [1], Suren suggested a lock_next_vma() variant that does not fall
> back to mmap_lock [2], and Lorenzo suggested modelling it on the BPF
> task_vma iterator and naming it try_lock_next_vma() [3]. This replaces
> the vma_start_read_rcu() helper from that RFC. Suren asked for these two
> patches on their own [4], to see whether they fit his planned cleanup of
> the VMA locking APIs. I'm happy to rework or drop them in favour of that
> work.
>
> try_lock_next_vma() takes the caller's vma_iterator and an end address,
> is called under rcu_read_lock() and never drops it, so the iterator
> stays valid across calls. It locks the VMA the iterator found with
> vma_start_read() instead of looking it up again from the root. Since
> vma_start_read() leaves RCU on failure, it takes a nested
> rcu_read_lock() around it. This relies on commit 44926897b6c2
> ("mm/vma: drop mm asynchronously in vma_start_read()"), which is in
> mm-hotfixes-unstable, so this series is based on mm-unstable with that
> commit applied.
>
> Once locked, the VMA is checked again. If it was detached, or no longer
> covers the lowest address of interest, that range is looked up again.
> If only its end moved, the iterator is moved to the new end. So only a
> VMA that cannot be locked, or one mapped into a range already searched,
> is missed. The BPF iterator already skips a VMA it cannot lock, so it
> keeps that behaviour.

Hi Chuanhua,
This is very much in line with my planned refactoring but there are a
couple of changes I want to get in first, which I think should make
these later changes cleaner. I started the refactoring over the
weekend and I think they've come out quite nicely. Let me clean them
up this week and I'll post the first version either late this week or
early next week. It will include try_lock_next_vma() function which I
think you will be able to use as is.
Thanks,
Suren.

>
> Patch 2 has the numbers. In short, a debugfs microbenchmark of only the
> lookup and locking, over one-page VMAs (the worst case) on an
> i7-14700, goes from 68 to 39 ns per VMA at 5023 VMAs (-43%), and
> -38% to -45% across all sizes, with turbo on or off. Under KVM, a BPF
> program that walks all VMAs of a task with bpf_for_each(task_vma) gets
> about 37% faster at 5037 VMAs (504 -> 316 us per pass).
>
> Testing:
>  - Performance: the microbenchmark in patch 2 was run on bare metal
>    (i7-14700), and the end-to-end BPF benchmark under KVM on x86_64.
>    Both only cover the uncontended case.
>  - Functional, on x86_64 under KVM: the BPF selftests iters/task_vma,
>    bpf_iter/task_vma, task_vma_dead_task and find_vma pass with
>    PROVE_LOCKING and PROVE_RCU, with no splats.
>  - Stress, on x86_64 under KVM: a BPF program walks all VMAs of a task
>    in a loop while 2 or 4 threads split and merge random VMAs with
>    mprotect(). No splats, also with PROVE_LOCKING and PROVE_RCU. The
>    iterator resumes at the end of the VMA it returned last, so if that
>    VMA is merged with a neighbour in between, the next VMA returned
>    overlaps it or even starts before it. This happens without the series
>    too, at a similar rate: with 2000 VMAs and 2 writers, without
>    lockdep, about 1 in 10000 passes with the series and 2 in 10000
>    without it.
>
> I used an LLM (Claude Opus 5.5) as an assistant throughout this
> series. I have reviewed all of it, double checked the results, and take
> full responsibility for it.
>
> [1] https://lore.kernel.org/linux-mm/20261201131135.2914944-1-hanchuanhua=
@xiaomi.com/
> [2] https://lore.kernel.org/linux-mm/CAJuCfpFP_Zno2pN9GkUGJFKpjbe1=3DYRF8=
Qk5tWLck3uadgKFWA@mail.gmail.com/
> [3] https://lore.kernel.org/linux-mm/aw_fpcuaRgHvMhpW@gremlin/
> [4] https://lore.kernel.org/linux-mm/CAJuCfpEWYUfVOYKGzvRJoEsb9ny1SczEg7z=
kgFRMwHw=3DcEc26w@mail.gmail.com/
>
> Chuanhua Han (2):
>   mm/mmap_lock: add try_lock_next_vma()
>   bpf: use try_lock_next_vma() in the task_vma iterator
>
>  include/linux/mmap_lock.h |  4 +++
>  kernel/bpf/task_iter.c    | 44 +++------------------------
>  mm/mmap_lock.c            | 62 +++++++++++++++++++++++++++++++++++++++
>  3 files changed, 70 insertions(+), 40 deletions(-)
>
>
> base-commit: 7d1a16abe4cc5dccd21e3d6262e44433a5885d27
> prerequisite-patch-id: 5dff458c923da4b2ce990cf4e1f009e7043d88bf
> --
> 2.34.1
>

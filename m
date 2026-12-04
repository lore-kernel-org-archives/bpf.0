Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796402368;
	b=w8LKMEwxZ/RdcYPGeAOyiWYq041sR3QfdUY0iv4r3RXE7peceYE7sNLcgohVxf6RKIzh
	 QxoPNFTmi8VrHyCKWiEVVe4zqk21gwkvxr5WxOIzzI0XXTgu4PLK9a+JWdnd8CK+sBU9A
	 HY/AAMEnlYLOY0U1JubitXqKhs9LOMKzpp6gRC1sNeO6lgEXHFBt2/TGorE659KMHWk5y
	 JYQIQyl5hwcKBeLUh6sbdYLnwGkAiXRTJn2twjsw6ubrQe/UK/b9CxNkrJP7QwYJVe5Zk
	 sM3ZTIEjYsRc2PC95wiMjFkvq9Y89izqtQY2ahz+THS7B/c4LswLVuFhxxO6U+vqcBw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796402368;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=CdepiFxqvUS3APu/VIpWbs9TAu0xEZmabOiQZqkC59c=;
	b=SQJYC2lzLZpsX5COSVg9xxARVH4o3Zo9O2P8f6iYy5AO7x2GinLygpOyHtnHrkJ5w1y6
	 rLZKLjxwlZGDyrAJea9pPgrhaSWQ3wSFBmu6gJkxpLl82lJUTwqCAoaXSVqt+f9ePOB+S
	 2q7vXLO9jliPtFdDDg3GguX/eMRU7H1AnSONfJbUDysasdCFllwq3qoZCmlj/Fd4EPlua
	 NpRoTclUBnmeRK5YQhzb2qL7kuniLEdhpoeW+bw/OaYvYstuy+4aqNDtS/Ycoo7se3V6o
	 e/rhgJVqF2y199IfPmfXc9lcxz/LHFDAiblD380x9Sdmg4HgCHlphwNPPAeoX0MVYUQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YCE2HE95;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 152F0606A32F
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 16:39:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 152F0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YCE2HE95
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-55be673e029so296821cf.1
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 08:39:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796402367; cv=none;
        d=google.com; s=arc-20260327;
        b=i5UEhD1wjiPRwhn6Hqx9M4VGs47Np/HUseq1639N6onCd/1u4TsQ8UP6dpu3OB6psT
         bj2Nqvmb6Q8HDHEmp2ZMvEVMxDgE+JZycU5mpLxi7nEn1/IWRGCNOZqA2zsMuLsI97+s
         CssGex6RWKjSHB5YH8oY9pkJAPLpvfopflcTd1qJ14txogTSxh6qsRTWn5y42sEId0dY
         UBm7AdCL3/tkT8UbHEtewOeJbboafDRLGggIn722GabyoWE55dvi1+9uQf7YVLQP1jAK
         O1qS5CViF9W9djV6+pzhM8NI9G+Xbb8S8fb5GNPkRa1qpkMvv1M8NuA3R5N08n/aOs6p
         g8Og==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=CdepiFxqvUS3APu/VIpWbs9TAu0xEZmabOiQZqkC59c=;
        fh=Nik9KAhFWQ5fA/A9TnJh7a8Le9xN9RAvN2ffN0kc6Hc=;
        b=NtCQd1ZrBp3UaEaHRxDe2L0l1gwgWEwI6kg5CUy9juOSG4KAe0yoJ8w7p0yMMcWeGB
         wLdTXqqCBhzaG9JGhkjTEK8ZAkWznFEfZMwfTSRPANEv2s0zzcaQK7jMlt9phMxuHy/h
         x9ELzlqUhaRITndyABz9UWZAp0hdg0C6SHglsyQp0XpJbdHWIkpR74/80X1Q15ApKFUm
         wO64m8Xkf4XZ+SFPUbEA0SrqJmN9L9xQuDcNLSH/sKCH2uPhzv9SSX8dVxZTQEuH79FM
         ssFBcGAdPURM4KOWV7VlmRmGEO1JlNr6ib587HGc4rJVd/3k6vnx30bdEvzumQW5wxrb
         Qy8g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796402367; x=1797007167; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CdepiFxqvUS3APu/VIpWbs9TAu0xEZmabOiQZqkC59c=;
        b=YCE2HE95xhDh1DMfZpjnW1bSbR5iuP2vapEJfRnx85Wp5g0SLpwZRVKv/E5M47U5n3
         pjNiIAHU+jPwJOKLzd0JhbETRSQyQxmIq9PM3tNkKbTcanmZIGF1E55RKFsXQkwGgsRM
         BQ9to2DOcuPjAnTEpQ640EixUH/FsNS07SwMpDJILP/1v/Qqd5Dpfa3DYrC/XKuKpa9H
         ynz+QbjcWP0Gu0J44FsfVyDSvI5u6d0j/oOQqZ2rGCrCSvIcr1kNgkdDIkvMClZ3qVei
         WZR9qcvnsY4SOsdXevIoB4RsKrGRxQxT8ErWmCWzDulhUCi5L1Ka06huCfs2SfK0oTIE
         d6Jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796402367; x=1797007167;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CdepiFxqvUS3APu/VIpWbs9TAu0xEZmabOiQZqkC59c=;
        b=KG6qz/MwAW+UnuengZ3IZUmsErmuoxLyZkmfoTybdMbJTQS0lXt4chUfgYd3g8yIma
         9JzsKth9WGqf7cvKpOc71zmrnI8w0AMfuenc25QmleKYtWedXY7hyXNZf6iBsEIYKroy
         1dsE+iLEbO/CeQFedBsdrX5/DRe3d1kgvxUakBOSlU65cXWGEByBZ/vrtqRXVA04kvFi
         SxkP1KX0cXkrxklpSOJ2l1WASf8xG2iQboEr3SwIb8wZGQB19us3M+xitPFycSCRaP5Z
         7Nr/jnw77Ql/1nb2Vx4hP6JqQWhJbE1nfp4/JrmNxH60W7WEXm4RhAlchuyS6M3lRuzg
         uCoA==
X-Forwarded-Encrypted: i=1; AL+hErGmZMga3DPDRZXU+qiDzjTnYBZ5QMciiyOl9iSHc0A6isHE00ydUd3vd6N87/GV+sKYcmU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/IXqx/RObgdKUGz93LhvEozibI7m8wFNiexui7FoTe8lo0qtHB
	+wmPDFMbKpxglES6y3LmA+wS+oHdfEcghuvlVRC+If3NndQrE2GGsqn4TA10yTqFsYMjz9Ca5CJ
	dtEhARvvnl8RCE0DTm46u02A9tqlb/nxjHSwAR4zi
X-Gm-Gg: AZFdTZecV9m/DrP+uGcXjlfKD6zpmvwbvZ1lfS5vduNWQGNGRJl/XOyKGtyerj5rqoX
	ESKxooDZJpe4bvPRt8z9c0O9wU+QQCFhtU84QcWmGtgU5yWNRLEZW4e+O7272rKoXIsH4M1FVi1
	HBkjgwDgk5NwdX65F/7/vYzXG3kS3IMHnxoR88QygMsRb8Yt35HZBwoRGQfp1Ni4H5UndEi2Gpr
	UtDjlsnI1iB5OtaYlI0M/AIicziIcrqX0gqKuskRp8PJsg+kiWKiwbV28G5+7H6a4O+DGRVMNbB
	vZT88ez90dJ80y4jIjw0RD4eion0PPL5nV3A7h9SmYautG25pPkKRQekgo/WPstXB+UKPVJ4bc8
	ZcUaMfyxaWHTtSQCp7LGIWPwwmdyH0fVSLasVLBHXfesSVGv1ye3q9urm/iUsMJFZT10=
X-Received: by 2002:a05:622a:5587:b0:533:9731:f0f1 with SMTP id
 d75a77b69052e-55e45e7c468mr657691cf.10.1796402366471; Fri, 04 Dec 2026
 08:39:26 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <ed76be2c2d97d398770d742df8028634925da3e4.1796365469.git.irogers@google.com>
 <sashiko-outbox-249279@kernel.org> <CAP-5=fWpeLP4Cm3NKi_NKjhvE+6bmhd2XChTd=cj_6iud+n9fw@mail.gmail.com>
In-Reply-To: <CAP-5=fWpeLP4Cm3NKi_NKjhvE+6bmhd2XChTd=cj_6iud+n9fw@mail.gmail.com>
From: Ian Rogers <irogers@google.com>
Date: Fri, 4 Dec 2026 08:39:14 -0800
X-Gm-Features: Aa3M54ooT250WWNJat0mP7d02sKTsFxIROR-tj-vQsh4PN4WLfnU30JHpQuiQ0o
Message-ID: <CAP-5=fWU=Mhm6ntqGCW=qKa0N2gCpv4Qa1qmY94EvmSguFDJ_A@mail.gmail.com>
Subject: Re: [PATCH v6 1/2] perf/core: Add PERF_EVENT_STATE_ON to fix filtered
 event enabled time
To: sashiko-reviews@lists.linux.dev, Peter Zijlstra <peterz@infradead.org>
Cc: linux-perf-users@vger.kernel.org, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 8:38=E2=80=AFAM Ian Rogers <irogers@google.com> wrot=
e:
>
> On Thu, Dec 3, 2026 at 11:00=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
> >
> > Thank you for your contribution! Sashiko AI review found 2 potential
> > issues to consider:
> > - [Medium] perf/core: O(N) INACTIVE scan per tick in
> >   perf_adjust_freq_unthr_context()
> > - [Medium] perf/core: O(N*S) sched mutations and double userpage update=
s
> >   on rotation
> > --
> >
> > commit 7f7c05c1a50554767d36de028fe90262549caf18
> > Author: Ian Rogers <irogers@google.com>
> >
> > perf/core: Add PERF_EVENT_STATE_ON to fix filtered event enabled time
> >
> > This commit introduces PERF_EVENT_STATE_ON for enabled events that are
> > filtered out during sched_in and reserves PERF_EVENT_STATE_INACTIVE for
> > flexible groups that cannot be scheduled due to counter or exclusivity
> > constraints, linking them onto epc->flexible_active after the active gr=
oups.
> >
> > > diff --git a/kernel/events/core.c b/kernel/events/core.c
> > > index 614f9f0e65005..fc312d3e309fd 100644
> > > --- a/kernel/events/core.c
> > > +++ b/kernel/events/core.c
> >
> > [ ... ]
> >
> > > @@ -2505,16 +2509,23 @@ event_sched_out(struct perf_event *event, str=
uct perf_event_context *ctx)
> > >
> > >       perf_event_set_state(event, state);
> > >
> > > -     if (!is_software_event(event))
> > > -             cpc->active_oncpu--;
> > > -     if (is_event_in_freq_mode(event)) {
> > > -             ctx->nr_freq--;
> > > -             epc->nr_freq--;
> > > -     }
> > > -     if (event->attr.exclusive || !cpc->active_oncpu)
> > > -             cpc->exclusive =3D 0;
> > > +     if (active) {
> > > +             if (!is_software_event(event))
> > > +                     cpc->active_oncpu--;
> > > +             if (is_event_in_freq_mode(event)) {
> > > +                     ctx->nr_freq--;
> > > +                     epc->nr_freq--;
> > > +             }
> > > +             if (event->attr.exclusive || !cpc->active_oncpu)
> > > +                     cpc->exclusive =3D 0;
> > >
> > > -     perf_pmu_enable(event->pmu);
> > > +             perf_pmu_enable(event->pmu);
> > > +     } else if (refcount_read(&event->mmap_count)) {
> > > +             /*
> > > +              * active events get this through ->del().
> > > +              */
> > > +             perf_event_update_userpage(event);
> > > +     }
> > >  }
> >
> > [Severity: Medium]
> > Does transitioning every inactive flexible group and its siblings throu=
gh
> > event_sched_out() and group_set_inactive() regress multiplexing rotatio=
n
> > latency and double userpage updates?
> >
> > In perf_rotate_context() (every 4ms in hardirq context), __pmu_ctx_sche=
d_out()
> > now walks all groups on flexible_active, including unscheduled inactive=
 groups
> > and all enabled siblings, moving them to PERF_EVENT_STATE_ON and updati=
ng
> > mmapped userpages here.
> >
> > __pmu_ctx_sched_in() -> merge_sched_in() then calls group_set_inactive(=
) on
> > those same unscheduled groups and siblings, mutating them back to
> > PERF_EVENT_STATE_INACTIVE and updating mmapped userpages a second time =
under
> > ctx->lock with IRQs and the PMU disabled, even though neither the CPU, =
task,
> > cgroup, nor EVENT_TIME changed between the two calls.

+Peter Zijlstra

> This is the expected cost of moving the siblings with their leader,
> which Peter preferred over v4's approach of having ON siblings inherit
> INACTIVE through __perf_effective_state(): "In all the various forms
> that I tried we need to iterate the siblings one way or the other, so
> we might as well also change their state."
>
> Rotation already visits every flexible group in merge_sched_in(), and
> previously group_update_userpage() already walked the siblings of an
> unscheduled group when it was mmapped. The extra work is a
> perf_event_set_state() per enabled sibling, and the second userpage
> update only happens for mmapped events, which are rarely multiplexed.
>
> > [ ... ]
> >
> > > @@ -4156,29 +4178,38 @@ static int merge_sched_in(struct perf_event *=
event, void *data)
> >
> > [ ... ]
> >
> > > +     } else {
> > > +             struct perf_cpu_pmu_context *cpc =3D this_cpc(event->pm=
u_ctx->pmu);
> > > +
> > > +             event->pmu_ctx->rotate_necessary =3D 1;
> > > +             perf_mux_hrtimer_restart(cpc);
> > > +
> > > +             group_set_inactive(event);
> > > +             list_add_tail(&event->active_list,
> > > +                           &event->pmu_ctx->flexible_active);
> > >       }
> >
> > [Severity: Medium]
> > Does appending unscheduled inactive groups to pmu_ctx->flexible_active
> > degrade perf_adjust_freq_unthr_context() from scanning only active coun=
ters
> > to scanning all multiplexed flexible groups on every scheduler tick?
> >
> > On every tick with a frequency-mode event or unthrottle pending,
> > perf_adjust_freq_unthr_context() holds ctx->lock with IRQs and the PMU
> > disabled and walks flexible_active in perf_adjust_freq_unthr_events(), =
which
> > continues past non-active entries rather than stopping at the first ina=
ctive
> > group.
> >
> > In addition, perf_pmu_ctx_is_active() checks !list_empty() on
> > flexible_active, so a pmu_ctx with only inactive groups triggers unnece=
ssary
> > perf_pmu_disable()/perf_pmu_enable() cycles and a full list scan on
> > unthrottle ticks.
> >
> > Since active groups precede inactive ones on flexible_active, breaking =
on the
> > first non-active entry in perf_adjust_freq_unthr_events() and checking =
the
> > head entry state in perf_pmu_ctx_is_active() would avoid this.
>
> perf_adjust_freq_unthr_context() only walks flexible_active when the
> context has ACTIVE freq events (nr_freq is only incremented for ACTIVE
> events) or on unthrottle ticks, and the walk filters on =3D=3D ACTIVE, as
> Peter noted on v5.
>
> Breaking at the first non-ACTIVE entry is possible, as on hardware PMUs
> the ACTIVE groups always precede the INACTIVE ones on flexible_active:
> after the first failure in merge_sched_in() can_add_hw is 0, and
> perf_promote_sibling_to_leader() adds ACTIVE siblings at the head. It
> does tie the loop to that ordering though, so I've left it as is, but
> I'm happy to add it if Peter prefers.
>
> Thanks,
> Ian
>
> > --
> > Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/ed76be2c2d97d39=
8770d742df8028634925da3e4.1796365469.git.irogers@google.com?part=3D1

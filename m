Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796402325;
	b=YQQPyNajQyiWqbSV9WsihJV71tEE0a0BTeWlQhY5xjqFfS6SDNXWQQWICj9XhgqSBygP
	 87MTEBsG3WDi+PesVIK2i+0SuQ5LRzAfVDCe/A8476d5lLoy876SvW9NW3fyweNhZ20x4
	 timaHHEhsQK7HCKRyDS5RJ05qC84itmoCogyUQtRdKuWSmoKgqFAWZD/iohsZEnJc2x38
	 f0s7e0nPN3EzEpI5QZUfSMqSsUajl22xHj+4T780Qcs1uaNKRk4KeuKT03du2HJ8NoUD8
	 PVLP1n5u2A/xNnZOri8QkiDBHeQ0OAdt/l1FSxohQz4qz+/77nShO2zBVzV4AraiIqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796402325;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=UXsd5RsSTgnN4Hfz8esupIesnNUe3tXg15HkWRwLq5A=;
	b=MhaqiFSg/WQc6J7fu9xcMMtDTJBWPrheIZwlS7MuGtXs89tmNFkGo/3yqdIOpjxDiSN7
	 S7ZJrAWquhnDtiYLmKSL6OHi35dR/1Mfl5+bx496t0TuVXOXPV1NEbYyvTdshwDbN8IaD
	 mZF3m7VldOsfiCH+D7iaWa+Zzs3srQxFAn0Hbo4wHZ7DDg+WyhgA+LJi7VGQp1+OeJJx6
	 GfCnxGO/N/nZJLiz7uJ6eh00Zaxc3a7dMgwXiUMZX4esNDsgsmPglcnd/0kinpu3CvUtV
	 bKLl/5q/gex1y8TiYOeh0Q58P41LqsDhh4zL93N8+mS/LK6fM6ypLtZbGSOBy05ByZg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GcNUVKkm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D461A606A322
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 16:38:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D461A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GcNUVKkm
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-55be673e029so296501cf.1
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 08:38:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796402324; cv=none;
        d=google.com; s=arc-20260327;
        b=kN8nA2kw+JDsA5AP4E1B4aJtCH2VTneR+zGLQ82oD+79e5W5JNW/wh/RFV28P17bD+
         zeUirHPPcpHADEwSiX2DmHQlLsUwQsyTZJuuj3hYrWe4IooRNnhRRxCvmITXefrERRjO
         TxpJZTArKarTVRhbCMkBj8jzGAUwLkaSRfAe48oAwixlZhMoajNjINlY+MWNLgV7ITV+
         lPvYoVMqXdkHUy+htxNB8qzQlQOVl6DcxkVa2rfJPOFisj/dGvLjHI5B3Eg8o5gt85fK
         uFNpV27ic9sSgSRFdYVQuU9WNO2fiqiQqXo7/iY47FZfZ0emxp4ggbReMyDuWh9dj6gN
         CHvg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=UXsd5RsSTgnN4Hfz8esupIesnNUe3tXg15HkWRwLq5A=;
        fh=fLcSxHODTNOquQKvzh73gfylTGQKVul3ZeDl8oTe66s=;
        b=g43vphjtylcAnpJkIjpa/Zxe6ReRQI5HC0iXqL39O+JF8yfoquWHkmWLRFSY/OFzaQ
         ntfSlkazb2Om/K+usBDlv+aovzhuTG3W91uTnHa/I930gxCsohTf8zwrIinHynLCY/40
         7KX3qmNNtc1ApuJSXfQOJoU2Ymqj3TyYQ272fx1KtgJJyeM+BlBwA0TbsrxDVPRuTqCo
         Jnfzm8FPBZGQ6fmQXqp9WXKUMTfAP86r5fn2Ej3r2klADiikm7sGawcVsdG9TNCbqvJP
         EoNUi12CSTwoKgfJj8/hZ2ceo3Y1DQJULXiwUClHOsafplslzaBaO2akpWHX5pKuz1VQ
         u/BA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796402324; x=1797007124; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UXsd5RsSTgnN4Hfz8esupIesnNUe3tXg15HkWRwLq5A=;
        b=GcNUVKkmUOQjSVRobnuPioD7eIoaly6uhb038egAfWgaTkIeJpOvRAlkAkdoUjvSbo
         clko9LA6m868KAJEHPtbP7KGpN7BpE/WYyFYvzUKFgJcoWTXolEImeQtNQ5L08WY26RO
         q37rnRrl0/CILKWf72ChPyo+Xw/Mb5V4gFQyHSGvsMTLbhVlgd+IlwmjUwWj2n1B8oGY
         yivQVO98cDmeBfRvOkneOr9bMWQE/fPUQjWcp/BILLWMlr8cl5HAi3fdH9in+mQv8WJA
         s3JBNAM3Yj+0lyPRDSUNLpMkwrtp7jB216xGP7a0b+wFHb6dNq/7dyEkhoOYjpvoAM39
         /glQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796402324; x=1797007124;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UXsd5RsSTgnN4Hfz8esupIesnNUe3tXg15HkWRwLq5A=;
        b=TpEcK7/JAFRMPiNfjk8mKhvBe5DAU+n5r/HhcKc3zuJqJzFizAXo7pmm7Iv+v3dQRY
         SjW7mGU5LSCnkEaYaGNCC5LDY3n0lNex/PO8KcOO4disFdx5o29Kbp2wd/RjcitK+MXS
         5neYNvpzWeRFrecT5ic5cLWG7rilzU5lhVmxREPD5GBEQVGXWmEBbIB11UEVfWc8VWzw
         G7uOqO6nwYO2P0e7eJMrKzOzwTWRdBscuZnlhP3A9A0upvuwUoA9ux+y14omgY3nsyju
         8nKMlsVY+mWxjglvQAp6T9CbyYba4axzu7Md7cMdWmNx6WUsZb4C1spvwalH0c0Vj+ls
         Wu0Q==
X-Forwarded-Encrypted: i=1; AL+hErFbgqhuzIto15YAGmM03u3xd1qRDQXxWhbF6+mAgJWGCOwzBsqZdHjkRfW98TPWBMhGgIQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/0iSXxkmhGNnzXrRMniTshX7f7ZL2sYChuUoKClgTYiLVuLK7r
	hwc8UOT4PB10W0i/78ImJEF31hmHjte4Mk0KR5JZFzYX+hBkuUfC4ydWs8L5zAAK+3F5Tg/3imn
	ta/u62gn0PjNElaa/XqhADOVOI+AnLeUPLZ++IjAWSuaG/i8sens3KE43SN4=
X-Gm-Gg: AZFdTZc3IdExT0wJf7tp3WJQxSQZc21Nx9Uy268eVp5NfQGjXG/mfx+6S/uXMo5QXDL
	nwGHGa0lbNmC1+Hmi8F7WB9hp3U+xpSjfs/zDrNTDiy+sn18UemKGza9VXfehpS5KvBmJv8++mb
	KeeTHr7cQFkdOWlxNKivos8GMKPM0S36HCCTsQQGc0DuH7hYAekRxDfDHwhuTU3OEqfvDPJ7hG+
	AwLUQA+PFFIqVZ+r30nA7yJ21OxJxvp9FqhiCQCUcJa5lphk3fenxrXP9WKHrE83XbZ050sDwfo
	AbYPaRP+o/u0YYA42TaFWkP42a8D7YNXT636N1xSTvPl+UzBX5cj+pkMZfK5NySDI+6E/JK9b80
	Y1Vq+zxEbVfM2Vv8oIAK1q7iwmYufzGnwDRoCQFVJnCeSHJLNwFm7rr4GXWF4diYWxO0=
X-Received: by 2002:a05:622a:5a0b:b0:536:934f:7da2 with SMTP id
 d75a77b69052e-55e45d55463mr576331cf.2.1796402322975; Fri, 04 Dec 2026
 08:38:42 -0800 (PST)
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
 <sashiko-outbox-249279@kernel.org>
In-Reply-To: <sashiko-outbox-249279@kernel.org>
From: Ian Rogers <irogers@google.com>
Date: Fri, 4 Dec 2026 08:38:31 -0800
X-Gm-Features: Aa3M54qG0Un1TYFT1INncjhXSPptiZGh7IemtB92T-LxW3b8Eg51XfgtKcOUhZY
Message-ID: <CAP-5=fWpeLP4Cm3NKi_NKjhvE+6bmhd2XChTd=cj_6iud+n9fw@mail.gmail.com>
Subject: Re: [PATCH v6 1/2] perf/core: Add PERF_EVENT_STATE_ON to fix filtered
 event enabled time
To: sashiko-reviews@lists.linux.dev
Cc: linux-perf-users@vger.kernel.org, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 11:00=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] perf/core: O(N) INACTIVE scan per tick in
>   perf_adjust_freq_unthr_context()
> - [Medium] perf/core: O(N*S) sched mutations and double userpage updates
>   on rotation
> --
>
> commit 7f7c05c1a50554767d36de028fe90262549caf18
> Author: Ian Rogers <irogers@google.com>
>
> perf/core: Add PERF_EVENT_STATE_ON to fix filtered event enabled time
>
> This commit introduces PERF_EVENT_STATE_ON for enabled events that are
> filtered out during sched_in and reserves PERF_EVENT_STATE_INACTIVE for
> flexible groups that cannot be scheduled due to counter or exclusivity
> constraints, linking them onto epc->flexible_active after the active grou=
ps.
>
> > diff --git a/kernel/events/core.c b/kernel/events/core.c
> > index 614f9f0e65005..fc312d3e309fd 100644
> > --- a/kernel/events/core.c
> > +++ b/kernel/events/core.c
>
> [ ... ]
>
> > @@ -2505,16 +2509,23 @@ event_sched_out(struct perf_event *event, struc=
t perf_event_context *ctx)
> >
> >       perf_event_set_state(event, state);
> >
> > -     if (!is_software_event(event))
> > -             cpc->active_oncpu--;
> > -     if (is_event_in_freq_mode(event)) {
> > -             ctx->nr_freq--;
> > -             epc->nr_freq--;
> > -     }
> > -     if (event->attr.exclusive || !cpc->active_oncpu)
> > -             cpc->exclusive =3D 0;
> > +     if (active) {
> > +             if (!is_software_event(event))
> > +                     cpc->active_oncpu--;
> > +             if (is_event_in_freq_mode(event)) {
> > +                     ctx->nr_freq--;
> > +                     epc->nr_freq--;
> > +             }
> > +             if (event->attr.exclusive || !cpc->active_oncpu)
> > +                     cpc->exclusive =3D 0;
> >
> > -     perf_pmu_enable(event->pmu);
> > +             perf_pmu_enable(event->pmu);
> > +     } else if (refcount_read(&event->mmap_count)) {
> > +             /*
> > +              * active events get this through ->del().
> > +              */
> > +             perf_event_update_userpage(event);
> > +     }
> >  }
>
> [Severity: Medium]
> Does transitioning every inactive flexible group and its siblings through
> event_sched_out() and group_set_inactive() regress multiplexing rotation
> latency and double userpage updates?
>
> In perf_rotate_context() (every 4ms in hardirq context), __pmu_ctx_sched_=
out()
> now walks all groups on flexible_active, including unscheduled inactive g=
roups
> and all enabled siblings, moving them to PERF_EVENT_STATE_ON and updating
> mmapped userpages here.
>
> __pmu_ctx_sched_in() -> merge_sched_in() then calls group_set_inactive() =
on
> those same unscheduled groups and siblings, mutating them back to
> PERF_EVENT_STATE_INACTIVE and updating mmapped userpages a second time un=
der
> ctx->lock with IRQs and the PMU disabled, even though neither the CPU, ta=
sk,
> cgroup, nor EVENT_TIME changed between the two calls.

This is the expected cost of moving the siblings with their leader,
which Peter preferred over v4's approach of having ON siblings inherit
INACTIVE through __perf_effective_state(): "In all the various forms
that I tried we need to iterate the siblings one way or the other, so
we might as well also change their state."

Rotation already visits every flexible group in merge_sched_in(), and
previously group_update_userpage() already walked the siblings of an
unscheduled group when it was mmapped. The extra work is a
perf_event_set_state() per enabled sibling, and the second userpage
update only happens for mmapped events, which are rarely multiplexed.

> [ ... ]
>
> > @@ -4156,29 +4178,38 @@ static int merge_sched_in(struct perf_event *ev=
ent, void *data)
>
> [ ... ]
>
> > +     } else {
> > +             struct perf_cpu_pmu_context *cpc =3D this_cpc(event->pmu_=
ctx->pmu);
> > +
> > +             event->pmu_ctx->rotate_necessary =3D 1;
> > +             perf_mux_hrtimer_restart(cpc);
> > +
> > +             group_set_inactive(event);
> > +             list_add_tail(&event->active_list,
> > +                           &event->pmu_ctx->flexible_active);
> >       }
>
> [Severity: Medium]
> Does appending unscheduled inactive groups to pmu_ctx->flexible_active
> degrade perf_adjust_freq_unthr_context() from scanning only active counte=
rs
> to scanning all multiplexed flexible groups on every scheduler tick?
>
> On every tick with a frequency-mode event or unthrottle pending,
> perf_adjust_freq_unthr_context() holds ctx->lock with IRQs and the PMU
> disabled and walks flexible_active in perf_adjust_freq_unthr_events(), wh=
ich
> continues past non-active entries rather than stopping at the first inact=
ive
> group.
>
> In addition, perf_pmu_ctx_is_active() checks !list_empty() on
> flexible_active, so a pmu_ctx with only inactive groups triggers unnecess=
ary
> perf_pmu_disable()/perf_pmu_enable() cycles and a full list scan on
> unthrottle ticks.
>
> Since active groups precede inactive ones on flexible_active, breaking on=
 the
> first non-active entry in perf_adjust_freq_unthr_events() and checking th=
e
> head entry state in perf_pmu_ctx_is_active() would avoid this.

perf_adjust_freq_unthr_context() only walks flexible_active when the
context has ACTIVE freq events (nr_freq is only incremented for ACTIVE
events) or on unthrottle ticks, and the walk filters on =3D=3D ACTIVE, as
Peter noted on v5.

Breaking at the first non-ACTIVE entry is possible, as on hardware PMUs
the ACTIVE groups always precede the INACTIVE ones on flexible_active:
after the first failure in merge_sched_in() can_add_hw is 0, and
perf_promote_sibling_to_leader() adds ACTIVE siblings at the head. It
does tie the loop to that ordering though, so I've left it as is, but
I'm happy to add it if Peter prefers.

Thanks,
Ian

> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/ed76be2c2d97d3987=
70d742df8028634925da3e4.1796365469.git.irogers@google.com?part=3D1

Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796405895;
	b=vFx/rXrZ490ddGpdzg1N7EFOiCoZl3OrVE2lqomZqt6UrodB7YAAkyRiLNiNoLIrACuW
	 T0A4md7SG9QnGg6NklrNi338fPi6bVl8RfUyEv9LElWfO3KjSvs6iKLVpi+oXeJzcLK5A
	 Diyhxc03GSMj+cLaPru0CMdDbS0zv6pbbnXYZva27vpmGOFCDY8tOk+C8o5Wvj+Wjz/3G
	 /WLcrtnOIZUoFRMWiaGfqhM4AGn/mdaab0GeIdXhEtPviaeSOy+XZKi2r8Cb/PenERh9d
	 UYwedNmNwFRUgj5f7OtQylNka1+QsaFZObTyIcRHXUQ+A0TBFjmTqZsjxgbNgWRyxUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796405895;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ysgiDwrJmc78ehqWeWZg6HKTfpeBkGSMkOhd/niRv9Y=;
	b=IEHfmlTlI74eY7i68ca2kcg8JjJ0rqMm9KnntazomvdaZ0Secj01dRXjEObHAfFpDqYy
	 WaCnH7krjWTOF00FmeD6f3DBiLQnVf3CjiKe2j5FBtJpcjr4GOQefLpFxGuepZCHBTLvN
	 /jWxVDg8WniojVaLfoQZbxqathdo14UbS/LNdW9pCIqLGAlDz5Gc/lMlOuaU+EOty7eg8
	 dOl3oznjZYDaCb18PDVDFhAW4ExoGWaeod4GerHZkeHdSegXIy4FlXxqm4sVO3Tf5nsT3
	 gnv6u+JODxF7+1ATme5ZEE0ULnqrx/QF9Zi3sAcwA1AddMYOwxZ2i2dJAwDGCiXc4JA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pAmrF2rG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8256606A337
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 17:38:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8256606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pAmrF2rG
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-55c7445cf85so312401cf.1
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 09:38:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796405894; cv=none;
        d=google.com; s=arc-20260327;
        b=Kc0+m/1Lkei2GTb+0CwDu4KoGp92dc/L8DzvC78IWVAG1SV9e0lSn3p3w+gTyI0H88
         acrpFO4DkR70r/KUguNuODqRT4uD94XfJYBfGfUsYI4R4DaCNG6nsOa0I+epQr3ID29k
         CsZ1P7daChuaDMpEZ4hCNFwg2rERcHZ8GjyCFiMCCSICnsYKwRxn6CjiyOsh8DwWsL8U
         c137ROBTLM1bqEhz2ng7bDI6X/lyNDQFUPWcqBpQbqiuxuTNavoPHd6kEuU7+C9nceyu
         v+iPXJAggKFJjAry6Tql/v1T9xVX2zw0nVN9M7945M044ceq+zftPwvN8QXzJEG8NLmy
         qzVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ysgiDwrJmc78ehqWeWZg6HKTfpeBkGSMkOhd/niRv9Y=;
        fh=HloMO4z3kvrmp8hnAOhl6K7mmIVkEKNXCad1Y9AIyuo=;
        b=HtoWCCrRcGWUV8d9Vh2AVjG+kXPlhp3OafP5M9evTVpIaYW7iN6vPSEytQCvy0FVc2
         YsSckAPYvPHec1ZTzcuBsCUId+/e36OXdw7ovzyKVV+Vnm0iFoZayeTrhxp7dg48ZD/N
         aNHWM1l50AMGbiXMOl8U2z4HKV2Sa7YXVvoi/PBhyQQH2aU/odypqdgrggFxnQ0l3z3f
         BdDkJTLTMVRzqw0rMOS8OC2+thB9CbQc9grutwwKIzpDp4eTm9GGOW4BcKCfgjjktBVK
         601tqg9wlBCjc9lK57Cqg4gOhteBIPD/tCKdKHgvdnjNmNOLM7WoSQLSh7ZfnbDo95Ev
         p6pw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796405894; x=1797010694; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ysgiDwrJmc78ehqWeWZg6HKTfpeBkGSMkOhd/niRv9Y=;
        b=pAmrF2rG5SUOxAlFkahY5Rmd2xXaMC5fpNurJMe5dl64yp+EBfJPcn87k+FHpnP9jS
         dgxpRhZ+hK8JMkMVg1gHKCAbMH2+tP9RkudNErzDWHdvN33Fgceo1sigcHKgCn/Fv/p+
         fqI5E2PUywEpe+v4tsRgIu60dIf07RilM6g9kvZbjTsQSii+986OLLE5qyg7xxSkR6wz
         UKJoxvDh/ki4wWS/dIAQOdm40cRx6jb0NnESWYffI+fx9A/aSobucjHWjmB1gKY/J5by
         uHEbBvjrNrsKv2DCmd6fud/Xhw2y3GswqanHLvpSU/SiYFWfputrAm8By8EKOT3dv4Lr
         9BBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796405894; x=1797010694;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ysgiDwrJmc78ehqWeWZg6HKTfpeBkGSMkOhd/niRv9Y=;
        b=TtdH0YCx5OQoMxjKqHxcAzmVXq/VkHpSbw7rTQTvq6pab4GwumJrG/dp3WI/kexHRc
         /ox5rUIXtr+3yL/R/d0zFjRFx0Nf7CyfLr3yCZjGZ1rEF5zXY68j2kku7P2jdH+xzb94
         MHq4REWl2GELObOoSsncIeDOjMMkUKyX+pDPheJHXJJ6YiNMKvhCFBOPle3ghzHKxIT/
         epFDp36yStYmiQC6tXz13hduLz3GFlx0aLHHounRe6NFMey7ZfKRuHKuQR4qpHpJmuKd
         n+Qp2wjNYGoHufsMkMLQ2a2yoUO8HJMCfiocnK9fv3+7NZ4gKc2LrDeLwZUPkqQfjyGB
         gICw==
X-Forwarded-Encrypted: i=1; AL+hErFlCvRP/zN6OZtO86A+gL7lqw2l2TOkmnbfS6yoX6qI5uZeKuBD2hP2PhoyHPg/KUCDJuY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+LbzPN2Y4HSaNWBO7RrgF3S7yOpEVgkT3elgFYxINtOW9S1FBa
	DQMBtJiy1YxOeYcUdvCx1Ba+PaGDr/YSVZ1R1nZO2KusVvuOBVls0raHdxknQv+F5Mf2Mc8ZpTX
	9nS8cQoao3dyg+JIybT95I3mIs8yIhu/r+UgB6AFljDV8mlh/MsuoI8Vz
X-Gm-Gg: AZFdTZevbSxV18XuYa2X8AAeyRm1ker/bPhUuxgAhEcXXUoUzAONOlzHMHiyf2iWqxe
	BsztJ4gOs/KWcEVd2vGxorn+SGdtzNVmVSddAo1E4QccYobR4CofnmdfPXx1P5915KFTuGIwNEi
	Pz0sQbDbycFg8fA2ELOc/MItigV7yUJI2jIn4eYW1qng1OHDZq7dubzRy07XUcKURA3xvSPRUW+
	M9wvYffj7S7Xh62Y2vgkv73SpFbl/IxtBWmDLhS3/YYWQGFD1glxNgKZzZVJy2gy3BTdWEUiC8z
	kC/LuteJhQGhRPWnFqVwYQGcE37od/+S3yenWnbyqFCGaZaRISK/D5TIhi7LlgKfGsZpEcHktyY
	esfzS4lUYgzSlMbYXcEMfAtFaBsl8IPduzo1uuEeumJ1dA5kxfc+yShtG1DQ7DuWWVFo=
X-Received: by 2002:a05:622a:1b0e:b0:55e:36e0:29e3 with SMTP id
 d75a77b69052e-55e471dbd3dmr337001cf.20.1796405893194; Fri, 04 Dec 2026
 09:38:13 -0800 (PST)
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
 <CAP-5=fWU=Mhm6ntqGCW=qKa0N2gCpv4Qa1qmY94EvmSguFDJ_A@mail.gmail.com> <20261204171435.GX2668804@noisy.programming.kicks-ass.net>
In-Reply-To: <20261204171435.GX2668804@noisy.programming.kicks-ass.net>
From: Ian Rogers <irogers@google.com>
Date: Fri, 4 Dec 2026 09:38:02 -0800
X-Gm-Features: Aa3M54qfl3g_UALU8qCyNNP0-9e2Am1WEkSXT4QucRiECrBKLXwQHKMUqNzXSYM
Message-ID: <CAP-5=fXakvF7=m9pm7RoA5TCzNfKg=CRNtjDVRZThQYpegehoA@mail.gmail.com>
Subject: Re: [PATCH v6 1/2] perf/core: Add PERF_EVENT_STATE_ON to fix filtered
 event enabled time
To: Peter Zijlstra <peterz@infradead.org>
Cc: sashiko-reviews@lists.linux.dev, linux-perf-users@vger.kernel.org, 
	bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 9:14=E2=80=AFAM Peter Zijlstra <peterz@infradead.org=
> wrote:
>
> On Fri, Dec 04, 2026 at 08:39:14AM -0800, Ian Rogers wrote:
> > On Fri, Dec 4, 2026 at 8:38=E2=80=AFAM Ian Rogers <irogers@google.com> =
wrote:
> > >
> > > On Thu, Dec 3, 2026 at 11:00=E2=80=AFPM <sashiko-bot@kernel.org> wrot=
e:
> > > >
> > > > Thank you for your contribution! Sashiko AI review found 2 potentia=
l
> > > > issues to consider:
> > > > - [Medium] perf/core: O(N) INACTIVE scan per tick in
> > > >   perf_adjust_freq_unthr_context()
> > > > - [Medium] perf/core: O(N*S) sched mutations and double userpage up=
dates
> > > >   on rotation
> > > > --
> > > >
> > > > commit 7f7c05c1a50554767d36de028fe90262549caf18
> > > > Author: Ian Rogers <irogers@google.com>
> > > >
> > > > perf/core: Add PERF_EVENT_STATE_ON to fix filtered event enabled ti=
me
> > > >
> > > > This commit introduces PERF_EVENT_STATE_ON for enabled events that =
are
> > > > filtered out during sched_in and reserves PERF_EVENT_STATE_INACTIVE=
 for
> > > > flexible groups that cannot be scheduled due to counter or exclusiv=
ity
> > > > constraints, linking them onto epc->flexible_active after the activ=
e groups.
> > > >
> > > > > diff --git a/kernel/events/core.c b/kernel/events/core.c
> > > > > index 614f9f0e65005..fc312d3e309fd 100644
> > > > > --- a/kernel/events/core.c
> > > > > +++ b/kernel/events/core.c
> > > >
> > > > [ ... ]
> > > >
> > > > > @@ -2505,16 +2509,23 @@ event_sched_out(struct perf_event *event,=
 struct perf_event_context *ctx)
> > > > >
> > > > >       perf_event_set_state(event, state);
> > > > >
> > > > > -     if (!is_software_event(event))
> > > > > -             cpc->active_oncpu--;
> > > > > -     if (is_event_in_freq_mode(event)) {
> > > > > -             ctx->nr_freq--;
> > > > > -             epc->nr_freq--;
> > > > > -     }
> > > > > -     if (event->attr.exclusive || !cpc->active_oncpu)
> > > > > -             cpc->exclusive =3D 0;
> > > > > +     if (active) {
> > > > > +             if (!is_software_event(event))
> > > > > +                     cpc->active_oncpu--;
> > > > > +             if (is_event_in_freq_mode(event)) {
> > > > > +                     ctx->nr_freq--;
> > > > > +                     epc->nr_freq--;
> > > > > +             }
> > > > > +             if (event->attr.exclusive || !cpc->active_oncpu)
> > > > > +                     cpc->exclusive =3D 0;
> > > > >
> > > > > -     perf_pmu_enable(event->pmu);
> > > > > +             perf_pmu_enable(event->pmu);
> > > > > +     } else if (refcount_read(&event->mmap_count)) {
> > > > > +             /*
> > > > > +              * active events get this through ->del().
> > > > > +              */
> > > > > +             perf_event_update_userpage(event);
> > > > > +     }
> > > > >  }
> > > >
> > > > [Severity: Medium]
> > > > Does transitioning every inactive flexible group and its siblings t=
hrough
> > > > event_sched_out() and group_set_inactive() regress multiplexing rot=
ation
> > > > latency and double userpage updates?
> > > >
> > > > In perf_rotate_context() (every 4ms in hardirq context), __pmu_ctx_=
sched_out()
> > > > now walks all groups on flexible_active, including unscheduled inac=
tive groups
> > > > and all enabled siblings, moving them to PERF_EVENT_STATE_ON and up=
dating
> > > > mmapped userpages here.
> > > >
> > > > __pmu_ctx_sched_in() -> merge_sched_in() then calls group_set_inact=
ive() on
> > > > those same unscheduled groups and siblings, mutating them back to
> > > > PERF_EVENT_STATE_INACTIVE and updating mmapped userpages a second t=
ime under
> > > > ctx->lock with IRQs and the PMU disabled, even though neither the C=
PU, task,
> > > > cgroup, nor EVENT_TIME changed between the two calls.
> >
> > +Peter Zijlstra
>
> Just ignore the thing if its wrong?

:-) I know a number of us have gotten into the habit of not reviewing
code when Sashiko has feedback on it.

Thanks,
Ian

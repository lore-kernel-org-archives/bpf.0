Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.128.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796159189;
	b=QQYeOJ31tsjHpxh1ZPJTXISmgbY7Kh7ABCmSbfPCiayMXVJsm9Huxyp8lcAUO7FJOA+Y
	 cqPqhM1rfBDbQdXdPv+g6rt1JHWDhgJqJ7dlwJsvlMyEqqVeplmK8lR0SLvxbZxlX8m+U
	 BrHt4aL1a6sAyHnhfJc/Ef/5GnczVo4IbRvd6qj6XV06EpU//OAMrfAwwI50CUfyO3Nhg
	 tQJDveBPYsM5Oo+w7OdJHLPoB9GSE16aAkzH9VW8xOaxo9n0mdDDBb3S8AqRqKhZB7rQL
	 wecRkTLIfaifSOO8q035vtaFOb9umIm+b9KF7uzduZfTdzuT2RQAtLOLNyaiyyhmnlw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796159189;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=B8HEJ1s/U9cTE0lvLyjILhGqvp/ERRRkYynoTiTN+Lc=;
	b=zNP2F3H0trHFUrLcw9QlCkofyRXMyXXA3PTMgMr9pZo6ttY56xL0PhLfIfSIJRCZ4oXc
	 2lzZDPcXhg8fjbaP4USF+K6hL8NVerket7OTr0uUBl6qMOpNvyet+3PbZcdE6nf1Rdsxr
	 wYYaW7Aqc8th2pPD6tF1Dp3ftLEJF5WWs0yU2gkvj+5swulu2bo1k+yvA6bL4WjJkNWmc
	 AIjAtr/OGC86Q5b6PzBbY8XQDmtla28TuUaAWqXdwOhhh/vAyX/smyXFOcle2KL1OnGed
	 T7mta/Ogt+kmLiu4K2BYOME0naZowolS0Pt9ZBEiQY02jsdKQBzXRf+BUWgTK9yTl1g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ijKYHMZS;
	arc=fail smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2545B606A322
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 21:06:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2545B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ijKYHMZS
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb6057b333so62567905e9.3
        for <bpf@vger.kernel.org>; Tue, 01 Dec 2026 13:06:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796159187; cv=none;
        d=google.com; s=arc-20260327;
        b=eOVY9I0LgC/glYV3qROLVTMFz2bM24MT5kzsmbXFhbwbBcDQW7HScQ3mHd8RAZtZ8L
         LeLrEyLXSXLps/vBsrxF8b6agPpAC/xJKagwwDxVHZCC3kvpSS0Bovd18jMJ8yP3IlO7
         0VTktklXwUYa5P2r4JbCikMCWEIq4XVDWaZCWlQFDc55uLjW7tpyrJBjNpm5wr9rDMLf
         8sQq3g+0Qf0RH+XlV+M3ZskIPBhYbXQpw09ROh81/PLqNFid2hJ2Mx1NJ/5KRh+aq/XE
         7tokpyLWQsfdsJS8RVFQxiwgmbl9MVoK6scDs8N9TI8rghU2yXnCCW8kR8myu8VNbXUh
         3BUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=B8HEJ1s/U9cTE0lvLyjILhGqvp/ERRRkYynoTiTN+Lc=;
        fh=LuEvb9lsPzDoDAKteuWyDs4DJLx2koVyuUp+gpLFyxI=;
        b=NhKqOIAuoMYGS16L8Ntwk9pdgFuBZ83yyEMtTsiBuf7xFoRNWIN80/QRFHizySzGGE
         dbaXln3yGvPDWb4bS2nHKIuGjgK3grr0eGo8IhuFIa7Ia68Gos8/biAGzyb8duj04DKQ
         v6uQg+39vWtJiBcHzHcZS6RVrxfX8kUXHmx5y4g4UCyC2RuTYlmZ4avKBGUYPuqDZ3qg
         dwj0C8PrZ3JfhJWmCrg4clvqRx5SED2CPM4DTLOzBQvFmHJOwg3Pacyu4V118o0q/Mfu
         pbCGh5n8grqh2mfu4Pw41vpiCD6viLUsp+RNooIdF98ftlVfnvMYgd2qDSNfe/r7+BTy
         pgHQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796159187; x=1796763987; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=B8HEJ1s/U9cTE0lvLyjILhGqvp/ERRRkYynoTiTN+Lc=;
        b=ijKYHMZSKa2w3mr7VDokhI1f1C5G35cln35jXmacRyffp6NLWmGWUbZp6ehlLQh4Qf
         SxU/jaSVUCQRDi/uCNoOnyq2uk7rF1L+ZMkv7P6DU1zonJPhA+yQn7vj3u3krJCM4tOH
         mTGCVw3J/FqWtm+S64rL7a8CIVnBv615HxjlcOa9kI3aFRQQhysx2E5JbxW7XB8Io3/w
         idUQ+WuQ5m9CrLAbUZQjTX0WcGgL4P1wxFJS93p9DF2veVUDq8mkPWAjDt0ttf6LqyQV
         EcEACS8WkshGXvutRZVnQRvr+My34rA8wqDkMiyyd+0BV+TekqsKEARVaYYjTmBU3q8S
         npIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796159187; x=1796763987;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B8HEJ1s/U9cTE0lvLyjILhGqvp/ERRRkYynoTiTN+Lc=;
        b=CWyHgGlFdIcr29w0rLxRxf31633j83CqDVKiHpva/4xjIhmKkeFiUXF+m9hV6JI7u7
         DPpClLG+Zh4qF+TYM/B8yS640MSmOPw2+tbPfPGWMYulXqE0DPbw8thr8B7aRA2ZCLdG
         VuM2KmNmGD59ae84wq74PFVJC+0P1VGJ50GzgBCvWt1qmoXJJsmUP3RhTg5E36qLcl8a
         YOLkGvg8Ta9beCiFerhtBYL/inKdBkQmVhm3jZYn7rcfjxiPja7nL9CwixznYXvGF5Mf
         KjxIGCwLuoUCNNf4NEY3/ZI+spe+cKU5VO4XC6H3cKyLSGzlFr8Pcosp1HsTChVgT+g4
         2B+g==
X-Forwarded-Encrypted: i=1; AL+hErFC/18uzjhfPq7R1O7jpf2jWm7g3++Vpn8Y55TJAeb09IvLJypDzhGBfb4N8EATtkSeZBg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Taz6SP+fcn+N1fEuQ9QrBz8xuzpDo9bf7fYxh1jiUgUykLG4s
	j0WlbK/HnZl8X1f5DxmX4KknEdZGqCLEJKvX0Gqfvq7ZhhwkhWT4jq4SECW6Z0mCuVi7LogVo6z
	H7svK/ACzgvJnkZxghivu1Q/xwWKs4Cc=
X-Gm-Gg: AZFdTZcfXvCoZ7XwyEN4eMVgBO0aToAp9Y6O94Aq7FaaiMk2CHDBqu+zkszcyre9Kp4
	xfTrC97fktxW1wHmmlMIVWf9qsLZO4X4X+DfbvuhSRMYh1L0606c1izONePhbA//OghEyuNOFEH
	Mp0KKQ8AWvyfSo5rkgiZ91NRX9JvOHQNWrpSH2Bsk7wq7TsraEI7xXMsRYxTNQKoRDvgpz1YxwT
	4T6Arx8fTP4ozAr3dszDZaex0Au3bPoO/Pjzo8bgHpi4M3JVrAsQsXNrY0+xuD4Od0wJwt23XnK
	kzFeVLZwQf3aHADewR42HGu5h/myg+k0nqtBUmfHusfkINhGfJucp7hYJtVE/gvtafx+nyayEVN
	4XtjNBxLifmVrue6bsahlmZK8Ec8GQJEGgS6qItLVmcu1XM0vmwNdq2koF9hA/NggwOLERN5zUi
	nHljhkuJKU5buJreOXYZS23hNBaNL6N6Fw5w==
X-Received: by 2002:a05:600c:64c7:b0:4bb:872a:f500 with SMTP id
 5b1f17b1804b1-4bb887c2697mr749969355e9.3.1796159187356; Tue, 01 Dec 2026
 13:06:27 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261117-bpf-preempt-v2-r2-v3-0-586376ec3672@sentinelone.com>
 <DN38312WXPDJ.2KLUTCWSDFL3P@gmail.com> <CAEf4BzavErcSOZhGobqEo68d+2bCnJ8vFxxT_vqb+oQw1j1d7g@mail.gmail.com>
 <DN3X5OIRXSWR.2Y70DWFMPDXQF@gmail.com> <CAEf4BzYxBM3R1s6XDSpN5htzMho4Jp2uBsx9ZBKTPNBvmEffxw@mail.gmail.com>
 <DN4TOVIA1HK7.HEPNDE8WF6HZ@gmail.com>
In-Reply-To: <DN4TOVIA1HK7.HEPNDE8WF6HZ@gmail.com>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Tue, 1 Dec 2026 14:06:14 -0700
X-Gm-Features: Aa3M54rkU81Pk01WqqMoHQbmIQ0ijAp_EzACRrhvcc-_xjXUq0iQpwUE16Mwpso
Message-ID: <CAEf4BzYyX4WVgGtQ6x7rKj2q1SB1exOj3T=TQem24oX+10wwwA@mail.gmail.com>
Subject: Re: [PATCH bpf-next v3 0/4] bpf: Check recursion per task for
 preemptible programs
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: mikeba@sentinelone.com, bpf@vger.kernel.org, 
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	John Fastabend <john.fastabend@gmail.com>, Emil Tsalapatis <emil@etsalapatis.com>, 
	Ihor Solodrai <ihor.solodrai@linux.dev>, Steven Rostedt <rostedt@goodmis.org>, 
	Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
	JP Kobryn <jp.kobryn@linux.dev>, linux-trace-kernel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 25, 2026 at 8:29=E2=80=AFPM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Wed Nov 25, 2026 at 5:35 AM UTC, Andrii Nakryiko wrote:
> > On Tue, Nov 24, 2026 at 6:00=E2=80=AFPM Alexei Starovoitov
> > <alexei.starovoitov@gmail.com> wrote:
> >>
> >> On Tue, Nov 24, 2026 at 01:47 PM Andrii Nakryiko <andrii.nakryiko@gmai=
l.com> wrote:
> >> >> +       for (ctx =3D old_ctx; ctx; ctx =3D ctx->saved_run_ctx) {
> >> >
> >> > do you mind checking if unlikely() around ctx improves performance?
> >>
> >> Mike,
> >> pls try it on respin.
> >>
> >> > So basically to opt out from this behavior BPF program would need to
> >> > stop using any per-CPU maps and just implement its own poor man's
> >> > per-CPU storage?
> >>
> >> poor mans's per-cpu with bpf_get_smp_processor_id() shouldn't work
> >> as an opt-out. See section 6.
> >
> > it's hard to weed through that verbiage in section 6, are you
> > proposing to mark "needs per-cpu protection" if BPF program is calling
> > bpf_get_smp_processor_id()?
>
> yes, because it fixes real prog (falco).

I see, just wanted to confirm, as bpf_get_smp_processor_id() call
doesn't necessarily mean BPF program implements its own per-CPU
storage.

>
> >>
> >> > And even using SEC(".percpu") would still be detected
> >> > as per-CPU usage, right?
> >>
> >> This one is pretty much brand new, so there is no data to make
> >> a decision. I can see arguments both ways.
> >
> > .percpu is backed by PERCPU_ARRAY, so we don't need any data to say
> > that it will trigger the protection, do we?
>
> I think it's slightly different vs normal percpu-array.
> .percpu is pseudo_map_value
> map is pseudo_map_fd.
> So we can distinguish if we want to.
> What I was trying to say is that .percpu is likely only in Leon's tool.
> So this one is easy to fix is we do _not_ want 'needs_percpu_prot' on it.
> I'm fine whichever way.

both are just variations of using PERCPU ARRAY map, so IMO keeping the
behavior the same would minimize surprises

>
> > Still, choosing between handling all events and having bugs (fixable)
> > of handling per-CPU data in my BPF program, I'll choose the former.
>
> but with the diff I proposed you get both:
> per-cpu maps work and there are no missed events.
>

ok, my bad, I didn't understand that what you propose is to inject
implicit preempt disable/enable instead of per-cpu-based "recursion
protection". Given this is non-sleepable BPF program, preemption
disable is probably not a big deal, agreed.

> > Even if we don't want to make that a default, that's fine, but please
> > at least give me a way to opt out from the kernel's
> > over-protectiveness :) and not using per-cpu maps is not a way to opt
>
> I don't follow what opt-out you're asking about.
> Out of implicit preempt disable when you're using per-cpu array?
> Why? How does it hurt your prog?

see above, I thought you still want to keep per-cpu-based recursion
protection for those cases, not just disable/enable preemption. In
that case yep, I don't think opt-out is warranted

>
> > out, it has its valid uses even with preemption. Think about simple
> > per-CPU stats/counters updated with atomic operations and aggregated
>
> wait what? per-cpu _with_ atomic? who does that?

you have userspace that can at any random time collect data across all
CPUs with no synchronization, so why not atomic? Also, uncontended
atomic isn't expensive and there is no cache line bouncing (most of
the time).

> bpf gained _local_ atomic just weeks ago.
> per-cpu with full strong atomic is odd. Why would anyone use that?
> The only case I can think of is nmi-safe-counters.

this as well, think about generic tool like bpftrace/wprof/whatnot
which can run arbitrary kprobe/tracepoint, you can't ever be sure if
it will run in NMI context. but anyways, I think my ask for opt-out
was based on not understanding that you just want to disable
preemption, so ignore me

> When we introduced per-cpu maps 10+ years ago the use case was
> packet bytes and count, so that bpf prog can do
> map_val->pkt_cnt++; map_val->pkt_bytes++;
> and that's what everyone was doing since then.
> combination of migrate_disable and preempt=3Dlazy broke that accounting
> pattern, so implicit preempt_disable unbreaks them.
>

yep

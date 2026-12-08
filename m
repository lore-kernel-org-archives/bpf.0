Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796736386;
	b=Q61V5aFphAr8Gkdkx0CLQoqZIR1FKC5p11yJBG4u8AVQVSrzRDTsgpLsQAavEfR7XZlg
	 pb4Pkckyg9wkFIBdfwZi6netHJB/qSTzAS8/BNrF44mULk9wGnBxJ4xZhBsna8eZZPzZA
	 GAj6DD0RuwaeudPgKtzL6u6hgyBi1hDot9kwJOJcYbsCPdfAmvXoKucltYGVL6b8awoUr
	 Y3Y1+WxmSSKts8Uc/fftmr60iHKILE/sFyuNOP/S/GBeLy45vwbla5JJochATA5JhhvGV
	 nbVQbms9lmb1xsrTlo2B9C9yC0i6Bbpqjys30SNKhAGzlKp0vCRnyFZ7RtsvNgqqjtw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736386;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4khDG5+KY+UR+DAJ/W4fAAsr+gIGfhyvrVOAJCACFhA=;
	b=ksITnQWTqErrapE3Ks5TvNZPamJBLUwnPrEDTo1zjLaQQmtiCOJvIDet5yVx4xTFmnxn
	 8Ntc83EBoiWSKuveZpalb+0N13A3qdTagFxpf+vnnLH7JbtS8/oPZWjVxtRM4tQzUAR03
	 xac4m70owI8YNDIxuSxSH6Pfy9te8TiBVLR1XSJYrv9oKmRExCBowOz2+rKBTf1BzCm7+
	 Wu83J6KHAW9dRRp3olXQcF0otBKmu5tsM7lChNMSpTG6vjxGikxaBRau59YJjLcukBJDn
	 nTArGj7rmu8lAdh2cb2l9tDLEOiRVGVhr5ud26fbq01TFZkffrzV3DbwlWS360V0giQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hHjqz3gC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29B1D606A333
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 13:26:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29B1D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hHjqz3gC
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c3a0d969c4so1405270e87.0
        for <bpf@vger.kernel.org>; Tue, 08 Dec 2026 05:26:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796736384; cv=none;
        d=google.com; s=arc-20260327;
        b=OnYHY12+ApVtJ+nf11Nrk+ystQoXAYJIPZsptoPaTJKQkAJvRn56KeUHxHoLIoqcMq
         boIMMysASbdyn5/3nB4ZFcmKnGpYEsW+0uMKIG0UcT7dUHXSyzT6sJzuiLEHliBd8q6N
         qqZl/JZBLQ5CiORitGb5aVYwcCvmqCbHcJ1Kp+J34qjhhLM0VzOjW2V8Vd+/hATaDtcU
         BTAbjbminfVEtLpOTOW0S0B4kdjvuYf6hQhPJyiJqNKiJxy5BUXMPL+DV2H+pay7gB1w
         SMAZTJXhs8gexlk13NqcoSp59TvUxST79HIfaWQ0wVP0AD5v/Rb7T3yQGdwY2mWJPK01
         6JIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4khDG5+KY+UR+DAJ/W4fAAsr+gIGfhyvrVOAJCACFhA=;
        fh=6HZx/xZFJePEwS9rCoCjEtjOQs46UOvrxMhsneABmso=;
        b=LsabSv6qWdbRPonyJH8rujCmk57y6h/4GnviiEf0pMNUnY3tnnU+PQG+pBFqjSdhqX
         7G7GVYqKk81Imfrqd6uxcab08Yl7nqINo5SAJNv5pJ/T6TSVzrMLz15M+WgeegoEFkRq
         Cu8YWxvlnXqlmWgS2YZRB5qhjTmZyRqFjncgVFhdg7XBA68cyqSb9QqvqsujnLiV4Z6b
         spFLfe0I0sn9vkYp0QcD8rvvQkjhrg4iMUbVvXKdspv+22LXS30QzdsY7kL+IaeYAriF
         MAlCZc/AcINrb+inVDqJjCvui67i9at/9RhKM5Is5p9zcfYBR+zAOlI1viiN7A6MgnON
         AOqQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796736384; x=1797341184; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4khDG5+KY+UR+DAJ/W4fAAsr+gIGfhyvrVOAJCACFhA=;
        b=hHjqz3gCrCUFqzHJZxgtap76BGOoQNMlaJmGhxcyuBaNsipR6YsAyRHH5zvBJ+TINQ
         hdvhqjSbsNjTLZdMV/jM7rV1HcJqjGSaQyYxQzrPVBl4//jV+/jec48wbSYrvmrdudJ4
         t0IRaxKEJjYxWMso5PgOq5FKUVSN9np3h9DmBxbeRPuU72QTz0Lhxq+VxYdltSq93/ex
         t9FKksZUTwlV3+ExCu0GnHR5FQ6U3uKKdFmChb/SYk+gqA+8GOBE0IcKgZJDmvbxOezf
         xakNJRB0qJvfRQFtPPVbDcZ9INnaUN6CtvccjQuDaQCHb1iUud8wDXQ8nLe9pYXNjKgw
         7cmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796736384; x=1797341184;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4khDG5+KY+UR+DAJ/W4fAAsr+gIGfhyvrVOAJCACFhA=;
        b=m379G8gOYGb+69Sq7mzls4mv909pxhM/+sCHtDBJBvvbB1HpkqW5ZwFidhNiSkerrd
         vqFDsDXfQlWrTO/+H7UMPIu5dGl1z2XzuKBbQ74163Gxorz4THk8yq9iafJH/oWItnYz
         uVvSJuM8B8IQJmcQ8x4ixb+V3Va1oF/ZSlWG1Y9GJV3FG7O3JbDiynHXtt73HgUPdXjm
         VfUXflMz/H4gY1Ae5H828upeDWp71PY+vIxQ++NreZV0ug+ah1Ow6JgYDSF485odUeGl
         sjHVhrh9ypfv6B1ba+eQw/fHC5qva1qF8Grv+QWf7adFC+KPEOn1KB499IPI1VsW+o8t
         hOoQ==
X-Forwarded-Encrypted: i=1; AL+hErHeQvGtgfc3OI1uSjav8wHx4AsopbtlySNOzEP4HVkK3pUAH73WFaguIIDUQ5BTA1VlwHk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEMizjxMm5PNhKboMCLjkzU9uex1zZZRIX4e4jqQ38Adu40lOLr
	jhetwLEodIK9k2Av6lrw4rrr5Mg/WtXpXoD7R1ywbXcaW79YaacvZbrhna3J/wxZ+EX0JEX50sm
	RA+2x1HDWeABv72lN2aiKlheGmCpISOw=
X-Gm-Gg: AZFdTZf9l+AFDrEcTNkdWxzcGBXzMoFYUKCGheQ13e6qpydPlqLuHRnQWaBUp8whKOp
	6tnoXerfProAucSgq1RWscYgm/YhMhlibuzrrZ79MbjoW4LI7oAnW5P4fGS3Vq5uK4ZWi0T6q7L
	V3bkTMWtG2/Zqm6kmrCj5ExdO6FLEc9G3gptVJlzUQjATNS69cC3YvnO4ritApuQtxW5iWZ9kIU
	EwBpckS6zWJBtO1jpU6t30mm5/nR/X+Z6DHe9Vt/tFDv/5Tm/uIQaBsnoHuabLxbxUKtGK28wIN
	AUjEFs9XEqVQiC37/D2wrU9QPGNZAnlQI0qg5/43GIAR8Vx1kCinkyXyUqKyk9VrsVVnjEpSevs
	5GFUOKR9umNxmtJtbFndJkmAeBauHOuEunoHo4xAd0zNMD08QyjZGtw9hbvmfv9GG/BlgpR2vXN
	WkARNvkr+0lGwXk+Goit34CQbfllan2L5RagoYrxH0NJD2fmme
X-Received: by 2002:a05:6512:3b1f:b0:5c3:a326:5e80 with SMTP id
 2adb3069b0e04-5c3a32660admr1516790e87.4.1796736383904; Tue, 08 Dec 2026
 05:26:23 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAJr6hDSfRsU7vT3qyO-EzWLQAiFTet6VTrAJDY8F2E8Ur4dkww@mail.gmail.com>
 <684bd175-9a20-4f7e-bc28-dacdc902978d@leemhuis.info>
In-Reply-To: <684bd175-9a20-4f7e-bc28-dacdc902978d@leemhuis.info>
From: Matthias Bertschy <matthias.bertschy@gmail.com>
Date: Tue, 8 Dec 2026 14:26:12 +0100
X-Gm-Features: Aa3M54rMARFsHDc_WqCl1MIQe1aO5SWD-kmYVLjcsJvnC2qU-ybpG6BNc6nQ-tk
Message-ID: <CAJr6hDSyq1wEnnB4wZDWsXk+Sv4ea52DRo2-EuGx7Ydso6rzrg@mail.gmail.com>
Subject: Re: [REGRESSION] 7.1.y: BPF programs on syscall enter tracepoints
 only run on CPUs with a perf event
To: Thorsten Leemhuis <regressions@leemhuis.info>
Cc: stable@vger.kernel.org, Steven Rostedt <rostedt@goodmis.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Mykyta Yatsenko <yatsenko@meta.com>, 
	linux-trace-kernel@vger.kernel.org, bpf@vger.kernel.org, 
	regressions@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

You're right, sorry for the noise. I hit this on a distribution kernel
(Parrot, 7.1.13-based) and only checked that 7.1.y upstream carries the
same code, not that 7.1.y is still maintained. Mainline and the
maintained stable/longterm trees order the BPF call before the
hlist_empty() check, so they are not affected.

I'll report it to the distribution instead.

#regzbot resolved: only in EOL 7.1.y; reported to the distribution

On Tue, Dec 8, 2026 at 2:21=E2=80=AFPM Thorsten Leemhuis
<regressions@leemhuis.info> wrote:
>
> On 12/8/26 13:58, Matthias Bertschy wrote:
> >
> > Since v7.1.6, a BPF program attached to a syscall enter tracepoint
> > (PERF_TYPE_TRACEPOINT + PERF_EVENT_IOC_SET_BPF) no longer runs for
> > syscalls on CPUs where that tracepoint has no perf event, when the
> > syscall's enter event reads user memory (execve, openat, ...).
> >
> > Tools that attach through perf_event_open(pid=3D-1, cpu=3D0), as
> > cilium/ebpf does for every tracepoint, now see these syscalls only on
> > CPU 0. The exit tracepoints are not affected.
> >
> > #regzbot introduced: be94a3a77e7e
> >
> > Cause
> > -----
> >
> > The 7.1.y backport of 2c2b322acdcc ("tracing: perf: Fix stale head for
> > perf syscall tracing"), be94a3a77e7e, added this to perf_syscall_enter(=
),
> > inside the "if (mayfault)" block:
>
> Help me out here please, as I seem to miss something: why do you care
> about 7.1.y? It's EOL upstream for months now. If you are using a
> downstream vendor kernel based on it, you have to report the problem to
> the vendor.
>
> Ciao, Thorsten
>
> > /* The above may have caused a migration */
> > head =3D this_cpu_ptr(sys_data->enter_event->perf_events);
> > if (hlist_empty(head))
> > return;
> >
> > In mainline the same check comes after the BPF program has run:
> > 57918341dd19 ("bpf: Add sleepable support for classic tracepoint
> > programs") had already moved perf_call_bpf_enter() in front of every
> > hlist_empty() check. linux-7.1.y does not have 57918341dd19, so the
> > new early return skips perf_call_bpf_enter() whenever the current CPU
> > has no perf event for the tracepoint, even though a BPF program is
> > attached (valid_prog_array is true).
> >
> > perf_syscall_exit() has no such block, so exit programs still run on
> > every CPU.
> >
> > I checked perf_syscall_enter() in the published trees:
> >
> >   mainline, v6.19, v7.0, v7.1               OK
> >   linux-7.1.y v7.1.1 .. v7.1.5              OK
> >   linux-7.1.y v7.1.6 .. head (v7.1.13)      broken
> >   linux-7.0.y, 6.19.y, 6.18.y, 6.12.y, 6.6.y   OK (no backport there)
> >
> > Reproducer
> > ----------
> >
> > The attached tp_cpu_repro.c (no libbpf, no clang) loads two tracepoint
> > programs that each increment a per-CPU counter. It attaches them to
> > syscalls/sys_enter_execve and syscalls/sys_exit_execve with
> > perf_event_open(pid=3D-1, cpu=3D<C>), runs 50 execve() of /bin/true pin=
ned
> > to each CPU and prints both counters per CPU.
> >
> >   $ cc -O2 -Wall -o tp_cpu_repro tp_cpu_repro.c
> >   $ sudo ./tp_cpu_repro 0 50
> >   kernel 7.1.13+parrot7-amd64, 24 CPUs, perf event opened on cpu 0, 50
> > execve per CPU
> >   cpu      enter     exit
> >   0           50       50
> >   1            0       50   <-- enter missed
> >   2            0       50   <-- enter missed
> >   [... same for CPUs 3-22 ...]
> >   23           0       50   <-- enter missed
> >   BUG: enter program missed execs on 23 of 24 CPUs
> >
> > With the perf event on CPU 7 instead, the enter program runs on CPU 7
> > only. CPU 0 also counts in my run, because another tool on that host
> > holds a perf event on the same tracepoint on CPU 0.
> >
> > Opening one more perf event on sys_enter_execve, with no BPF program,
> > on CPU 5 (EXTRA_CPU=3D5) makes the enter program run on CPU 5 as well:
> >
> >   $ sudo EXTRA_CPU=3D5 ./tp_cpu_repro 7 50
> >   cpu      enter     exit
> >   0           50       50
> >   5           50       50
> >   7           50       50
> >   (0 on every other CPU)
> >
> > The expected result, and what I would expect from v7.1.5, is
> > enter =3D=3D exit =3D=3D 50 on every CPU. Note: I have not booted v7.1.=
5
> > myself. That comes from reading the source of each tag.
> >
> > Impact
> > ------
> >
> > Inspektor Gadget records exec arguments at sys_enter_execve to detect
> > new containers through its fanotify container hook. On affected kernels
> > that only works when the runtime's "runc create" happens to run on
> > CPU 0, so most new containers go undetected, and nothing reports the
> > loss. Every tool that keeps state from a syscall enter tracepoint (exec
> > and open tracers, for example) loses events from the other CPUs the
> > same way.
> >
> > Possible fixes
> > --------------
> >
> > Either drop the early return from the mayfault block in 7.1.y, keeping
> > the existing "if (!valid_prog_array && hlist_empty(head))" check after
> > it, or backport 57918341dd19 before be94a3a77e7e, as in mainline.
> >
> > Thanks,
> > Matthias Bertschy
>

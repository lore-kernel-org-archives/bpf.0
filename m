Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796734713;
	b=i96Wl9hol1G4WpiZoERfJJtHluYO58gQgGmhLZ9NW7WUakteUzAWu6WCMVxmpi3ZxANZ
	 QqSCPynjJ4GATemxLvGprEV61d5ovloNUb+LHhDHdX+MoaicxtZZzhcQgnEwLXEP5CD/8
	 6Tg+9ba+9s0Lh0dn7x47J+j5TLApRgBNaxSEfwZW6IVHfG9DQdl1Ak1JHqppiTIAioe6M
	 eKtBQ0lCpjazYpSDkYAI+P4/t3DO0CUNuElae9RAHgaFKapvLw/0cxiLrS1Xc2zSrDQTg
	 2Mq6ChOvw+3rvSfg3XvXIbMBsRst4u92hT7y3UUL6CaqhdDWRA4r9ynUXjjtzpxJ0vA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734713;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=0pCxTjNrkZqF5j+PmtzQVqQYKCfiARB2Ha2HEimSFfE=;
	b=ajYqL7EkaULvtvesMcp/CT4sDikDiuEGnc/sjXxPqwuL+27z5t+hi+ZSPlVYk+u9A4kR
	 LACz/49IQfJhsIzwN5VInM+eHW1xqxJK7cmOYcMQ3/jDfjGwsUFY0yFKuK119KRsOYKiN
	 eYdyH0FnEAu3TfUa8c86WRTjboB3pu0nn9pQuFGjLS/VBdJzkOWu7VuwLkICPtVGCMNOA
	 C+fuaKRYe7m3PRTl1PBmeC0i7tYIMjR5JShdclzv64Xhrjd1M/eYzr/6gP5VndsW2wE+a
	 kz+mCoVls6HIdeE1DiqE3XLJuakPuZjGngoh0BJEKS1UFcceFhJjiANfx3GNPqdAo5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q38ZpGna;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.49
Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com [209.85.167.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF778606A32F
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 12:58:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF778606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q38ZpGna
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c39f43238fso1279973e87.3
        for <bpf@vger.kernel.org>; Tue, 08 Dec 2026 04:58:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796734711; cv=none;
        d=google.com; s=arc-20260327;
        b=sJZqJlAp93YSHmWYwJOpN/GzsovQ60pe3PahGy/U+zvALCXZUlhZ6QTn+HF3T82ZCR
         SPgNH3YlaJwmLKMKdZMOhdiKY/7c0or0aA8mEzjk2gwxSGSPMBkxYBXQtjoBKQjazvJ8
         xELj6HNINOEF9vgxit9ZDxYvre6wJN8y/AoTGwNa6HWPYxw1/H3sBT+zrenLogdMtS2z
         jbpVOSwoCDBAl6pZSx0/bT5bARY/e8r2EEBjFa+E1sLNFSIGCjbtUvUD7rLzm9Q0L75e
         NjrOiG4aP/rmQlreBoB8Ni4D1QzkyTmZmDr3YgtW1a1wHTdljzKHb6z+ChRNp/L73TGz
         g98Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=0pCxTjNrkZqF5j+PmtzQVqQYKCfiARB2Ha2HEimSFfE=;
        fh=UVNkPCuBvqEd3rUpcZhpH3xAo9HBIOYcRleBfUExw6Q=;
        b=HyGEBz8qO4eoeqnOMA6XsS5FwINk6h22GZkkY76GJJ6W3h8HK+K6dIcqrXhRQh/avv
         Q73OzJNu/3K2hi15cWw7sCpUHRlz3YOZ5DUlH4k8zDhfvKXLhUkVWPh3BlRy/qTvOgKU
         9Tn1LPxsOMPFiwfeMpMKv/H+eOYMaPA67lRJ3/A2ehdsCC7qwBtNQSiC9yZNv+R6kjVg
         4D/HItCf5Z1vQUNelnXlIWi0+XGmwRImlFiENbLpX6fWfTxRra2Pn6KJR8Mtdf8UMIdQ
         6nAfAXUphCu+lXFZsePEpIrrI+c2a2r3zRpt96ZAKEIx9Mc+w+nUTcwFaXTad+qK+//T
         VNvA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796734711; x=1797339511; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0pCxTjNrkZqF5j+PmtzQVqQYKCfiARB2Ha2HEimSFfE=;
        b=Q38ZpGnaKdUYiGUt7A7Pk+is3K+lTc0Z8r8jlyKWQ+Umbzf7gpS3WVfYS1yxaWyskW
         mmYqPVdKGPK2AV19WwJtvtCiMOW3Nt3AFzcGNj8sHq31JOKBUI5tK6cvDzN7nDH/K4QL
         O9ZTIiHcmhEMSpjHiv3EY5vnYFaUZrOfAc8A8Jmas0dOX0vFMy0oNs9pYnurvbw9Zg15
         pi9UAdRs9Jm78vJzeGCmmi4Sdw0vnIuYmhhCj/jf5OcskBEm9unRXHwer+q6u1V0RLH9
         fW9Y/8t9QhNUTrL9Cb2RKfv2Ri3PhZO0R+cNE21l9QxIi2flNaK9twbhTdw9gJx0kq2m
         iopA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796734711; x=1797339511;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0pCxTjNrkZqF5j+PmtzQVqQYKCfiARB2Ha2HEimSFfE=;
        b=PL7We3bhwSG8Gb+utiGHaiPEuFznn4CDE6ajd7WsdD4reW1EY9r+mGeI4Iy7Gh4hxZ
         YpoisYVwsi1vlMl2pO0tXpIZGWB/iiayBC6/la0ZWjdNlt6g+jepsOnSwGp2mfAi8Gjb
         Ynk9NM6GmPhv3V2bD3w9nOilvjwdSmQ9cPHgwx862YFkHz2hec6KEnLcTzBUYXyqWIvv
         GBlT9ZvHh6cx7Omvjy2nfj0PKyOZXG+h5jeaC4WyyAC732cM48+dpW1NfsQE+19Es/FT
         aDN4yjjP6MNEG900GrgYY8+FFMbC9mgX8K0RtMmJEMXqq6W1M74zS7M1qmGDKwRzpRuq
         tn4A==
X-Forwarded-Encrypted: i=1; AL+hErHymx0Qxgp7nTQuKLdTr2SEvM0bhjwLvQ/GJ7eJc2dTVqJvalY/W+7DpvL4dxEGZEzg1DA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJTTI+kK8oz6OJHTGWuIqBqKBan1TqKLF5U3FT4BQ+oOLkvr3a
	VqqdJQ6kj+o+1nf8GlIb7xBfrxh8CZpvMKnDXBZVcPelswVbc9tvI/szskyKBbGbSyDVYNTcqkl
	YvAiZrhdGKakffG0yu0EYUphOX0m/DgB44U1OmLI=
X-Gm-Gg: AZFdTZcV7MFYl3BuTov6UV5Ijm/sgh4eN/3akebhBqVfUZvvjA05L7EaPn0MonzGtPk
	+lQMScFu9x2M2JRpLAbx8ELVtTMgewkbIe1fUJGQyI6orVInvrJeTJNJjuPBpVWIWA7qb9iPPNI
	4XEU7XHv0cJMyMWV6xPNJ6KG8KHz0j27spjFpyyfWH4y93fhzDaVUcsdV2CRBojqTvftmIvbsmf
	IfTV/afkIvB90G92o7Ak1jw/1OsJFtduM5maiTSbMXHDx29Z2DNkfSz8nDD9Kx8KQFdJAIJBQ91
	YXAtlAd3ImaSgT77mYabCMJ65hW7U+hqFmVBQbAlMNuhaUwtcT3sqMV2kOH5AwaTDqNNXDr90zR
	FlzGp6blW9X52UdHwhOck2HugYj1issaH/R5z4thfr7ZzFwRZdmjgF6h/JQINn5advKtKDn47TJ
	v0H26IEGszxH08qBTFBYamxIN4rzXb6eqAcZ4NxH2S537ksXAi
X-Received: by 2002:a05:6512:4024:b0:5c3:9bc4:366e with SMTP id
 2adb3069b0e04-5c39bc43a66mr1686601e87.65.1796734710957; Tue, 08 Dec 2026
 04:58:30 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Matthias Bertschy <matthias.bertschy@gmail.com>
Date: Tue, 8 Dec 2026 13:58:20 +0100
X-Gm-Features: Aa3M54pnmwH7quUVlPdYzPciH5E-hIye1R_QHZc6QL26CwgPh4cmRg6NrmOeq2w
Message-ID: <CAJr6hDSfRsU7vT3qyO-EzWLQAiFTet6VTrAJDY8F2E8Ur4dkww@mail.gmail.com>
Subject: [REGRESSION] 7.1.y: BPF programs on syscall enter tracepoints only
 run on CPUs with a perf event
To: stable@vger.kernel.org
Cc: Steven Rostedt <rostedt@goodmis.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Mykyta Yatsenko <yatsenko@meta.com>, linux-trace-kernel@vger.kernel.org, bpf@vger.kernel.org, 
	regressions@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hi,

Since v7.1.6, a BPF program attached to a syscall enter tracepoint
(PERF_TYPE_TRACEPOINT + PERF_EVENT_IOC_SET_BPF) no longer runs for
syscalls on CPUs where that tracepoint has no perf event, when the
syscall's enter event reads user memory (execve, openat, ...).

Tools that attach through perf_event_open(pid=-1, cpu=0), as
cilium/ebpf does for every tracepoint, now see these syscalls only on
CPU 0. The exit tracepoints are not affected.

#regzbot introduced: be94a3a77e7e

Cause
-----

The 7.1.y backport of 2c2b322acdcc ("tracing: perf: Fix stale head for
perf syscall tracing"), be94a3a77e7e, added this to perf_syscall_enter(),
inside the "if (mayfault)" block:

/* The above may have caused a migration */
head = this_cpu_ptr(sys_data->enter_event->perf_events);
if (hlist_empty(head))
return;

In mainline the same check comes after the BPF program has run:
57918341dd19 ("bpf: Add sleepable support for classic tracepoint
programs") had already moved perf_call_bpf_enter() in front of every
hlist_empty() check. linux-7.1.y does not have 57918341dd19, so the
new early return skips perf_call_bpf_enter() whenever the current CPU
has no perf event for the tracepoint, even though a BPF program is
attached (valid_prog_array is true).

perf_syscall_exit() has no such block, so exit programs still run on
every CPU.

I checked perf_syscall_enter() in the published trees:

  mainline, v6.19, v7.0, v7.1               OK
  linux-7.1.y v7.1.1 .. v7.1.5              OK
  linux-7.1.y v7.1.6 .. head (v7.1.13)      broken
  linux-7.0.y, 6.19.y, 6.18.y, 6.12.y, 6.6.y   OK (no backport there)

Reproducer
----------

The attached tp_cpu_repro.c (no libbpf, no clang) loads two tracepoint
programs that each increment a per-CPU counter. It attaches them to
syscalls/sys_enter_execve and syscalls/sys_exit_execve with
perf_event_open(pid=-1, cpu=<C>), runs 50 execve() of /bin/true pinned
to each CPU and prints both counters per CPU.

  $ cc -O2 -Wall -o tp_cpu_repro tp_cpu_repro.c
  $ sudo ./tp_cpu_repro 0 50
  kernel 7.1.13+parrot7-amd64, 24 CPUs, perf event opened on cpu 0, 50
execve per CPU
  cpu      enter     exit
  0           50       50
  1            0       50   <-- enter missed
  2            0       50   <-- enter missed
  [... same for CPUs 3-22 ...]
  23           0       50   <-- enter missed
  BUG: enter program missed execs on 23 of 24 CPUs

With the perf event on CPU 7 instead, the enter program runs on CPU 7
only. CPU 0 also counts in my run, because another tool on that host
holds a perf event on the same tracepoint on CPU 0.

Opening one more perf event on sys_enter_execve, with no BPF program,
on CPU 5 (EXTRA_CPU=5) makes the enter program run on CPU 5 as well:

  $ sudo EXTRA_CPU=5 ./tp_cpu_repro 7 50
  cpu      enter     exit
  0           50       50
  5           50       50
  7           50       50
  (0 on every other CPU)

The expected result, and what I would expect from v7.1.5, is
enter == exit == 50 on every CPU. Note: I have not booted v7.1.5
myself. That comes from reading the source of each tag.

Impact
------

Inspektor Gadget records exec arguments at sys_enter_execve to detect
new containers through its fanotify container hook. On affected kernels
that only works when the runtime's "runc create" happens to run on
CPU 0, so most new containers go undetected, and nothing reports the
loss. Every tool that keeps state from a syscall enter tracepoint (exec
and open tracers, for example) loses events from the other CPUs the
same way.

Possible fixes
--------------

Either drop the early return from the mayfault block in 7.1.y, keeping
the existing "if (!valid_prog_array && hlist_empty(head))" check after
it, or backport 57918341dd19 before be94a3a77e7e, as in mainline.

Thanks,
Matthias Bertschy

Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796380701;
	b=XQebPkcRKLSAqqMdEhpRqSZJwvHCz2HlH8nW+7x4pv1gGzec0OnspQzP8AlMJUsDmujZ
	 UApRwRP9bS+bebIB8sNzzMb/n9DU9d8XSlH0lFA2MXQr3RUKtLyHWFZ0SjUnHBrYbYztj
	 eSSjjZsSP/vY+Tuf7o7/qTFqb2/AdkwnIfvjCP45dVI88Y6M2Sj5A8+DORRV47ofxWxL4
	 zALSd19hRM3modN4uKgtV+xekvejs6WjXd4Yoqsc1Rjv+iy4uhBJQkaKnTkUgWiiJjZgF
	 KcDktxbxnxAQyuYr1UiOsMC/wLbwj1BFul1w7lBGrMMgy6+PhNfymWe93N7bwBgKrdQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380701;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ZTj4wI2rjOQW7Y0wTla9TKkFajtWrUMAB+6shnKyQbI=;
	b=3WwhJAKmll4xLU2s9ZduM+hojP6Pk0pnNfG/a3IPeQAA/Eq3tQqkAmvia0B8dFQyiB6v
	 WndeqCduRzbF98Ltdx9R2q/c5vIbKj1z3uKuXaPQL62Wgv17ogKe23+utFCVIdoo4XqYu
	 r20xlQzdNta0AYjeYMyFRf9dutx+OZxORzRKj506ebSXcysmpgtnfD33z9Vrva4HZ//Vu
	 avbiBV4J7CBaVrnfrOF0IKMu2yOhuvdX/N8WO9MGiWk+Rqdp2W3HbhTMfg/fd4pZ1oxYD
	 Ca8OW0SlFrNLeJcMuP+Nr+YneQe4HXAZvROhu5EUEzIIWa+Ccq+ezlG/8Z3d8RTtlqQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zVf1Cp8Y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 972B6606A333
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 10:38:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 972B6606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zVf1Cp8Y
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b58cdb9088so390584a91.0
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 02:38:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796380701; cv=none;
        d=google.com; s=arc-20260327;
        b=Zj3SgIbLKaHkiViGvWAnhM0+PccWcS2Z2HKm4QD+nNlEe0foYg61SiJQ0EKbuKUDqP
         poOSZiwTll3jvNRDWBxsr+K9HjTatpUEUcz0NnFxP7wbaMWIDC7wszWE2nUzYkAl0UEE
         Vw7Fr5aqoxSWmPuo5WhXhS5v+56CZZS6fyGjKuJi3+iOp7MB9Fk7D0oghCE1PshCJnEO
         8+21HRa0OjHzlqIc4MDCuzEnAg+yUBPdtpX7WrlqTSuN5INysLtK1jIv6YFQuuTNq+qM
         Pxph/Y8iMkhKSQatrMBn7s6xGKryB6vhbPcLT0awJwJtfzKJOYuWOJ3hsrD72+Rzc6IB
         TcGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ZTj4wI2rjOQW7Y0wTla9TKkFajtWrUMAB+6shnKyQbI=;
        fh=O+yPmmpobaH0TrA07mSdCtibuC6Qbblt1xTHLXxhU1Y=;
        b=CfalAOsSbpVP4VzRPeSmunhIwOcm1NSeeHyrP4valbQowtWVAMMFPlBnw5uq0kSyiT
         uTpN2uilDm9UhxyeEXpOBoUfgxTmeTzMlBikAm5FR2jNSlZtV7SwWV/O5WdJVZsDQWBo
         wi3vWh5c+LpFyzZpEec9cl/nu/OeBVSchmtKn5m18YrCunaRhIWmFzFfoosJ1WIC973X
         YzYlOBzHUH6JpRi3nU9JsbZsc1va6zI/+LMly15seKSpl7Teq8FmHhGowTfIdThL6Kpp
         tJgrZDpXAHXzWSL/uz/ACgdm6pwSaWTdqxbJqKJ5MkSGwhCU6PV6Z6HrWcN93dpD2Isg
         35OA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796380701; x=1796985501; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZTj4wI2rjOQW7Y0wTla9TKkFajtWrUMAB+6shnKyQbI=;
        b=zVf1Cp8YYe1zjb0lV6c+S9XUtJHubityfKeqmb9Ekxt6vTP3STtXaHC0kf7V40nC0o
         Uqvsd7hFPDmSwaXrvelFZWfoUCe/SYEssdWNYBX3UXRORII2Yvx4zjPh+Z7sfk6kNdnZ
         2cZyIVoX5PSAT7M8zr7p0PFxidXx/Ne+x6q2quiV2LWZ1/OeYTNK0rm7OfFOouSMG2Vx
         NMZG1WfmeoPyHwpzjJ+v8NpkOP+BHgS4Th84QPiPQPIF3tKs7uPD3GU7O5/acyus9nZD
         2twAKLZnOKk3FkhyMH3jEnflP2tabObX68YqUiPR6XaazC5FpSFyqwOqNhTMDYWSCYGQ
         l/+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380701; x=1796985501;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZTj4wI2rjOQW7Y0wTla9TKkFajtWrUMAB+6shnKyQbI=;
        b=JSX0c+Fv3Exuq+/KOr3nJln6QQpPaBKxjT8fiCKbcSvm+8VHdNwuQ83hOx1btgU2P3
         LxmrC+ynwC35Wt57RfY7+2gLIpoiEmPcisqCT8UA1b95eCq5ABAAlxJS0OSsMsps2H+9
         cOkSGnNJmAyXtX6DzJ7lNttRUgZ57IiqgikYzp/Q+q2mF+qj+W7//qOPbr/y3tkTNrZX
         FbmYh6LLZHl/cyh0hmF/L751Rv7yIC8GK5IByL6RfemoV60acEhTmICJX0WOWeGsV4jE
         Teo6AfVV1eXS0zRMNqz/YwyQHlGQic7FS69OU6K2CNl5MeniNKv5cQPbJNTJlj83kSi9
         jCDw==
X-Forwarded-Encrypted: i=1; AL+hErFZJ3KZbbbKc1Z3mmuy5hSd9K4OsUM5v+U0TK2MTs5WdaNOCZTfPokbXiMoy248uvnvSyg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8yhISwk5OqGk0uiOEuyg9Dwoq2483Bq+h/kQkmFJkxhEl71su3
	X4N5j4+WeUoCoZ5HIDYNcSpCXcxmfLFWfKW+UrkVIQNgyIaECQc1bK36L+fzApmw6o6qHKzhNFU
	UkLLEuiAHg6HhB22Rbjz4FKfesfuCOhg=
X-Gm-Gg: AZFdTZczWqB5yaAtU4/H7sPzZgw5/P/8RMTRtQ+btPkE4xnTkGdLLEVkMl/6UaToL+c
	Kb6j23HS5Er33TjYDBrC1M6UnVj8X05LOG+cHgKSMLGxFy+ImM+TOhFkU3bspCXDGGDiBLCp3Hr
	ON9NdksSZ88A6Rsp5CvUHz2OcxH+HmcZmgZPykHgNdqC/oDQil2rBnD3Wa6cXAxkoL1QK74Xs8I
	gmTnyda6PLIR0uWTqGqf/d/uKEE8H6cV3b8l13ulrKItbFfDH3eYtaN6MgWUS7bk1SiORHxrHpD
	3Lt5xigQt8cddridBHOSno1isYb07w4ajpJIAGtAHUmuHKQZ4kOkYw28OY7bZR4Yd+XlTR+qxaO
	RyWdq5sEOmm1cKuX1F6Y5WvsoQJe4YDJ9+RkPuPIraFn1sRkc9lYz0anm5W5A5Heip6w=
X-Received: by 2002:a17:90b:17cd:b0:3ac:ea3b:f28b with SMTP id
 98e67ed59e1d1-3b5e0622a29mr1264450a91.24.1796380700655; Fri, 04 Dec 2026
 02:38:20 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204-veth-napi-rt-v1-1-02b900f75067@gmail.com> <20261204092007.CKM9zFQP@linutronix.de>
In-Reply-To: <20261204092007.CKM9zFQP@linutronix.de>
From: Florent Carli <fcarli@gmail.com>
Date: Fri, 4 Dec 2026 11:38:09 +0100
X-Gm-Features: Aa3M54oPSJAEBxUuONxlHcsfqF8J9SCcOQCjByIl3TzbW1RjDVQNrRfnuMFhvjk
Message-ID: <CAJuRqcAyCDyxi3ijhPvpJQth85BnEzD7PWRcnOtV5FRcxp3L1A@mail.gmail.com>
Subject: Re: [PATCH net] veth: disable preemption between the NAPI mark and
 its wake-up
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Jesper Dangaard Brouer <hawk@kernel.org>, John Fastabend <john.fastabend@gmail.com>, 
	Stanislav Fomichev <sdf@fomichev.me>, netdev@vger.kernel.org, linux-rt-devel@lists.linux.dev, 
	bpf@vger.kernel.org, Toshiaki Makita <toshiaki.makita1@gmail.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

> Right but if you schedule NAPI at low priority in a BH disabled section,
> then the NAPI callback is invoked once BH is enabled again. So there is
> no gain.

Agreed for non-threaded NAPI: the poll then runs in the low priority
task at local_bh_enable(), and the patch changes nothing there. It
matters with threaded NAPI, where __napi_schedule() only wakes the NAPI
thread. On PREEMPT_RT, threaded NAPI is how the receive path gets a
priority and a CPU of its own; without it, the poll runs at the
priority of whichever task scheduled it, which is your point. The
backlog follows the same logic on PREEMPT_RT, where its NAPI always
runs in the backlog_napi threads. I will state this scope in the
commit message.

> I *think* if you have critical sender in your environment then it should
> not run at low priority.
[...]
> I would argue that you shouldn't have a nice-19 task sending packets.

The nice 19 sender is in the reproducer on purpose: it stands for the
traffic we cannot control. Our critical sender runs SCHED_FIFO, but the
same host also runs ordinary tasks, and any of them can send ARP, ND or
MLD frames that reach the reader's veth. No configuration can make all
of them RT.

On PREEMPT_RT, these ordinary tasks also carry frames that are not
theirs. Without PREEMPT_RT_NEEDS_BH_LOCK, a task that leaves its
outermost BH section runs the pending softirqs of its CPU. In our setup
the frames reach the reader's veth from a veth without NAPI, so they go
through the per-CPU backlog, and whichever task runs NET_RX next on
that CPU forwards them and calls veth_xmit() on the reader's veth. With
ftrace histograms we counted a SCHED_OTHER thread of the publishing
process, which sends nothing on that link, doing about 200 such calls
per reader in two hours. The set of tasks that call veth_xmit() on a
given veth follows from who runs the softirq on each CPU, and the
application cannot keep it to RT tasks.

To show the inversion without the widened window of the reproducer, I
ran it on the unmodified net tree (90ae4042bd9f) and on the same tree
with this patch only, same config, both guests at once on separate
host cores. The FIFO 10 task on the nice 19 sender's CPU ran bursts of
1, 4 and 10 ms, 15 min each. Worst delay of the SCHED_FIFO periodic
stream, and in brackets the episodes of 0.5 ms or more:

  FIFO 10 bursts       unpatched          patched
  1 ms every 1.2 ms    1.6 ms (14)        0.28 ms (0)
  4 ms every 5 ms      3.9 ms (1)         1.1 ms (1)
  10 ms every 12 ms    9.8 ms (4)         1.0 ms (4)

Without the patch, the worst delay follows the length of the bursts of
a task that has nothing to do with networking: the FIFO 50 stream
waits for the FIFO 10 task, through the nice 19 sender that holds the
wake-up. With the patch, it stays within the noise of the guests,
which reached 1.5 ms (patched) and 4.7 ms (unpatched) in a first phase
without any load. On the system described in the notes (Debian 7.3.4
PREEMPT_RT, no test change), the patch took the reader from 6 late
(3 over 3 ms) and 2 lost frames in 30 min to none in 60 min.

> With real hardware, the traffic is usually split into high and low
> priority. For that NICs provide queues and you can configure them.

veth has queues as well, and steering the periodic frames to an rx
queue of their own would keep the ordinary traffic away from that
queue's NAPI. Its producers would still be the tasks that happen to
carry these frames, as above. Our setup also has event frames, just as
critical, that RT threads send from housekeeping CPUs: there, any
ordinary task that leaves a BH section can carry them to veth_xmit().
On a real NIC, the NAPI of an rx queue is scheduled by that queue's
interrupt, from hardirq or from its RT irq thread. On veth, every
sender schedules the peer's NAPI at its own priority, and nothing
boosts the one that set NAPI_STATE_SCHED.

Without PREEMPT_RT the patch changes nothing, since BH disabled already
implies preemption disabled. With PREEMPT_RT the non-preemptible
section covers napi_schedule_prep() and the wakeup of the NAPI thread.
For v2 I would use preempt_disable_nested(), as
Documentation/core-api/real-time/differences.rst suggests for code that
relies on BH disabling preemption; it is a no-op without PREEMPT_RT.
Would a v2 with the commit message limited to the threaded NAPI case
work for you?

Thanks,
Florent

On Fri, Dec 4, 2026 at 10:20=E2=80=AFAM Sebastian Andrzej Siewior
<bigeasy@linutronix.de> wrote:
>
> On 2026-12-04 08:51:52 [+0100], Florent Carli via B4 Relay wrote:
> > From: Florent Carli <fcarli@gmail.com>
> >
> > On PREEMPT_RT the callers of __veth_xdp_flush() are preemptible: the
> > BH-disabled sections of the transmit path do not disable preemption
> > there. A producer can be preempted after napi_schedule_prep() has
> > marked the peer's NAPI as scheduled, before __napi_schedule() wakes it
> > up. Every later producer then sees rx_notify_masked or
> > NAPI_STATE_SCHED set, queues its packet in the ptr_ring and returns,
> > and the NAPI sleeps until the preempted producer runs again. No lock is
> > held across that window, so priority inheritance cannot shorten it.
>
> Right but if you schedule NAPI at low priority in a BH disabled section,
> then the NAPI callback is invoked once BH is enabled again. So there is
> no gain.
>
> > A low priority sender can thus hold the packets of every higher
> > priority sender of the same veth for as long as it stays preempted. We
> > hit this with IEC 61850 sampled values delivered through a veth whose
> > peer runs threaded NAPI, to a real-time reader on an isolated CPU: a
> > nice 19 sender was preempted for 4.33 ms between the two calls, the
> > peer's NAPI thread was not woken during that time, then was woken 4 us
> > after the sender ran again and polled 23 packets at once.
>
> I *think* if you have critical sender in your environment then it should
> not run at low priority.
> =E2=80=A6
> > Reproducer, in a PREEMPT_RT guest of this tree (4 vCPUs, each on its
> > own host CPU): a veth pair, the peer with GRO on and threaded NAPI,
> > its thread SCHED_FIFO 50 on CPU 2; a SCHED_FIFO 50 task sends a
>
> so this needed, threaded NAPI. Otherwise the NAPI task would remain in
> your context and you gain nothing. With this change you push it to
> another thread.
>
> > timestamped packet every 250 us from CPU 1; a nice 19 task sends
> > 100k packets/s on the same veth from CPU 3, where a SCHED_FIFO 10 task
> > runs 1 ms out of every 1.2 ms; a SCHED_FIFO 60 packet socket reader on
> > the peer measures the delay of each periodic packet, 480000 per run.
> > To make the race frequent, the test kernels also delay 50 us between
> > napi_schedule_prep() and __napi_schedule() (not part of this patch):
>
> You have low priority sender and high prio sender and when the low
> priority one owns NAPI and the high priority one stuffs packets into
> queue without processing.
> I would argue that you shouldn't have a nice-19 task sending packets.
>
> With real hardware, the traffic is usually split into high and low
> priority. For that NICs provide queues and you can configure them.
>
> This is something I would expect one to do.
>
> Sebastian

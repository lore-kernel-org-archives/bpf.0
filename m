Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796458864;
	b=E12L7DOmKTaY5ujmlvJ+IhHQAS1uf+MyBeqkxm9j1+Bf0klwF+0NyY4gyrd/88XTWWe7
	 dwh16JnO3254CUEFXm+/BzhQKujalVVOTlgs7jP5nJj6l+lYJ5907wysmWD79A10UWPae
	 Dii7soWc1J6TZf+YzORvKE52qNZ3/4Arf0opwYI/FsfxMe6H0AH8O7OlPWcuMUKIHiROW
	 VV0d4BWwDlwRXvZbvTYrudGoDMj81ozRCIpVaf85rguU4Xupknb39ofDh7EXe+jgBLahx
	 m2TFtn5mN4Aa/qH3HqkYb0tkpScwpVZj+dr+BImexOTdwGPS6nxKqeAk2YJYzHtOYSQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796458864;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=tB43qPt2PNLCWZ8nQ/AEC74e3hw7X3opo5mK/OcGvr8=;
	b=Aw/cfy2Uz4JSN/d9c2GjU/7MK9UQtR3cAkOBIfi8ltYkn8+2iWo/kZ90feOFl8EMjHCD
	 CZpBOrAXAp5H3e5TY65idJfc6639r6jhrkvYpH1a6Fz8QOW0VM31NhGQ/wGy6nVJVWx2l
	 mV1PAh8UTCpXrMS2w6m6O7CltOM/Ee4t0M7bi4JgxtD1JL8tQBtNE1fDcQw4O67ZM9t/l
	 8VyWC76K5rIjbdQJwHgLbM2S9bjlmtQckc0In0yd0HCZVUAIOzfkn2AQnGvaWCr5/7ucw
	 C7HtCKUA6tv1vLqdeGwFqPTyfaeWn9P6SaGQmjbLUz4RNUOVMXC7ORAu9Jt2ZKJ5lfw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="XoL/nsBd";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B0CE606A33B
	for <bpf@vger.kernel.org>; Sat,  5 Dec 2026 08:21:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B0CE606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XoL/nsBd
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8a05b210703so900793b3a.0
        for <bpf@vger.kernel.org>; Sat, 05 Dec 2026 00:21:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796458864; cv=none;
        d=google.com; s=arc-20260327;
        b=l8+9U1VJTk3aB/kyHkHF5M0Z7axV7tvu4pHiRbymBU7R7+KXT9t7YQyAJ15Wqe3sv7
         E4Pl/kXY2Vkh5AmAFI9rk28KYXj3MXd2VtoOnsDXTrrTWhYj3R+1xtZgyuWofcuvmiz6
         yrQuumA+VsT1/niOE5jCmb9GfNvEHaohxm8Pvj+ecv3kAm11ITm/ZxpAwZqNnW4NGSCC
         0E4ef8cF35LPuEnnnPXF7IgmkftXy69PNcFKv5aAPBoA0lJT1pBsXQs/jGuY2LY1bnwn
         gtZB5jtyCC9rtIL+fD+5H6fjBvfbs+sa9MehE0UJIDCyMTyR00M0mzxK3mjpg7D/x95L
         8UgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=tB43qPt2PNLCWZ8nQ/AEC74e3hw7X3opo5mK/OcGvr8=;
        fh=oMOjCOZV5VhcfyS5NP1vjLPI4niY1MNMQ/Wq+xIk12k=;
        b=NeigwZ35PMKcWYTRzz0wEtQO+juETsmvi+V3JPvxJf7AYkc9C9nCAGFMnLcD+qgkWp
         yzw5tebReavvQge63/t6Po6RTe5m5s8OjHOI//g3wvTgmMrvTVpSKGQYV0UWEAQ/BiJ0
         A7LJKcyfXYTn0J9w4NGQEN50Ig8VLalNrH4kOfu8byD0ScAFWWQ779j8c0wmZI9hsAUB
         ybjWgbKa3oxBWEiWIHe6FvLtZdBAn71awbwPt9F4Up0lN33y9Bk1Z/dyFODj7Y42Fw5u
         vnWR3btNxyoDX8EZOZ8IdB+sNip2sar+sxI6cR16eEkMWl4IafSH9+8CgSJDpzfnKXbv
         sjlA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796458864; x=1797063664; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tB43qPt2PNLCWZ8nQ/AEC74e3hw7X3opo5mK/OcGvr8=;
        b=XoL/nsBdLA4qgAtVBsbthkrl2EiCMWi1nQ1YhclXm0vXaJ8tmTXYePCbcLS7MMUwj2
         Fwhu4Ulxn5Cgi871CeSpFOFjnEl8jf3escepR9820DNmy9QhGRBkzoev7+Sh9HowdQua
         3VtXUgwA1p3gJ+OLqinmjkb8xQ0/2YNNNQFIprKuWIHyRTtpWOloNxMBej+JvpPa1qWU
         53phhvq8NWddG0itHliagYvmSe4OjBBYv6CWuwkYySI5M9sBvWU8r8toNBm+my0wfT4b
         G4sdsqqHygBf4vMfblL73FgrtZeNMaWV/O3ygOT3kT9GtOvFEmIDvjqyBxjQ9QWzIj0c
         kMng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796458864; x=1797063664;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tB43qPt2PNLCWZ8nQ/AEC74e3hw7X3opo5mK/OcGvr8=;
        b=jmKR2XYi+Y4ZPlimKnshZXpWAPjndgxgba1KGiao5hdRQhCNNpb4PMnr6vYi0b3DOD
         wiIRj3jCZCXPhZxS4fv+EDa2iYVP7fw/qnnKT0bXI/msgMUbBemNQaArX3EsWlWpdPNj
         vB0DSU/Dy2plSBHf0Rxz9+BkT2zLC5clokdO0uADZqX64FM0eedYclsZLV/NiGrg1VwD
         6JSYsK9ujX+ooCw+pySRndABgx3j1bfplVRnBrr3TgKbUuCDcQxiWOIveugu1qNNsIrq
         VAZ+PjkG3Yds46Zvj0tnQMOvRDaes3E+UA7EQ0reGa7grSFikr2fqa9YS97ecZQr0UBI
         FfWA==
X-Forwarded-Encrypted: i=1; AL+hErHnT/MIfcTuUliOjHNF1BnwwolqVrCoImit2/nZCvBpFjQyPV0NZKjwrSmApgI4mTzyvfw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGS5qx/BqponoxtMt1hMPvU7Wm1079Lq3QrJ7iDzxUqqpOqzFZg
	xkl6t+U88+fifik8m7X9/Yt3BFJBidxIevDaRkpwG21NiiWcrIVeLuJagHuVzJMldeXgPmtRDpA
	fFGT8lNe3KjcN6EJT9hpFlN2QPRDcrBA=
X-Gm-Gg: AZFdTZcWEqvHKdPaggBm8sKeFc2s72gr9szq0hy0bR7aWB1EW117626DCSyo4Le/TfV
	zH3uv6CLcU0ppOx+cgxLBh3V25fW/A4Ryfi+wCcnxieVx0Cv6mU+xPghgpT4Tw2gdTgqDhodj29
	MN8+bNmmuWLL++/jLrbMP9437OMEitv6wvy+oxRWvjNvbnKWxwsT1giQbs0p+fqRVxof60SXoQe
	51H9jp3hqC3tp1gxiBp0VgM7vYUZ2NHP4XY3f7PLnNiK3ruXz6QvMrkGoQWXySrjZF16ykwxyKo
	LvIQpfFjZDef9lqwYTUz4YPk9q4lHehgwHXq/TGf7h12iWQbFRIVsphYvxZpzlyxibPl4F6hpEi
	lVUe0NhAQPk9f21zybF5yKjFsbR3xd8JG047pbDcs7hXz2h3FPSJ5AemO7HreoelIqYI=
X-Received: by 2002:a17:90b:524a:b0:3b5:35eb:5e89 with SMTP id
 98e67ed59e1d1-3b5e06481cbmr4192766a91.37.1796458863758; Sat, 05 Dec 2026
 00:21:03 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204-veth-napi-rt-v1-1-02b900f75067@gmail.com> <179645816504.3146.9790849691773053454@kernel.org>
In-Reply-To: <179645816504.3146.9790849691773053454@kernel.org>
From: Florent Carli <fcarli@gmail.com>
Date: Sat, 5 Dec 2026 09:20:51 +0100
X-Gm-Features: Aa3M54q9dRYHJ7WEzJcQD7BDfoeESQ3xL5FB94kV4XLZpXznskU3pSlKKsv4VvI
Message-ID: <CAJuRqcDmAWpp9Xjy3RXh6oZJX5LqwOGwfwoJ5XO_o-TPt+U0ZA@mail.gmail.com>
Subject: Re: [PATCH net] veth: disable preemption between the NAPI mark and
 its wake-up
To: netdev-bot+sashiko@kernel.org
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, bigeasy@linutronix.de, 
	clrkwllms@kernel.org, rostedt@goodmis.org, ast@kernel.org, 
	daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com, 
	sdf@fomichev.me, netdev@vger.kernel.org, linux-rt-devel@lists.linux.dev, 
	bpf@vger.kernel.org, toshiaki.makita1@gmail.com, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> - [High] With non-threaded NAPI on PREEMPT_RT, the veth fix does not
>   remove the priority inversion the commit message describes.

Right. Without threaded NAPI, __napi_schedule() only queues the NAPI on
the producer's CPU, and the poll runs when that producer reaches
local_bh_enable(). A preemption anywhere in that BH section holds the
packets of the other producers, before or after __napi_schedule(). The
patch only helps with threaded NAPI, where __napi_schedule() wakes the
NAPI thread. Sebastian made the same point.

> The veth_poll() hunk seems to have the same problem.

Agreed. Without threaded NAPI, the re-scheduled NAPI is served by the
task that runs the poll; with threaded NAPI, the thread re-schedules
itself. I will drop that hunk.

> Could the comment on veth_napi_schedule() and
> the commit message be limited to that case? Or does the non-threaded
> case need a different approach, such as covering the whole BH-disabled
> section, or requiring threaded NAPI on PREEMPT_RT?

v2 will limit the comment and the commit message to threaded NAPI.
Covering the whole H-disabled section would make the transmit path and
the poll non-preemptible, which PREEMPT_RT is designed to avoid. On
PREEMPT_RT, any NAPI that is not threaded runs in the softirq of the
task that scheduled it, at that task's priority; threaded NAPI is the
way out, as the backlog already does on PREEMPT_RT. Requiring it for
veth would change behaviour and belongs in net-next, outside this fix.

Sebastian, unless you see a reason to hold it, I will send v2 with
these changes on Monday.

pw-bot: cr

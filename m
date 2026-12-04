Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399507;
	b=Spuk2RkFxpsmVXgB6dpa7IpyOm+0z3Cm6aRcSW1Q4l0KU062yogQU5KlHxbhfl48An+y
	 YNv1C0uN+QTaVJtJfxk1iixOVBVLs6mlhFtIO5V0HIQhp9PjldwXLGQZVNNNZmX8Pnwf0
	 Ed3wLeXP+qZADFaXmTHHOnWdMORAfwJJ26J/hlHxnxqF6A7d4tUKNbefzIMWH8JnEswGv
	 UbFZrsVG0f0bop/eT+Jp4UW/Mnl5dmEbLYnXEdSCqUwGqEQMXMp4wls5Mg3PHAidOCYZa
	 4PzNSpGZec3Nl0bBI4FWTq8Xi6b0Jgl5dcxxK/xACJ4ENaNtvo6m9ZizT55peYP4GOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399507;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sXUOA0qyB1Zo7PYKrgfh77cbqCaXZz2488xGtyAxRbw=;
	b=LHnIEMEyauc1WFE5JhKnIkHS8uLNLYoVu/uXpRnMEMHRaHJfv17mhWyhxP+W+YCPJ7AW
	 SNPQSxh6OfFMuLNATqcb8EhRqeZpEpBpO4Al/QEXUPekuzf5clNCrJKbRwZ/wukuCwcKb
	 7ftnCPYqt8fDMhtuNw7S0eGIECkyOwuJPbi9jUtN7DFQrTD+GPwN7o01InBGaWif+PghU
	 Jt0mTjRgNxQylLUds8ApIf2Sh+izN1GnD70TyJ18az11m9NmLWeTchNiyq0cUNqIhBTh/
	 0NGn800Y874gzM7p0CiukcBZhjjKKmHPlhIyL9Al2M+dKcJXW7rdsoo06s7uueFGtmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="x/mB8Is0";
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71C81606A322
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 15:51:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71C81606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x/mB8Is0
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-49d05d51553so7905545e9.2
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 07:51:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796399506; x=1797004306; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sXUOA0qyB1Zo7PYKrgfh77cbqCaXZz2488xGtyAxRbw=;
        b=x/mB8Is0Qhtu4sbsIrM3hOw0Dva2EjAmraTcuEdrsmsrzI9T92l8ynTfFm3dApxJDK
         WBOhhrwtY3+IvA9xdPjRHWzNSMVLEN+qG5E343d4eGXTW3qHcl8gzkbjTo64bfZDPfuh
         RD4+/3zwIxf1C4SEEZk7hoIgGGYGhU4LJ2YDIl9EeLArjcYhXw/9VUJGtDph2OZFpJng
         loENhblFOpHTd6Uf+6S9OGAL4KmJgNQ6AZh9DlhzvZ/xSq97TrrBXs0NFy6KdbnMxuV0
         ak+tX8qfo6fP923CLQdBxA9zjxEfZz9ZdtoIqNwegiXOHxffQHg3JwlufEgdSxdpbrF8
         v9qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796399506; x=1797004306;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sXUOA0qyB1Zo7PYKrgfh77cbqCaXZz2488xGtyAxRbw=;
        b=A8UtMpAq40GsidFfkwoM1cM1rhN2JP2zGKH0yRq5vK33gAuJnu6JiZuAYRRcc4r0bB
         KKWUK8UtXz/S8p9lLwPKOLMlpLs9tRPlthPVrSU6rXC8Ai/o3typbTCvull1oYbL4q7E
         lyDjKXszo177HM+vDBbGvRFCrNTWf8hmxPUwQWV54OW3ytUudausYyIFYQAisyAypqCA
         nOOYP8apbenFpjUfB6p1YZb4OzOMeitBRZm9b/GiQKgOeAacRO+9sZ/90z2Oq4gW39UK
         548fstYVmAujg5LYoNVjU42blIcZC8NepqWpjtZGF4fJHclA3yGoZ0RE+G592KL1kQnj
         cEhA==
X-Forwarded-Encrypted: i=1; AL+hErElZ8J5UJCWVfxvmVFPHhoyp/O2c61u5QYOKsP7jVywpEGrZLWJkwsY9yLZ6dlrRWcGDO8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Vsg9E7n77yRdunhbIoTRJPHfEHUSBt6BBpXFL86nWK7UigfY/
	6Q1+DVwSZxXNJKoReMrjHYHugJ5948DUB6n8WzrL9JeL7ejY8yImVfjMZ3/8CQ==
X-Gm-Gg: AZFdTZf6AqJnbk7lpXS89LFP+zQnCHRxpqw2HowC/srbnkmFsX7lA2gTfIGey2KysTO
	SSeQI5irHVM2kRFFflNGRW5hf8OQJxpJXKkhbbjyTIwqU1Ac21VINTNhUFCryLytumCUL9oREQB
	OwQ6yhDKevR2jRaVCRU95GLVSZqJIvUUR8P34FuZhRF9yExmpYI/Z5nbWcksFWcjGm91IT6Rjcg
	4n5tGm6PYiYmve2RAqnNb/6PqHo4WH2l9nNBdCpEwJsUOLs4ff5kIPF1Dh4L/KYvHUoT/pFWmYw
	h3i4MWD/bLfVlnJigEO5+Db5Z0xd3lCJUeoMZJgRPnylHx/aRWIxiVsVMoLVBtqkPiic5IUtKfi
	bZebGujbhYJgD8GHrxjhQ/6E2uZZ5vVzu5LZXprDqzmJJdJkOrEqO4BmpuU/1FqBa43lTp+wUN1
	SkGlgy+ZKNEdIYFAdjAEOsSFUCKdfMd/BGJH/NilA6543RBGDh5926OCpLkJQc85k59RwmahqcZ
	3vVOdJsNDCIFNPth1QoiEibs0VbSKhrm/tekW06ocLGDDXPTJHSrh7BElXNWPHCPPMzDIf2m9xE
	jCyx85jMID7whijRzyVLvYLGYK/8oAzP4214MFHlr/dqCeSajaauES6fUAZKJCqC66YjqxJtfrM
	E
X-Received: by 2002:a05:600c:1d0d:b0:4bb:5c97:f4b1 with SMTP id 5b1f17b1804b1-4bbeb8e0cb7mr52511615e9.24.1796399505833;
        Fri, 04 Dec 2026 07:51:45 -0800 (PST)
Received: from andreayoga.wind3.hub ([31.189.39.21])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbeb6fb7casm39406875e9.4.2026.12.04.07.51.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:51:45 -0800 (PST)
From: Andrea Parri <parri.andrea@gmail.com>
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	bpf@vger.kernel.org
Subject: Re: [PATCH 0/2] tracepoint: Fix stale probe data in system call tracepoints
Date: Fri,  4 Dec 2026 16:51:29 +0100
Message-ID: <20261204155131.24670-1-parri.andrea@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <e9de6675-b1b6-438d-81ca-d4310380f80a@efficios.com>
References: <20261204153452.17096-1-parri.andrea@gmail.com> <e9de6675-b1b6-438d-81ca-d4310380f80a@efficios.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Fri, Dec 04, 2026 at 10:41:13AM -0500, Mathieu Desnoyers wrote:
> Why not just fix tp_rcu_cond_sync() to handle the rcu tasks trace
> sychronization which seems to be missing ?

That was my first version: tp_rcu_get_state() also took a polled
snapshot of rcu_tasks_trace_srcu_struct for faultable tracepoints, and
tp_rcu_cond_sync() waited for it if it had not elapsed yet.  It closes
the race, but the wait runs under tracepoints_mutex, and the read-side
sections of the system call tracepoints are not bounded: their probes
can fault in user memory, and sleepable BPF programs can attach there
too.  How long a fault takes is up to whoever backs the memory, a
userfaultfd handler for example.

With a sys_enter_write probe parked in a userfaultfd fault, I disabled
that event and then attached a BPF raw tracepoint to sched_switch.  The
attach blocked until the fault was resolved (it was still blocked after
3 s, on v7.4-rc4):

  __synchronize_srcu+0x92/0xd0
  tracepoint_add_func+0x2b5/0x480
  tracepoint_probe_register_prio_may_exist+0x6d/0xa0
  bpf_raw_tp_link_attach+0x1c2/0x2a0

The snapshots are shared by all tracepoints, so the wait also hits
registrations on unrelated tracepoints such as sched_switch.  Keeping
the Tasks Trace snapshot per tracepoint would avoid that, but a
sys_enter or sys_exit registration could still sleep on the fault with
tracepoints_mutex held, and every other probe registration and
unregistration would queue behind it.

Keeping the iterator for faultable tracepoints removes the need for
that wait, at the cost of an indirect call while the tracepoint has a
single probe.

Thanks,
Andrea

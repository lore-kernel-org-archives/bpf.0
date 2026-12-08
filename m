Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796757332;
	b=efmdTcfgfGWKlx/Mr5Jbop/gk70Y1mPCQJmo8/aT0mBgy8TO6PR4NEanEaDyRJcPJ8xt
	 epkihmqdTiizQNMyY1PuebPY7/g/ehGoUVkZmswboa6gyIQ3aIv2oxSBayQyFkqFm5A+0
	 5HJdIBVeu8AV2Y3AmdiGfoE00MNpdoUXAtpW5PCzg6/2Gi91L90amTMgOLLROkTM1P8MQ
	 pjYnyMvGZaMCP/3pSD26WT0X15rAnp1BTGSa3P8l8tArTu7iXQqzOTJkPFjnAV0/3no7c
	 +b22mR1X10/06V1NQ71/ZOqTP3nGMr+cWnFGZ3aXDQH5W/8nyNbRWrehZqFrSWdJO5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796757332;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rANsrkLggElzLhLgJSgtQgO1pgcPrugvqRWce5WOu4s=;
	b=KbnWK7Mwoftfb+zwC1++b0aLPDWMCWyXcJUeRCwZG3AEyVp9F6uXgLOr14YQepYlSqik
	 qbH0pmMteAqRVSGA/zfLQBkSq6LUhVJK3cIlyJT2/vrjUm1gslRaNnBBZKpn9bA87peFT
	 AddBdINvs6usJ68l7BUKTEUYBPjVQMhrIkGirTnkUf90+LOV1U6FhOarx6z+RNlpgpHO6
	 fqNcnyYBreU9IqzDImArfTT7etoltINq3R5HSrOlZfUKSL31kGODk1NeTq7cBxjL4aJje
	 1AlNCGpQS+Yn6xr0gU0hvkV//EVqLKangnLyCRLAZJpIpe8ttPNmfKqIlZg1h/z5OxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=diaxdDoH;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1794A606A330
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 19:15:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1794A606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=diaxdDoH
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c5235be7be9so7931666b.2
        for <bpf@vger.kernel.org>; Tue, 08 Dec 2026 11:15:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796757330; x=1797362130; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rANsrkLggElzLhLgJSgtQgO1pgcPrugvqRWce5WOu4s=;
        b=diaxdDoHbv882/6Oy4pnGgKcheGmWYALesmYVV3vSpyfwiXig1BIU8ydkNYa/MepWM
         XMuqHSHHfNVwLYby7vwfZ87PGwwWIj4mDJnVwvEf1XKcqpH7cAe7nhlVDO5klWFbcCWd
         2WM066hT7YqKBgUZj7/MAq3waBIzie6gKr9Kc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796757330; x=1797362130;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rANsrkLggElzLhLgJSgtQgO1pgcPrugvqRWce5WOu4s=;
        b=KkT+1BbND3LAa7RDJ0FW9IQTaBpVLShPjYkFeaokPV5BErsc/iZL4HsOiIJOGjvAax
         dqgSpPwSBSqFvxgYFrEu1GBaKXNyAJrxboZWNcgFLKvfdEID/VHM7evrcCEsEPeztDsF
         fvnBvkV60sDCCwNCHJpjR5YgO8aLcjBwREKFqSstvR9wFhn69ZPo9TwZ1ZNk6dyNSwbK
         RQxH6bvmeckq03fRhDYITENdOzhRXv1/0Jg/HAz+0YBPAhwJ4IQDW+KNigt0p/h8/kxa
         P8p/qQrlguGQijb4FrphgdXf2OsqRTx/NXalhId0qNsC14WSyhXd6GcF82kQmcmUKYZA
         3RUQ==
X-Forwarded-Encrypted: i=1; AL+hErExbAnDm93QpqdYNmo97W6dkbFpuct3/VItF9FotFYBerG7pEwdy51EQhaWPmEIvrIMrv8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Z6CINr0cbAWeXQUk0kJKYJhRRaDmt0mx0BA9X0eDZ9hbrSZiM
	NfVOWRVAttKgVV0MZ7l+IudXljqtee4ljd8vrus5PQNPBAVfPme4+IjPYMpyIO6HiqsgUJQlrZG
	IIeIg2bLM
X-Gm-Gg: AZFdTZcBWOMb7eK63Jxo1dHLJULpEnKbYweGdu7uqguLrFql9ZzXsHEEkIEhWzLwH3n
	+IoSHDnTvlMTNRaIkRoIiLY6reyUN8evoZy1zanoZtoMbAHrprKxbBfH9mPpCoGSREfAuZhPMWj
	qYA5MCUL9kIw8iHxm51KIokpiQNODzMlUb7ya+lPQHQE3iIMlm5PegSaWAx22k4TOKAp7O74sjB
	9ljD9GD8/Qc/ibtdMc48hrh+pyo0QGEpE4bXa+Znn6Zruux1bi0mtjamff4uD8+K6gt4qlsZ4fb
	tb6hFgPznME/oic9LQtur2HWcdGQP/ZiZq3U75hymvMSN2RdOZ1qknxqE2+sSZLPSTMX14mS8/P
	/KloWUFU/ul545b8LApqbrakPMy6Qoh7VxhivOwycmscvxTPMZeoEr3SgnT/w14wLk6uBSSPIAi
	pxkplFhmtxWlsJlkyOiy8b6KblKQkTmDXPKT8h6HmDFsYZ++Qs9CUkYdx/h8vH3TOJ9o646Pfv3
	zuH9TcKTfNXNSxcoODlMSx2YtiANmGFdRhHFhc3zVCdscmaRqFekFM9bBAxDIy1+chp83/Y7i9c
	Ne6lIY2DjLEkxKVzdXTfYsRLvBEC64jXpkPhS639OR7p9zyV1VoMk2vXvIpmU+d4pKdu
X-Received: by 2002:a17:907:cd0e:b0:c55:7046:e095 with SMTP id a640c23a62f3a-c5595e4633fmr48465666b.2.1796757330415;
        Tue, 08 Dec 2026 11:15:30 -0800 (PST)
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com. [209.85.128.43])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bc7c13sm4828166b.20.2026.12.08.11.15.28
        for <bpf@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 11:15:29 -0800 (PST)
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso687735e9.3
        for <bpf@vger.kernel.org>; Tue, 08 Dec 2026 11:15:28 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEYlT2y/0hVmrALVTI1nM8YPYBaehmYqoc9Wjlv2Yk5ugL3T631wzPLl55z5P574qQOqjA=@vger.kernel.org
X-Received: by 2002:a05:600c:8b86:b0:4bb:6f45:2a6d with SMTP id
 5b1f17b1804b1-4bc0ed21f62mr6881605e9.12.1796757327878; Tue, 08 Dec 2026
 11:15:27 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207195925.14861-1-mason@kernel.org> <20261207195925.14861-6-mason@kernel.org>
In-Reply-To: <20261207195925.14861-6-mason@kernel.org>
From: Doug Anderson <dianders@chromium.org>
Date: Tue, 8 Dec 2026 11:15:16 -0800
X-Gmail-Original-Message-ID: <CAD=FV=WBc-moJsiVAm+gZc1x=7h6mOFXzubUQWyN0bPPdy0ikg@mail.gmail.com>
X-Gm-Features: Aa3M54pe8reOvyrWVCpy3lxst42xmKwka_8ls6trvcPe36vqO0RwKhoKwj1cTow
Message-ID: <CAD=FV=WBc-moJsiVAm+gZc1x=7h6mOFXzubUQWyN0bPPdy0ikg@mail.gmail.com>
Subject: Re: [PATCH v3 5/7] kdb: don't read the parent of a reaped task
To: Chris Mason <mason@kernel.org>
Cc: brauner@kernel.org, oleg@redhat.com, ast@kernel.org, daniel@iogearbox.net, 
	andrii@kernel.org, bpf@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Felix Kuehling <Felix.Kuehling@amd.com>, amd-gfx@lists.freedesktop.org, 
	akpm@linux-foundation.org, peterz@infradead.org, mingo@redhat.com, 
	kees@kernel.org, tj@kernel.org, bsingharora@gmail.com, eddyz87@gmail.com, 
	memxor@gmail.com, yonghong.song@linux.dev, martin.lau@linux.dev, 
	song@kernel.org, jolsa@kernel.org, emil@etsalapatis.com, 
	ihor.solodrai@linux.dev, jason.wessel@windriver.com, danielt@kernel.org, 
	kgdb-bugreport@lists.sourceforge.net, sched-ext@lists.linux.dev, 
	linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Mon, Dec 7, 2026 at 1:47=E2=80=AFPM Chris Mason <mason@kernel.org> wrote=
:
>
> kdb's ps and bt commands cause a use-after-free if a CPU is still
> running a task that has been reaped.
>
> A task that nobody waits for reaps itself in exit_notify(), and runs on
> for a while. If its parent exits during that time, the task doesn't get
> a new one. kdb_ps1() then reads the PID of a freed parent.
>
> The fix used here is to skip the parent of a task that has been reaped.
>
> Fixes: 5d5314d6795f ("kdb: core for kgdb back end (1 of 2)")
> Signed-off-by: Chris Mason <mason@kernel.org>
> ---
>  kernel/debug/kdb/kdb_main.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)

Reviewed-by: Douglas Anderson <dianders@chromium.org>

My local AI run pointed out two nits, both of which look valid but non-bloc=
king:

1. **`__rcu` dereference on `p->parent` (`kernel/debug/kdb/kdb_main.c:2200`=
):**
   `task_struct->parent` is `__rcu`-annotated
(`include/linux/sched.h:1100`). Directly reading `p->parent->pid` is a
pre-existing sparse noderef warning, and if another CPU is still
running (either via `nokgdbroundup` / `kgdb_do_roundup =3D=3D 0` or after
a roundup timeout at `kernel/debug/debug_core.c:718-719`), an unmarked
load can race with `forget_original_parent()` or
`__ptrace_link()`/`__ptrace_unlink()`. Since `kgdb_cpu_enter()`
already holds `rcu_read_lock()` across the session
(`kernel/debug/debug_core.c:592`), using
`rcu_dereference(p->parent)->pid` (matching `sched_show_task()` in
`kernel/sched/core.c:8221-8222`) would fix the sparse warning and
ensure `READ_ONCE()` + address dependency ordering. Not strictly
blocking since the plain dereference is pre-existing and CPUs are
normally halted in kdb.

2. **Header include (very minor):** `kdb_main.c` gets `pid_alive()`
transitively via `<linux/ptrace.h>` -> `<linux/sched/signal.h>` ->
`<linux/pid.h>` (same as its existing `find_task_by_pid_ns()` call),
so it compiles unconditionally across configs; explicitly including
`<linux/pid.h>` is optional hygiene.

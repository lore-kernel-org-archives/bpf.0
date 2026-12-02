Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796232559;
	b=GwcZNUmVvd6qGKHdMi8IgsEK7ZV5ATcVImm6P1GtaLf1MR+6YppWvWyB02wsYcIdPODC
	 RtZjVel2gNSKhfsChAi/ZBgsHuzuqn3vGJFfSJjQ7JDEpYxwcEe5ll/kuQrnUz6gr8Ox2
	 bSA7Cv7bVSQqTSCtcSW1PShCDf1t5o0APjOVcGNrwCRfqUaVptNfYJoBTzGMiLRf5ub4D
	 D2ytpIsO6X082OhxEui0Lp446NasqCFCrKnAurTcIN5b9x3IC22QV/EfQmNtkTO8s2vWh
	 TXQpNLDFxpvX1LpXKRTAZ4YsPxYH0bii2boPm7TTyIALYRbxoe3zk4ktYrqJeZWUjPw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796232559;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=lyio50k5/lQ0BMBOrsyU/5zv5pUgQX9/MIwkBN7u+5k=;
	b=Ww4KmwM5R9V9zA6OaJiIPqicKba2GW9ZVhL5kK6ei7CJLyuCRMrtI9m/X+am+KahX0BW
	 iFpX4YuyPcLcWLKu7EJHgW4WQxSnFu5zAEwv8+xjdrLly/sPrFMq/J1ycBYTroBEc0ISG
	 u2jGeYXDx1QC8FBb71u8+J7l97MG4gcihl47YQJyoLjHkMdsXcPcmAQ5VYXu1/ebjuXC7
	 TrNlG//iJuGF8Q2THzPOu58ZrgKM7xpXCO+em/G+cbfi1imNrbqqX5djMC+Su7x2Oxl2b
	 exBdnpy+kdt6iDOnQ5AJamZz+sMp26DKDLCdl1p+mD7d5IbpS6HJtazux+ZoX8Dl2KQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0GpbUUtS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 547CD606A336
	for <bpf@vger.kernel.org>; Wed,  2 Dec 2026 17:29:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 547CD606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0GpbUUtS
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-48dee593f18so12764241f8f.3
        for <bpf@vger.kernel.org>; Wed, 02 Dec 2026 09:29:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796232558; cv=none;
        d=google.com; s=arc-20260327;
        b=PYr983oF2XhKbgRpDuF6x0lXubtkFV44PafauT75CP+OnC3Px8f93t1a5g6RoduZMd
         LF171LFeHPx3zkrrencnsYAuRSXsDag5aRhhwXSF50IBHrePVFOg9mNYNhDLRUEVf5Yg
         CfojGB2NupNRFlE77wfs4pX76zarMzfU1muEOk5squHf6a3+62K9k/cc444tR+HhdAlZ
         nIJRmnzgloYdFEdIKTrpXXfj1+WX+N0pOanR4r0WgC4ZkaN32iS0x287W5vw1hpXSuPj
         J6/DglY61Hlt70dk0ZgZNv4j2ulmTbKFUZnPBYqLGSz9iB3VsT0LOgyeXKslDdE/slWm
         3gkA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=lyio50k5/lQ0BMBOrsyU/5zv5pUgQX9/MIwkBN7u+5k=;
        fh=pSRpxGeUpJl7SkC8j5H6cC2gdVsIuVvzwatyGj41kAY=;
        b=Xjv+9sKvbUPD1XdPR/nMv70zrMawThMO7/n6DCEIP+5o04k7To5VvxJM79dFcFWH6/
         X1ZGc4ibpdo0ew5oJgvqHnT0YAWbBaGVvYdiZO0WUjQ4f3NWWQSSRvCPWK2HGWIhOL4C
         tIySSX8YSgXNpuBlBbkYNeeztsIqu1qmMxDI1ZH1s51Fs5EIKWCtS9vHth0CLyrpw/dX
         sKIxSd0y9l/lyJAIOfbMZxCy74m6UAlptPcN7KFxZF4iqBb5GYegrH4Rd8ZEoqZBYtUS
         THRzRSUyNesDcUmEnmz8NJCDST51oIj2NkLRsaVjVhIZiqkSxQ1AbFdln4LlrMWD/TC8
         jNfg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796232558; x=1796837358; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lyio50k5/lQ0BMBOrsyU/5zv5pUgQX9/MIwkBN7u+5k=;
        b=0GpbUUtS0apjQGDSPBYrHzrhIC2J6OH3QLJx0wBg8eSGitmeC0qF4nDyedXedxRoA3
         0RylEyJXLsd053OOuM/rXVEg5Sgdud9xf5A+qysDp+yj4icX/63u280VoGUG4FU/5U3b
         ixD5scNlOQfj3ZFGv0jtyyCx96UVvggD8lnxlCoyOIBnQh+U+FXTv9ohBVwtNldsALxJ
         GUn1bMVgIA6asBthAevVs6IFIgBGZjAdYSzW82mOKTkJmyAV0zIcN0p+SAunn7Wlz/Ef
         icHnf/PMLanLrTEqmZO1lJLloL+zXWncL4CJs3ItME5wIjffHFZNnMko24j3DCSZcqZX
         enAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796232558; x=1796837358;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lyio50k5/lQ0BMBOrsyU/5zv5pUgQX9/MIwkBN7u+5k=;
        b=OOjFpFexFTVhoEYOnzB/jcBg2HbXOu083HHtgnsKM/baLkNkcN20Apa90B5rrjhX+l
         dZ30OJ5kNOq7fAHasPPrgaYaOaYGZvVUybTrOWyW0M6/w+4CFiXfGdFRqvrC9OWWvT/D
         gv8OAfLgK7ECJBSABntC8dg4poceilNZl/Ho5L7GcecIOvT4moQWQVuuTZ1plCQ5UWRW
         7n4BEFv137zSP9AvU3W1KNKgqweBFbTV+lYxL9kVU4oizExUlOztJzPBjSkiXcCIKAvp
         yis/8UgTwLsInnsa6CGaAxa/bL24SP8Ueub2lOm+jeZbQjVUb7ysPNrHKFTSbP7rlUdt
         9SrQ==
X-Forwarded-Encrypted: i=1; AL+hErH+tK0at4gL32Doxno9UtJ1RLh65f1xzjTRF1iHWB2z1BEkzlMdcZqxYLb3SwdpAu5KhgU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8PVT89wuvWGfmIIld4/mWDQLgFwbvAaS5Zzu9W8mchR5w7vjlT
	ERAU6lwqhjM4J0nXtUqOwi12xIp1ZejZ5veeJ6q3v1VJOjv2aWngtx15/VuQtujCiwF+E1WgyXK
	BYuZZmjJBqPiYk0yz03vQgc5TL3QN0s8=
X-Gm-Gg: AZFdTZfPWIn+45NQXH0bpduUJR9lbZkLnz1GqNlScevw/9/AOyHKN8avq+feIV5xNST
	pB5eS9sHioD+hx25KHskb/x4gvIRbslKRI+NoPdJHhNkyZcw2elT/bU85uDGVpzJqCXcyxt0vfY
	K4QaMQLztpo0XDVD19NTiLCVqSdbmRomXLl6JzMp8T2f0JfswpFEpNKo1TOEA8i1B7Zhq6jfdra
	d9EcLujzUKdGpwISPNgL1DuglZPj+041fx1X3fYZpcBsqgsEkCaK9srUp4m0XaYIgjGjTMgZ0hN
	hgf0adWmad0Gp+yb3kiaiQho5xqc8tXGjsdtk8GxwqCA8zgYuJMf7/6KZvt8+5v1JVhIPLNgWUS
	vDGnRCsOQe7T2IMUmowfeaGF6dqBXbIMNBTdk7CjBbd7ru31R3EHDD93/wJXnoPHnKwA4MpnUjF
	N97h++LZGYALNHEcNHmxDEHOSHvqvqFvQ3PQ==
X-Received: by 2002:a05:600c:1911:b0:4a1:7c56:d4e2 with SMTP id
 5b1f17b1804b1-4bb8880cf84mr829346725e9.16.1796232557457; Wed, 02 Dec 2026
 09:29:17 -0800 (PST)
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
 <DN3X5OIRXSWR.2Y70DWFMPDXQF@gmail.com>
In-Reply-To: <DN3X5OIRXSWR.2Y70DWFMPDXQF@gmail.com>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Wed, 2 Dec 2026 10:29:06 -0700
X-Gm-Features: Aa3M54oB36u53Vz_MV6p8bT9gcNgoqx3tSSGcMf65Y73pPWsb-z62ZlOR4E_Q4k
Message-ID: <CAEf4Bza2on4t-L8KnbK0hr5HjRgTJOZxnBY-roD+DMWJHzxOyw@mail.gmail.com>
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

On Tue, Nov 24, 2026 at 7:00=E2=80=AFPM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Tue, Nov 24, 2026 at 01:47 PM Andrii Nakryiko <andrii.nakryiko@gmail.c=
om> wrote:
> >> +       for (ctx =3D old_ctx; ctx; ctx =3D ctx->saved_run_ctx) {
> >
> > do you mind checking if unlikely() around ctx improves performance?
>
> Mike,
> pls try it on respin.
>
> > So basically to opt out from this behavior BPF program would need to
> > stop using any per-CPU maps and just implement its own poor man's
> > per-CPU storage?
>
> poor mans's per-cpu with bpf_get_smp_processor_id() shouldn't work
> as an opt-out. See section 6.
>
> > And even using SEC(".percpu") would still be detected
> > as per-CPU usage, right?
>
> This one is pretty much brand new, so there is no data to make
> a decision. I can see arguments both ways.
>
> > Should we give a way to opt-out of this protection explicitly while
> > still using per-CPU maps?
>
> After looking at the data, I think we shouldn't allow it.
>
> An opt-out is for a prog that protects its per-cpu data on its own.
> In the v1 thread your example was stack_trace_scratch in wprof.
> It doesn't work. wprof is broken today, without this series.
> An event gets args or a stack of another task. wprof 8dd41e18 on
> bpf-next, corrupt events / all events:
>
>   -U                             what's wrong  lazy      full
>   -----------------------------  ------------  --------  ---------
>   u:func (arg:0, arg:1:str)      args          1928/16M  9111/17M
>   u:func (..., stack)            stack         683/15M   3419/15M
>   raw_tp:sys_enter (arg:id) and  args          3491/48M  16673/44M
>   tp:syscalls:sys_enter_openat
>
> utrace_scratch has no protection.

now it is with the work I mention below

> stack_trace_cur handles nesting, but not preemption:
>
>   task A                task B                task C
>   idx 0, st_cnt =3D 1
>   preempted
>                         idx 1, st_cnt =3D 2
>                         preempted
>   put, st_cnt =3D 1
>                                               idx 1    <- slot of B
>

Took a bit longer with holidays and travel to finalize and polish, but
I've switched this to the bitset-based approach, see
https://github.com/anakryiko/wprof/pull/170/ if you are curious.

The was one bit of interesting "regression" in terms of verification
complexity (from [1]):

  slot =3D (old & 1) ? scratch_slot_get_slow(mask, old, depth) : zero;
  if (slot < 0)
    return NULL;

  hdr =3D bpf_map_lookup_elem(map, &slot);

If I change "zero" above to actual "0", it causes 3x more verification
instructions (which for the task switch handler gets me over 1mln),
because verifier starts tracking zero const value as special branch
everywhere, with eliding NULL check after map lookup, etc. zero global
var mitigates that.

If you get a chance, ask your AI to check if there are still holes in
that logic, thanks!

  [1] https://github.com/anakryiko/wprof/pull/170/changes#diff-8b068f1af394=
25e57cf43ea5f26b4dd320f0ccd1e93990c13cdb9513cfa986b3R592

> With -S offcpu task C is wprof_task_switch. Then the utrace event has
> a record of kind ST_OFFCPU.
> uprobes have no protection. That's what an opt-out gives to raw_tp, tp
> and fentry progs:
>
>   -U, lazy                 today     preempt off  opt-out
>   -----------------------  --------  -----------  --------
>   raw_tp only, args        0         0            2849/45M
>   raw_tp only, stack       0         0            4081/27M
>   raw_tp and tp, args      3491/48M  0            3166/54M
>
> The series doesn't touch uprobes, so wprof needs its own fix for them.
> The default mode of wprof, without -U, is fine.
>

[...]

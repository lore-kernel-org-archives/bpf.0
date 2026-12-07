Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796668626;
	b=HRbCtscjtVmjiaS98lGPFhMMoYM7CHTid7Nc4tDfj0kqNDUQbK2hrWJmqcwHK6VybVi9
	 aT+sYok9OaK3/muv0Psfx+omZpg3PQ+C337QXEZAMqJD+FUVRkr7EQn2PA5wTiBlWSBNB
	 un1lzqqYKqMff0f04GjmHj6VV60nUMwCWn+eH3HBGsZvTfsDj/7c0gCB8+Me8BSDfU083
	 Q09Jm+Yn6bYNyGx0fOTn6q2O1WI0Ynj4UpZwRxWD0hEh6/m4bERtb0UuMGvfNpOTCWh6q
	 97ukqe3risKpRTRJJM/8WK98cK/uK4G/pJCM5wYIWD7ceCkSrn83fVxykXLEioT3Wcg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668626;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=GiSy/vZExnZnluY5WZOAZn23bEulpPdVpjV2K8jYqPY=;
	b=J9hfdApaigFEjv07z2pnpEmB86jUQbSoOr4tpUekAAq4HQatYU58jH3mg4+9csnUAnzG
	 D97vnuDoXuQOOjMjgVJ2GSqIYS+t4PpDi8xFpMdu8ySDTKgWhskKkRjHASuHpS2ryoJyC
	 9R+Sa1vnJG53UFxyu04B8LQDd8QlEQKH1gx5DH4Dwqi4r6UCcNGHO9D/FqhnfSJP5HWOR
	 PpH6o6ryns2TzrtiMNY7RilqGbAR4XaOM+eUgHtPyVOtNMtzo9GafJZ+l6E3ninxgzyKj
	 37AfUicITxp0nagyjh7OD62iRiYPGtbYg1S3tE6NXRk4QMpgKdKoEIwqHMMYi6aKD+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="p7/GXqPZ";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56AAB606A333
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 18:37:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56AAB606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=p7/GXqPZ
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso3055221f8f.3
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 10:37:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796668625; cv=none;
        d=google.com; s=arc-20260327;
        b=hlAA1djQqUu4KVljo5y2oRlWA+kUYxzawHft9BTpYsdR8f9gej9pOHu85ebdbPsn9i
         r4LyXFWko0HGBJK1H7XmI/pTYIdnuxJ5cg7X7AXFyKLwhgxzFteosXdSBVq/h7x0//mD
         /SNGGA9r+t2SFxXdVaKvm4AJIrc75BsxvqEPMrflisWYbmuLISCYL/RNFmPdKKbFcyp8
         OQhkNf98rgXia0iOXMkCNRkoptyFgcG+mo3Ro/P4VM2QFZC9Wq4JmUohGZ4Vi62O7rlU
         G60VQ2Vooi7xzFMn/gwRMez2C7JX/opyg6kHkbJffftYwRyJleijGbZXA3zyS6tbmgeg
         4lEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=GiSy/vZExnZnluY5WZOAZn23bEulpPdVpjV2K8jYqPY=;
        fh=AMxC/XDsrTA7gg4mcOVgLqWk7IENHjAjMRt+cUw4zO4=;
        b=AWu4QojGCA4L1UDfe8FxWGGbxFRaGEIAYrBM4amSIWUtpKoD1Hi1RGI2IXlK3uKKip
         PQ6WmEEBl0CFN1+/1194XkSuqKLDzvge8EIIxh3okudBH2TqiMALyRIDkVd3VfjEM9y6
         JdUlhIoOy1Jt16Mpqpvz1tsd0RsYHeGyz+SAYUZ3aRegE1I9S2cDSSLitHea8KCOei46
         t8vE0FFU234tYDbhmF3CAGSPIEINnigJ+n8Ln0D0uAmVQTsAg3VxnXy1EcZ6aAeBCEaM
         EcX7VuRF1wT5/x9I4GKtBnMvXBCxfWnD2keT+N5dlYinhI5ayNC3g9wFq/PCrm4gVKZC
         nIxA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796668625; x=1797273425; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GiSy/vZExnZnluY5WZOAZn23bEulpPdVpjV2K8jYqPY=;
        b=p7/GXqPZdIvvle41gmRUVuIXTAN/TwWrRfVVqpYLLPIIqQxjhemqbLCO8GyqVKCeDY
         ieoa6BD1FjIjDInzwhvZnzSyef94e3ZsSu6vu8ni3Ff18cLqUPe2rd4Lb59cCtNcUPXr
         EfgHBwEMMMM5+KZoedxf0AwQ/YnT6NPKZ1vqgKTabMgMJjmP8ekcwepD2bQ7xDWV5q57
         6Ew6YXYtvXQJG0imo7pD2eXQ1oETTGgaB99qztFA/Hf4yFYwbdKry2Eh7ERu0zslgPVs
         7km0nU3/yE6jwyEmc1dPPVdjWObdEaGeOCWzMzc/Y8lwZodFuzgYO42zbUWTWNKKTDH4
         uSnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796668625; x=1797273425;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GiSy/vZExnZnluY5WZOAZn23bEulpPdVpjV2K8jYqPY=;
        b=mlqkTJK9MZDnDup22lbEUQMtiVTdw6P/7izcsugauEZNCEvy22NwtEEKnSkzHjpZbA
         Cg46n8P7u+nc7ShULaruS9pKXCsZiKvx0zaye27XjpBLPhK0ChNA35oVo/bwzwmHGXkE
         ahF6Dcc/Nbh2NYszQcYRPxW0iu09iGeO8RjTINaMiFSXip8giiXkIdWKB99uopl0zfjt
         7ylE6n59msBG+doadmCi8Fctwz176lmArWxWSfjiOv27bk2tQZkttfH75O3A7Z//mKpl
         /bUetgqtGzdu0I2plh2bp9HgBQrzWsqDfIEiXo19eumc2ToTvavwTCkYQdk+dVt4hQHy
         /6GA==
X-Forwarded-Encrypted: i=1; AL+hErEncVNijQi5uj7INHTIMyAU96DnKDou0BiUgKdwHfszdhILHODGhgPq4fvcm+b0tFOiW0E=@vger.kernel.org
X-Gm-Message-State: AB4q+uGbe3Fti7Zbt2BgkwI06SBMlBAL45Q/XXCAWG9iXXHMjIZIV9xd
	py3iTN+KIRl9aF/yVoCeKDdp0sTt5hqG1qdnGnRzg9xbmnu3D7n0dzPAcfSeHpANAmmxyE6V+pD
	dDcklIZmtZ7cDPZSL1rCX3AtAoFteoO9dbKRgEh5D
X-Gm-Gg: AZFdTZcNSCkdqs1Kr2AQIAKgeO7tHZUNBf7aGoDt+iUX4k89Y+8i/OTvlBqEzrPXpHn
	VzFr5fwy9qY478YaROi0t8uHlu6yQhVhpCRpckUSey++KbdZgXGFJ7PjibY0yJA7axdN2Mg+Vf2
	7iWtXOzcdj/ZqS+wT1krk7CJM9UMC48QFCUcxkvMV8M5hDUrhjW5vlzSVBC9IOxT71K0Nr0HKrC
	coQQWfhx8Sk+BAGBptwxHW06w3jYCes0FbeHPMHgB3OS/nWDEYHf2oNKLM/mu+XEXdsdxkCOP1u
	c73UFa7m4hkgl/5GOmTvb6BRi1BebajrqvYCUDvpCpAZy35xVPHcP/vL8CCrijEM1PjCVjNa2si
	OlNQHnr9nJgXHkxXKzgBETEmOdY5GRHpmsK4a8w==
X-Received: by 2002:adf:e185:0:b0:48c:4a62:9af7 with SMTP id
 ffacd0b85a97d-4d1e974dfa8mr24598632f8f.28.1796668624165; Mon, 07 Dec 2026
 10:37:04 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202210415.517651-1-bgardon@google.com> <axXpDb8UmPWEXZAm@linux.dev>
In-Reply-To: <axXpDb8UmPWEXZAm@linux.dev>
From: Ben Gardon <bgardon@google.com>
Date: Mon, 7 Dec 2026 10:36:53 -0800
X-Gm-Features: Aa3M54rRGTSnjRSr_ScHrjXtZMwTO6pB5Z1ge9yfE5hLX6lBK9X51FhfhEDPJbQ
Message-ID: <CANgfPd9unRjJ1et84_rr_W_ELVh1DJhfETBROwV43chTPfjTPQ@mail.gmail.com>
Subject: Re: [PATCH bpf-next v4 00/17] mm: BPF OOM
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Tejun Heo <tj@kernel.org>, 
	JP Kobryn <jp.kobryn@linux.dev>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	David Rientjes <rientjes@google.com>, Suren Baghdasaryan <surenb@google.com>, Josh Don <joshdon@google.com>, 
	Sweet Tea Dorminy <sweettea-kernel@dorminy.me>, Chuyi Zhou <zhouchuyi@bytedance.com>, 
	Yafang Shao <laoar.shao@gmail.com>, benbwgardon@gmail.com, bpf@vger.kernel.org, 
	linux-mm@kvack.org, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 6, 2026 at 3:37=E2=80=AFPM Shakeel Butt <shakeel.butt@linux.dev=
> wrote:
>
> With the push for aggressive overcommit, they are reaching a breaking
> point. At Meta, we see oomd stuck in memory reclaim in syscalls and heap
> allocations, and stuck behind global locks like cgroup_mutex and
> kernfs_rwsem. It gets stuck exactly when it is needed. Today we need a
> reliable OOM killer with the same flexibility and high-level knowledge as
> userspace OOM killers.

Certainly.

>
> More specifically, a reliable OOM killer needs a CPU guarantee and a memo=
ry
> guarantee, and it must never block on sleeping locks or other shared
> resources. Only the kernel can give this; giving it to a userspace daemon
> would be hard and messy. So we think we need to go back to an in-kernel O=
OM
> killer, but a new one:
>
> 1. A dedicated context. Today's OOM killer runs in whatever task hit
>    the OOM, which may be a low-priority or CPU-throttled task. The new
>    killer should have its own context, a kernel thread or maybe a
>    workqueue, with high priority and access to the memory reserves,
>    and it should never block while it decides and kills. Today's OOM
>    killer stays as the last resort.
>
> 2. BPF for the decisions, to keep the flexibility of the userspace
>    killers:
>    - when to act: how aggressive the trigger to kill or release memory
>      should be;
>    - whom to act on: BPF describes the workloads on the system and
>      picks the victim.
>
> 3. Workload-defined actions. A picked workload can say what should
>    happen: a cache can shrink itself, a build or test workload can kill
>    some of its jobs. Killing a process is not the only answer.

This is an interesting idea. Are you suggesting the workload just be
notified and given a grace period to free some memory, or a way for
non-root tasks to register a less privileged BPF policy or some other
mechanism? Or maybe just giving workloads better sysfs controls to
inform OOM decisions would be enough.

>
> This series moves the policy into BPF, but it still runs in the old
> contexts: handle_out_of_memory() runs under oom_lock in the task that
> hit the OOM, and the proactive path runs from PSI's averaging work,
> then from a bpf_wq or task_work callback, and then has to take
> oom_lock. Under heavy pressure these are exactly the contexts that get
> delayed. The watermark policy you mentioned is the kind of policy that
> should run in the dedicated context.
>
> I am working on a prototype of this. The BPF side will most probably rema=
in
> same as this work. I would like us to build this together rather than in
> parallel. Would you be interested?

Absolutely, your motivation is very well put and matches ours exactly.
(Though my cover letter did not convey that as well as you just did.)
I would be happy to work together on this.

>
> thanks,
> Shakeel

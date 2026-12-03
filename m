Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796308939;
	b=ZitzZDpoNzRitce4xc63fi4FnnN397Xmlt4O0kapFfgKVKhecKNUS+ygJ7IV0zmacsUD
	 nJlOKcEpT1btv74feaLxz1KIe171S8ZlF79OqQXEOzcV9HWuGfIT3oBD7vOLdZcnsYtrk
	 Z4epPXzLNmzmooFRmAiy4xxvuBFowJ491pGOcEBCORrFbn/JAyIuHzAVNjvgnefQYGCgW
	 P6f9MgbbN254Qi7uQHbs+tVRpzbjo5AoqA+HL9xUisSGQ+q1qjjDHZFy+EQyq/PjlTagz
	 +pNxzth9pjAAUTg2wVv9aM6Mo9k/FjABC24O2JL+73gjmJoJ5AnqdNYdjAFJ0izhwEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796308939;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=B7daROZFgvZiIrD6grSXP69NCEyTx5NAtFYAiBy51BE=;
	b=R5K900GgViWwzy0pHcNiw03Zhpb/Ey0Wr7ZWj6RpQk8n7YXZY0jgqqumShkiJDElGO2a
	 436B9zWZLgzpqxRAuQrsIr6hDXROzOzt4T8E97n80hXJCuD8TYBFZWwYkQfR6PPlFRjFT
	 rFIQWQKtmRicJJDriV7pbllcyCEOPen77tgylJkP2IvSilCz00GDYMf5ueHCkIum+Vbiu
	 DqMVjC5SJ3RNmelGd0aXdMdmP+VmIsCgxTuqJlJ0cPseQyK/9j6WfAMWn0TZzJUvkdfKi
	 nf76z/8RAxGqdBA+nlzD3d6I3nvWWCu03afe3KmESbK2bK25VFtJ6asZUkOr1SqyCEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=odQSlOO5;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE841606A322
	for <bpf@vger.kernel.org>; Thu,  3 Dec 2026 14:42:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE841606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=odQSlOO5
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a2d6d01ecbso77296195e9.0
        for <bpf@vger.kernel.org>; Thu, 03 Dec 2026 06:42:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796308937; x=1796913737; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=B7daROZFgvZiIrD6grSXP69NCEyTx5NAtFYAiBy51BE=;
        b=odQSlOO5/S+0LGPtJa4JSvlZrG+reGHj3s9QHBCeOIv3j2gm62U3jdZEYeNBHDQDT9
         Gg4mpXpe7+BTn0QAljfBlG3TU7YoTJiKKXHn4hIvIcHdUKB0My0rEuWPR8wl4kLB1SuH
         YJjC062meMKYu/OM3hWJP6bJlMIBU84S8iLBgKkIYCDy7dXkqcfSi8jPH04iwbiUQMfF
         Cl6s8n9Kf0J1mpTFabJU5AD7Fi7paET/z8UXk12B4uaAEieQtg/fed3pu3PpJMhOM0wP
         PbtcGCNqYOrVhTg+M5DnHpzI43W9PHJk/jzLZ3RkRz/1FfZ/3a+97qZe0+nKeTMmCx9H
         hM1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796308937; x=1796913737;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B7daROZFgvZiIrD6grSXP69NCEyTx5NAtFYAiBy51BE=;
        b=eoKyubah5VAE00ZH2bsXDTg+4nqkZ/EBLpWLdzs8Z1x9YdsuNr+cGMHdN6dANw83lP
         Ke2h0lx7t3FMdBbVYSdIkr2Eb+44THlwt+h4tFouvZ0+VzLy7X6XgWx/ZcJeLQOmV75J
         7hjybKrsBUINjKNYtVrTkaTDhkjst/9e5uL+qcXw4MUvmlqXgQyaxrERdfq2Bmvpobbb
         DMUtR9JQsOkQNjHQZLGF8MX27W5mgB8sbqw+fTq7taG8d9CJNzPmbQ0r7Jc1aEfvLLt3
         vhch1AMMVZi+YPRdQqhSR2NyXH87WB6YifY03RFJCaGpVZBLFpU3PzPBtCRyMQBb/Z2c
         ZRqQ==
X-Forwarded-Encrypted: i=1; AL+hErFuS3xm9ML1Nl05aAZke2tkOaslNl0CNgB29BXSuzIZxCkpt2Oty9SCo4l8S8xpt11lluI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/NNfl9HtzYDzd9D6IVLlU2QOOiI2luxwJxNk5rWf7GRLavfnpY
	5fvY/m8FTYIibwNmCSaVGHZyyeNK+nDGUe9qE9/a2IliraNR5yofNcRs
X-Gm-Gg: AZFdTZfbcd3ngL3j53sweiXuCsPbjCaW1xkCgeT0tmxMeeG/LHU9PgQPGOQ1BbpLq3M
	PwHuOUHPqi9vzdNET6KLd1PGiBslldpnPel6AMjvnxCDIlqKs2f3qn1tFoBp9C4ndBmBrJmtozL
	Y4w60wPEdqpG9j+c99wheDgCSX+Oc3LOpSgKq9oNWHv0EXNsbhTYwfNS9S2tLa3tg87Lr43e5bZ
	jHlOo1QqGKcXpYiG0oP91rANJeiZHB9KrfPCmLte1r6SyilF/SNZ4dVvzpg73cgY8pnMGbRUIUu
	kf+SoMAel4ymZDAM7supdg3UOoQdyusx1kurz04XjQDmA4pCXv7Va0AmTepik4GD4FOm+Mk/ODY
	CkUOuurF+UHQ2FAkFdd1FTPosLsLA+mhYOP+JnXdL54yhzGwwvsdilPd3JccY7buO8+M9jELG8X
	2p4+75ion1X3MORnQWbw2wnlW9Y7Vnv/sO3xFpUi6KkYUXe3reTSjunCFwjWS1srEqcikBt/C0G
	2AAkq5MpKCdvBK69RW+JOcZBxUMhViBk8I5kGeDFSkvFJNVb5g2M2f1kYlMwQOyCW5JMdnuUDFs
X-Received: by 2002:a05:600c:848d:b0:4bb:6687:5386 with SMTP id 5b1f17b1804b1-4bb8880c7f1mr905781005e9.19.1796308937157;
        Thu, 03 Dec 2026 06:42:17 -0800 (PST)
Received: from krava ([2a02:8308:a00c:e200::25dc])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906635c7sm824549455e9.2.2026.12.03.06.42.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 06:42:16 -0800 (PST)
From: Jiri Olsa <olsajiri@gmail.com>
X-Google-Original-From: Jiri Olsa <jolsa@kernel.org>
Date: Thu, 3 Dec 2026 15:42:14 +0100
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Masami Hiramatsu <mhiramat@kernel.org>, bpf@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org,
	x86@kernel.org, Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Quentin Monnet <qmo@kernel.org>, Alan Maguire <almagui@kernel.org>
Subject: Re: [PATCH RFC bpf-next 15/31] bpf: Add get_func_arg[_cnt] support
 for kprobe multi functions
Message-ID: <axF_xnfy7sEFkQ5d@krava>
References: <20261202123035.10335-1-jolsa@kernel.org>
 <20261202123035.10335-16-jolsa@kernel.org>
 <DNAQ0MPM7SRU.V7FHAKJTZJT0@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <DNAQ0MPM7SRU.V7FHAKJTZJT0@gmail.com>

On Thu, Dec 03, 2026 at 01:53:11AM +0000, Alexei Starovoitov wrote:
> On Wed, Dec 02, 2026 at 04:30 AM Jiri Olsa <jolsa@kernel.org> wrote:
> > +	cnt = kprobe_multi_entry_args_cnt(run_ctx);
> > +	if (cnt < 0)
> > +		return cnt;
> > +	if (n >= cnt)
> > +		return -EINVAL;
> > +	*value = ftrace_regs_get_argument(run_ctx->fregs, n);
> 
> cnt is the number of args, but n selects a register.
> They differ when a struct takes two registers. sockptr_t has 16 bytes:
> 
>   sk_setsockopt(sk,  level, optname, sockptr_t optval, optlen)
>                 rdi  rsi    rdx      rcx:r8            r9
> 
>   n  fentry       entry, this patch  inlined, patch 16
>   -  -----------  -----------------  -----------------
>   3  optval, rcx  optval, rcx        -EOPNOTSUPP
>   4  optval, r8   optval, r8         optlen
>   5  optlen       -EINVAL            -EINVAL
> 
> optlen can't be read at the entry.
> The same prog gets a different arg for n == 4 at an inlined instance.
> Should n mean the same as in fentry?
> 

right, it should.. helpers go away with the addrs[] change, but the
arg specs have the same problem, user space would need its own copy
of bpf_jit_place_args with the arch tables to get the slots right

hum, I need to check more, but I wonder if we should keep the
bpf_get_func_arg helpers in the kernel after all.. it's a lot of
complicated code for user space tracer, while kernel can reuse
what fentry already has

thanks,
jirka

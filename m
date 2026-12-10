Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907496;
	b=PbRsYte2Yh/QICPr4vN5kmi2sKuSlfWNfKu4he6BPCLlLG66zxEYWTfB8b/UFSmtn/4W
	 oJETwroE7uDIbZbT8UAn2gHhhOiBoiuE8cIrw0FO43vFpYduG2gJIi3fBR1VRrUrTMzJc
	 /DHcb8hEnvWXL1z12JFNQsvrX4FyvfZOi78VzzCep9Hu8s3BlSVCVAF+GII7VNeZ4orjy
	 e72BkD3I+adAc/j0DjbfVDZL/XxKRh0Qi3LEmtnyo/X+JmpiJJ45ZDcTguIY2sI0MHj46
	 OKej5dsa/kxFhutS7hZgZki06Aou5W42kaGODtXwBl4FHYYbZcm82k5ImJewKPhODww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907496;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=q6Xh7ANHsKlqS+VV+YKcpwATKWdKrgh3lURha+MZL0A=;
	b=ESoHDlR5OS37vAnNZALIDk9ut5uiIHUUbKoqcOhtSnUs+ynhBRIOUHxZaYOavQHbQy40
	 ARzeIw8yzL54qjzi2dpKGxHA/N+Wzn/O3dajkm2IKJ2SyYh6rEFDaDbQsfy9aj0YS/7aZ
	 1tYTULc1tPsat7E/9S58MU3tlTCNf7f/IH2GDmMEP3QLxMD1djkIOiy0Fqy5UbSDy9+0c
	 SBsF5cSv7uCLyOE/9LVc2ASjR3cRrU87HOYtkoeqAjd6iKZFngUfwrvBmNrZgMxtCxD9l
	 XxREx4GXtMuFtxR9zpf3j1+tBS+IqJpzQXFHCxRXfRItEIVSisB4NbrfPv2gnBVJI9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iTKfs2gZ;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8E65606A31D
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 12:58:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8E65606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iTKfs2gZ
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so8604005e9.1
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 04:58:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796907494; x=1797512294; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=q6Xh7ANHsKlqS+VV+YKcpwATKWdKrgh3lURha+MZL0A=;
        b=iTKfs2gZF0bWWcQ97O94U16/Kt9KuILkZJYmKShzpEPlf+hgyPHpecqm7ayJtfmrjR
         XeNqVFd7ZfFLHkWdfNqjJb8TwAhWUdIiTHm4nA5C/CoEmHnzumUUNXTnOjM8piGGJhs+
         HBYyRhbmP1YWu9gFw7Tq9txrfNo5InAtVRRvvDRuntmTKVnmUNmXPgRlzp0s7WGizTV5
         XidrBrZ1apkHnsjSyl84mXFTso5X9/UtcPEhvWl4q1sKQzD7Cef3Go2WcUPw5+Gqttpn
         dBVvQ5sUdgIdavNnOKzEmau8MJ6AARO9P4SxWscv0OVdjYX7s/pv5ZNNXGrT27Cq0X2O
         UzVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796907494; x=1797512294;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q6Xh7ANHsKlqS+VV+YKcpwATKWdKrgh3lURha+MZL0A=;
        b=HyUqo6lX1KpApzY59hbVgt3XWomcIXNsq5XGbfx22LSiDJsaYiUH5Nnkuy3EmEC1Hv
         nGOS+EkLHGuWrnn/TK07mahiIpELlcLrSPBbLgDE3qPJ2Q3Cq8vzDAbbWOOnn3w18Ov2
         zKp6YsCE/cmZeSatClvStwPl3kG54Cv7I2i92V7gaixYH9QIxmXpSFmUjZQnKgdCW87w
         XngjTsHfCZO4lpK+x0WgC4Qec4sryxnBoKQgAjV8Ts3ORonomMHWL/eFoX02p1rbH+oz
         oimW7mR8J+x4BbDVEnm49EthxIPR7gv7gpBIzn3k4sYplrVTdU2H1mtF1EXcZUM79pGb
         Am1A==
X-Forwarded-Encrypted: i=1; AL+hErHj/kDX5QDTnSUtmmc/5VY1keZqV0BZG/bbIoK0K6osMCKl+1XArjLI77Q1GVxIpywhZVk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/OX9xg/p7Kif/Qt9wDMBjD9Icbu8eJMSSKdInvsXZXIjpCTpwK
	uhV4pR+1onJqC4YsrAfyiXnePDlGgjXl2vOSpw0KHwXyG7GGy5sGA1Kg
X-Gm-Gg: AZFdTZf+vPSDBWcDTvCThlMZbl6qjAte+h3nkjB5f56YIYAu+N0OQNn0DkpSe3VBQah
	ILvLRmUfLxDIYaTRIOxax5ac/AwLHznG9BQIh47wVW1NzW1eLRS0ehE15sCDJmXAqjtOpwodhjS
	kafDFypVPbjsaBUetVtpxXP/uh56w+ZpQWKwbVu35I0ZsP7iOZ5jieszw6iR7aCMmZAVyOH7dyr
	fCREU51rLEJBEu4D9e8EAKVVBxblRNy0jMRO62xBpeYlQMtET/vyrCiCjJ+PPPIZmsD5qoyr1Id
	Mb2jepEz0AmrxUJRQ7ya7S6kM/etBLp9GEXxaaYd9mhfGezEs4Qs/HJ2/jnjjgIzqS6JEPki88T
	L3uIKBHKQ8GVt17mRDiN6QznmhUrnLHRQjQAyydp0xJkQDv/rZGOPDgHWABcQaUXDglBhLAs9mZ
	n2Iz46nMEXr+dEkSp2alPsYd1AjgAdgKLUMEWJ0+td3qDBrhJ/Ll/UMttR5VC2nxTD/6+1Om5/P
	9bML4yJyEGguFl9vorHithC+AuosfSghDp353/r/y3Vnwb5IwHrf8xeeCqyRtnZrTbhk9ZFg+6i
	DOSTIXszvql+QbTTauKOFhM=
X-Received: by 2002:a05:600c:4f05:b0:4bb:5e8c:13bc with SMTP id 5b1f17b1804b1-4bc19d604b5mr55085145e9.7.1796907493841;
        Thu, 10 Dec 2026 04:58:13 -0800 (PST)
Received: from krava ([2a00:102a:506c:e195:4fed:efc3:8a2b:e871])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc22d52ecbsm22287795e9.3.2026.12.10.04.58.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:58:13 -0800 (PST)
From: Jiri Olsa <olsajiri@gmail.com>
X-Google-Original-From: Jiri Olsa <jolsa@kernel.org>
Date: Thu, 10 Dec 2026 13:58:10 +0100
To: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Cc: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>, bpf@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org,
	x86@kernel.org, Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Quentin Monnet <qmo@kernel.org>, Alan Maguire <almagui@kernel.org>
Subject: Re: [PATCH RFC bpf-next 03/31] kprobes: Add enable_kprobes to enable
 multiple kprobes at once
Message-ID: <axqh4iaC65iH4g6p@krava>
References: <20261202123035.10335-1-jolsa@kernel.org>
 <20261202123035.10335-4-jolsa@kernel.org>
 <undine-1796744831961907579-207b5deedc0b9477@undined.local>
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
In-Reply-To: <undine-1796744831961907579-207b5deedc0b9477@undined.local>

On Wed, Dec 09, 2026 at 12:47:11AM +0900, Masami Hiramatsu (Google) wrote:
> On Wed,  2 Dec 2026 13:30:07 +0100, Jiri Olsa <jolsa@kernel.org> wrote:
> > [...]
> > CONFIG_KPROBE_HASH_BITS=10 it is 33x for 1000 kprobes, but only
> > 2.7x for 20000 and 1.3x for 50000, where the hash chain walks take
> > most of the time.
> >
> 
> Nice improvement! 
> Basically, looks OK to me. But I have some comments below.
> 
> > [1] https://lore.kernel.org/bpf/20261109195827.1091410-1-jolsa@kernel.org/
> >
> > Signed-off-by: Jiri Olsa <jolsa@kernel.org>
> > [...]
> 
> > diff --git a/kernel/kprobes.c b/kernel/kprobes.c
> > --- a/kernel/kprobes.c
> > +++ b/kernel/kprobes.c
> > @@ -417,6 +417,20 @@ static inline void copy_kprobe(struct kprobe *ap, struct kprobe *p)
> > +/*
> > + * Architectures can put the breakpoint without waiting for other CPUs
> > + * in arch_arm_kprobe_nosync() and do the wait for all the breakpoints
> > + * at once in arch_arm_kprobes_sync().
> 
> This is not a good function naming. This seems like "sync version of
> arch_arm_kprobe()". But actually it is "sync the previous no-sync version
> of arch_arm_kprobe()". Thus it should be renamed to
> "arch_sync_kprobe_arming()".

ok

> 
> > + */
> > +void __weak arch_arm_kprobe_nosync(struct kprobe *p)
> > +{
> > @@ -1499,17 +1518,27 @@ static int prepare_kprobe(struct kprobe *p)
> > + * CPUs and the caller needs to call arch_arm_kprobes_sync() afterwards.
> > + * It makes no difference for ftrace based kprobes.
> > + */
> > +static int arm_kprobe_sync(struct kprobe *kp, bool sync)
> 
> Also, this is not a good naming. This leads misunderstanding that
> "arm_kprobe() is async, arm_kprobe_sync() is sync" and "why need @sync for
> arm_kprobe_sync()??".
> You can make it "do_arm_kprobe(struct kprobe *p, bool sync)" for internal
> use. And make wrappers "arm_kprobe()" and "arm_kprobe_nosync()".

ok

> 
> >  {
> >  	if (unlikely(kprobe_ftrace(kp)))
> >  		return arm_kprobe_ftrace(kp);
> > @@ -2803,8 +2835,44 @@ int enable_kprobe(struct kprobe *kp)
> > +	for (i = 0; i < num; i++) {
> > +		ret = __enable_kprobe(kps[i], false);
> > +		if (ret)
> > +			break;
> 
> If this loop handes massive multiple kprobes, this loop can still take long
> time. Maybe you should call `cond_resched()` in this loop to avoid lockup
> detection.

ok, won't matter for x86 but for other archs, will add

thanks,
jirka

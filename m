Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797197529;
	b=FbhrfyWDrjNQ3RuNgfd9nzGK6RFFX3rF054Va78MPNRIoG9HvD64Ys/bXMlugH8m6tmy
	 8rcjfE5NvM+EoD5y277ZOx9nvrZT4Yy1VH5pTaiqVBQLPk01M+Q80OkVRlG/W9GFqYllm
	 xMtNOZQAwTV1DGMQgxdq4oI3yapqzOSxo3WOzcFbknNU9U41TXmiwq2pbagbYYB8danJU
	 s72A6NoJuBK7wRc2zgWt6axqV/VF/EiPuI2K0C8QFf4mHDmkgnO4UIu/2mnX5tWH8o7UO
	 lWhRYlvuYLAGw121+MRlb5qHmFs7WS2ybGF1Oa7Cnl6ISvogL5b/YEIK4hfiAV/IcfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797197529;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=IM1ik4YvnrFBgLj/iT2FztQ6iEiWQ24joS9WWdgbij4=;
	b=cifP0fPbKExp/gIe4Nx4iJm9AUPpGjgqgtDJ4DFQscnByJClY+i6HDb/MInuLrMMQEbu
	 dth+RWn3ogK5bQSiYW0hwSlFZPExZpyb4WKnxwHm9JsbsUstPrycpYrjNjPQIodzn7Dj1
	 HjVKcMSqYEqKJU3oatoRnBVRn+f25eYCwxo4Nix4R0NM316z1Wjy/25UZupfWQV3/qDgO
	 vPA42xjA9p9YdFoiWmcIxJIg+T2kPQHzWO9dr6kpq/CkfgetLpgh2tqacKOTA1f1kLKj8
	 jWfpExs2f0pPVrZ09t86YPnDU+Aujzp5KgZ+cA5ypNgoALSt1AHMt+17mr6AH896hXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tFQzxJsz;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24143606A32C
	for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 21:32:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24143606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tFQzxJsz
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-498f5fa5103so1547647f8f.2
        for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 13:32:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797197527; x=1797802327; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IM1ik4YvnrFBgLj/iT2FztQ6iEiWQ24joS9WWdgbij4=;
        b=tFQzxJsz3m3+CQJw6oYFOdZXs6GIw57TUuMkVerow5Vx16/e5lP2xVgvkgvGGKREhw
         HORFhWriKOFa4JewcdTCP9vLDD95uWoUTg1ZpWVmZocIdf266YQoaiL12OkkVfwPJb9P
         7Dm+zN90al450aa4Qs7gmd0ABX24V7MDVJV/BE1wf/o/c8oNLNNP795rLbAROBTjFpYD
         R5koxtxa9PfppR96nDO5re2ySZNVU1U0dokDT7oRxPreCQudJJzSpLoyuKCFd/M4lP0+
         9a5qmIiQsn+9utzzQXgvi0rkodGUBtAa+990NeGfdgXRUwJn9eMMAfFsu2H1+gQe/RIc
         XUBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797197527; x=1797802327;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IM1ik4YvnrFBgLj/iT2FztQ6iEiWQ24joS9WWdgbij4=;
        b=qd6JBmS4j0CFxmADCDMs4mgPTBs5sP8t86vToDGiR5lmS78ESgDErCDifPUsmYeQxX
         ES94p5uc18dGrF75B/6vpFmOqvdLwSZCawC/wuAtca03rCytppn8ROr2p9laWAgb7MNb
         Xu2Eln/jpJtg51+blFtyra7eWfup3UDLaTZ0qTQglBUw+3whVo40+Pt+45TPPrZ8g/sl
         Wbc5kLdJQKliiOKlvZfXGWtUxCvSesNrWYMX5OqaOVtaXYUzc+wGwN3LRG/z393CFQEJ
         H89mmJ0NOoDu1o+gp3J7uSF5MnSigXD2hvQDJtcZzyH4tKq3m2CFHe6vQ28MHHFLo3dK
         9uHA==
X-Forwarded-Encrypted: i=1; AL+hErEpPWxzBgkHxPoVhYa/KjqpiQ0ol2mZ25t3+zKQQGfZEoun8JdeUrxr1HDeA4f1BYvUq2c=@vger.kernel.org
X-Gm-Message-State: AB4q+uGpaxE3Gc9AXtL2runVYwUyWH3yaukvPHUlazhBq8tBSBt3Y5Fm
	Sx0P4dYBL7m5qsftVLuteRB2sQudq/ucUDmogObXU9tvZYxdBSdw3UkV
X-Gm-Gg: AZFdTZepQPtLY4aS0Izjz0N0cyB8/bP0JuSrQilBS8Pk4GtPYRPwdBVUwejP4Sqgatq
	H1PI8e4zNsF3PdNQtlqwi2tq8Gu0SwvUTpw8PKus9ccvmzzjZpknJ/Z3X/g6U61vLCPefF2rweV
	NVEp+fOZwA2DV7owqroWyU/1fmNfmLLdqruHRqRizMOO1nEB2UcI5YyfuM2Yd9L+HFIOpFfyuX5
	DlCqddIX3wJxMObMCbyDQuxinV06TT8On9DHff3cfUk6OI7r827wv2Cnpf45Yo6P3/sw/a7UaC/
	ZkvkEH2G4CTzf7gYNTMWs+oNr50Py9qzF6J0neBwCwrOaT02WtehC4XhvDWlfhdPEaOF0sgxqD8
	+2Ar5RjYwdt9tzFop65Vmp+WlNGj5b5LvWQmgUwVlHORAa9rAGv0u+4Bh7c+s5gf20KVRD90jkz
	/sqX+aBft+I6+btMkT2gY0+23am3tBXtbJwGo/eOFopIBQo0gQ31pKjiq0/9jUbx6QfT0DJCA8W
	XODP/WC3lb/U3OMDYEn9YCc2DQGM7Wjn+VsI1rSUFJQnQy+OR7hJe9SgLWjpYnAgmDW8crKfXJl
	ff0AX+Nvc4mZMaII
X-Received: by 2002:a05:6000:4201:b0:4a7:b365:19df with SMTP id ffacd0b85a97d-4e55b358fa4mr6746375f8f.35.1797197527280;
        Sun, 13 Dec 2026 13:32:07 -0800 (PST)
Received: from krava ([176.74.159.170])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2091ecsm5817886f8f.9.2026.12.13.13.32.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 13:32:06 -0800 (PST)
From: Jiri Olsa <olsajiri@gmail.com>
X-Google-Original-From: Jiri Olsa <jolsa@kernel.org>
Date: Sun, 13 Dec 2026 22:32:05 +0100
To: Alan Maguire <almagui@kernel.org>
Cc: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Masami Hiramatsu <mhiramat@kernel.org>, bpf@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org,
	x86@kernel.org, Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Quentin Monnet <qmo@kernel.org>
Subject: Re: [PATCH RFC bpf-next 01/31] x86/ptrace: Add
 regs_get_dwarf_register function
Message-ID: <ax8O1R-bW-xNvlo6@krava>
References: <20261202123035.10335-1-jolsa@kernel.org>
 <20261202123035.10335-2-jolsa@kernel.org>
 <a68a2407-ad3d-4be9-9b64-1cf47a19c99b@kernel.org>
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
In-Reply-To: <a68a2407-ad3d-4be9-9b64-1cf47a19c99b@kernel.org>

On Sun, Dec 06, 2026 at 06:25:09PM +0000, Alan Maguire wrote:

SNIP

> > +/**
> > + * regs_get_dwarf_register() - get register value from its DWARF number
> > + * @regs:	pt_regs from which register value is gotten.
> > + * @regno:	DWARF register number.
> > + * @value:	the register value is stored here.
> > + *
> > + * regs_get_dwarf_register() stores value of the register specified by its
> > + * DWARF register number @regno in @value and returns 0. If there's no
> > + * value for the register in @regs, this returns -EOPNOTSUPP;
> > + */
> > +int regs_get_dwarf_register(struct pt_regs *regs, unsigned int regno,
> > +			    unsigned long *value)
> > +{
> > +	if (regno >= ARRAY_SIZE(dwarf_regs))
> 
> Do we need to handle BTF_LOC_PARAM_FBREG (0xffffffff) here too?
> (we use a clearly out of range register number for it to ensure
> it doesn't clash with other register numbers)

sorry, I missed this email earlier, also we will not need this commit
in new version.. but anyway I think the condition covers the 0xffffffff
value and returns -EOPNOTSUPP

jirka

> 
> 
> > +		return -EOPNOTSUPP;
> > +	*value = regs_get_register(regs, dwarf_regs[regno]);
> > +	return 0;
> > +}
> > +#endif
> > +
> >  /*
> >   * does not yet catch signals sent when the child dies.
> >   * in exit.c or in signal.c.
> > diff --git a/include/linux/ptrace.h b/include/linux/ptrace.h
> > index 2839d5c8eaa0..04f6e0fa7447 100644
> > --- a/include/linux/ptrace.h
> > +++ b/include/linux/ptrace.h
> > @@ -398,6 +398,16 @@ static inline void user_single_step_report(struct pt_regs *regs)
> >  #define exception_ip(x) instruction_pointer(x)
> >  #endif
> >  
> > +#ifndef regs_get_dwarf_register
> > +/* Get value of the register specified by DWARF register number. */
> > +static inline int regs_get_dwarf_register(struct pt_regs *regs,
> > +					  unsigned int regno,
> > +					  unsigned long *value)
> > +{
> > +	return -EOPNOTSUPP;
> > +}
> > +#endif
> > +
> >  extern int task_current_syscall(struct task_struct *target, struct syscall_info *info);
> >  
> >  extern void sigaction_compat_abi(struct k_sigaction *act, struct k_sigaction *oact);
> 

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414317;
	b=Cicv0zKDhSFYShTaTN+ed19UtZ4fy/LyZDIdpB7+mFycydglhow4FCRlmV3XgE0fZi9F
	 aehyk+GBIFDDUQejFLE+SgOS1WqB3WMRzzAPbUIsRF8rd8m3+OPKEaf6rEUEaEjB5d+yS
	 7MM0vYUFJf/DPGJsm7HLrIpOXc9O/V2PAJR3J7csdpPcgvvyyeuO7FRPbeik+5G/0/Zhc
	 702z+CtEtayBNAlBZKpQUrrj6Q8SotNjy/7xMHZBIvWwfRHkJLq7eJbv+K7LXVoSpqBnP
	 OISR0JPNeJyp9V1eDM2YWLKAA/C8ZjttwhEOhPUhRwrXkunhMKHjna2UPLtD2byzPEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414317;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=0SGLOke4VzzmGNn6KtNvCtBi5goxEycxQppliNvCb+0=;
	b=iKCPAJ3/a1yG2TkSgcoYOkmDUa9PurHh6zn+SJTtvxOgzHOvanMgsCrO0RuC5BGdankL
	 f01kSWvkeiOvT7Uw5J3yFiE90QW5kfeepuRKyznXOHloPJLU/uyVyfs42AqNOKD4Z/eG9
	 yEeuH0ZRVPJqatAyz8qesTJHpX0PBK2Rbw2eKrPAzjuqQ9x+4Dbr+mtkykxxeG2UssMYC
	 ks8ItWLBlEpvrwKixKhus1v5p54W7pAZyaFBcLdU1Dt26LCKBqnr2h1DD36lIXHTZQs0w
	 Xh3F98WUkWh8CCJconbe2Y4TdJt7G4VE4c3MGedeM87PkicoovSZjpukjaOf8pJdD3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oh9030D1;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1117606A31F
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 09:45:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1117606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oh9030D1
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-49d05d51553so12595245e9.2
        for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 01:45:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797414315; x=1798019115; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0SGLOke4VzzmGNn6KtNvCtBi5goxEycxQppliNvCb+0=;
        b=oh9030D1InuybcwsT7sChiCmM0DkFhmdHMMpn1Maf5u77ZwiKW10CATfHBLDDEd1V5
         4H8UhnY+kdBUoFkbdHLo4bNbtPi/fMIvrW6KY7AWfo9uaoe2YtO/RJA/lPOup52VKdeA
         jt/UrgfIzSsUmTyt3ZG8Y/uVLI5wv2IAkXKCILCYn+eUq9uA6cxcjwkp/ISrhZ+obexs
         YZkQw9IWspMjX2vIAtXIPHsvAhqiPxyGlrQDlFdLC0WhZvmtE0f7rInXJ3HhG7dHxpBq
         NQoea54mB1R5lEGucFXiHGM0XazJ4h+979dH5TkhYpMSRDTEWwqSzDs/fh7lDn+rS0RF
         wddQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414315; x=1798019115;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0SGLOke4VzzmGNn6KtNvCtBi5goxEycxQppliNvCb+0=;
        b=y73yWfKaVM0ez7yDTzedqQgjXWdZvBKqaXx3m7EzWcZfcEmwLnbzDyy2TK6p7Hs/kP
         DWELFUrHKuziBQ/wbV0GR+cNkiWLF4MprGnxYqs0VNk1tGD0TxuQz7Tf6fDeug6/LL0P
         FlL6FDdgm1Y32KpiJfRJnOLKa9lNPcZCs4ezpWl9CYGzL5qOfTdgdG+nfB4FLnZg4NYW
         BVllCaLEo8bQh1/nU5J6D9FZVGulIlgI/B/23T21SAsTN0j1oEy2H2U3ez/K+ZP+/s1c
         4an2DU3o13TLgFFqW2M3rOzr5TlV4CNq6A3FGFRJQFXc1T0c5lmhPPMVVA9gxIvsLwFF
         vpUg==
X-Gm-Message-State: AB4q+uHYk6eJ7yun5AV0gO/bRUzRrm27jRTr+9FeKvEUibSgur6Mshd9
	X+C76S6T4uaBzljhKA7rjaJ+fMpFCi7nhhrAvobheeJEb5LR3+TESl7Y
X-Gm-Gg: AZFdTZf7vhW1Be6He436pNHp/zo92WgEwqqE/GQAC5kDwHKNmYBvlj9ylIudX8aoPzR
	agxg56LmqqE55+9rT5Zwl/kKYoa5k3NNTIzTcG+vHHHES9Oop5C6DakZ98p4NujbjjlOR0umwbX
	jQG/bAAo7ra+8MuztmGA4fQzkNUljW5NbxJNE3qnCxo1zTI3fRt1+8bK9FVkRkB8AMESSfRMvV7
	u8JZiXbULYLT8eppSqlraIIys1gGEdiGipLrbkJLAHiP/RQZKv1BdKnKyNNDwDIgpV7o2XCp+9i
	Fnufx4VoTzLxtszLuTds4s2x1dWg94edDpB/mkRdzGKn7nU/IMqN7Rd2FotQa2C4zmNdHUwbjyd
	w/JxS42FXx6hLgM1pwCboFz+8q8tRsO/+m3t6eiqddiWa4DgVUwjAVJcUQ5GzyZjIziVBrW3/ty
	Mk3WGHNE6tLj1PX7YH7/FAiningTbRplWs3qJCQBIOw0/0V8SsOXGqrJMWD4A0z7P/6yh5qldQ6
	0X5ePWGE84p0QHcHf3h1kAdRD70PUSRYSYO8GPasIt/7bRGNvVVIOIOILUx9c3JnjWq88dZFaVL
	WioaGRcCl0eWGM2ddHrjZLc=
X-Received: by 2002:a05:600c:8b86:b0:4bb:e5d9:d4f with SMTP id 5b1f17b1804b1-4bd936cc181mr30591495e9.21.1797414314674;
        Wed, 16 Dec 2026 01:45:14 -0800 (PST)
Received: from krava ([2a02:8308:a00c:e200::25dc])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897b5d08sm130195845e9.14.2026.12.16.01.45.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:45:14 -0800 (PST)
From: Jiri Olsa <olsajiri@gmail.com>
X-Google-Original-From: Jiri Olsa <jolsa@kernel.org>
Date: Wed, 16 Dec 2026 10:45:12 +0100
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Subject: Re: [PATCH bpf-next 4/6] bpftool: Show section of section-relative
 address location
Message-ID: <ayJdqEJacRlaNZLL@krava>
References: <20261214213350.856157-1-jolsa@kernel.org>
 <20261214213350.856157-5-jolsa@kernel.org>
 <sashiko-outbox-269502@kernel.org>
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
In-Reply-To: <sashiko-outbox-269502@kernel.org>

On Mon, Dec 14, 2026 at 09:40:25PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] bpftool: double sign in btf_loc_param_str() for negative section
>   address
> --
> 
> commit 34dc4ffa7211f97a9606ecc613941f59d7f16078
> Author: Jiri Olsa <jolsa@kernel.org>
> 
> bpftool: Show section of section-relative address location
> 
> This commit updates btf_loc_param_str() to include the section name
> stored in t->name_off when formatting section-relative BTF_KIND_LOC_PARAM
> addresses.
> 
> > diff --git a/tools/bpf/bpftool/btf.c b/tools/bpf/bpftool/btf.c
> > index 71e8043c1ffc5..5104875831295 100644
> > --- a/tools/bpf/bpftool/btf.c
> > +++ b/tools/bpf/bpftool/btf.c
> 
> [ ... ]
> 
> > @@ -248,9 +253,11 @@ static void btf_loc_param_str(const struct btf_type *t, char *str, size_t sz)
> >  	if (num[0])
> >  		op = regs[0] ? (negative ? " - " : " + ") : negative ? "-" : "";
> >  
> > -	snprintf(str, sz, "%s%s%s%s%s%s",
> > +	snprintf(str, sz, "%s%s%s%s%s%s%s%s",
> >  		 p->flags & BTF_LOC_PARAM_DEREF ? "*(" : "",
> >  		 prefix,
> > +		 sec,
> > +		 sec[0] ? "+" : "",
> >  		 regs,
> >  		 op,
> >  		 num,
> 
> [Severity: Low]
> Can this print a double sign such as "address .data+-0x10" for a negative
> section-relative address?
> 
> When a BTF_KIND_LOC_PARAM has BTF_LOC_PARAM_CONST | BTF_LOC_PARAM_ADDR |
> BTF_LOC_PARAM_SIGNED (which btf_loc_param_check_meta() allows with a
> section name) and a negative offset, op is set to "-" while
> sec[0] ? "+" : "" still emits "+".
> 
> Folding the section "+" into op when !negative would avoid the double
> sign.

kernel allows that combination, but I don't think it can happen..
address is an offset of an object inside its section, so it's never
negative and pahole always emits it as unsigned

jirka

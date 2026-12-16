Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424280;
	b=bYCGxWn8Eln4/yZ6UeyzOOz5qqrSLvB/2bn8h3Y9+uV9dFqDWUCWPYcigopET3uzQczQ
	 2/NkqfYMfmnMdQjZl3tvNp3b27ZlierNBY5HaAPGvFCtcHZtDEWM3NFNWX4BcTDff+yl3
	 GmZEME402Hzsmk7N/KG9nY/ZiKyWkg11DjAqzuYqr5ocnEeF1uTWD4mPD0HBxkkP0wWmD
	 z8GEFtYDR94cE8Ey/vrKxYWGIfOfGNSBf3ZYqAiM/O+bsjJzl7cxlPsYpW/+zT90wE2ax
	 652PR02msvI+CYOxtqJSp+u0zItst76xwH23AxMmaUFKNNSUfkBDrB8murpPSBtHhiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424280;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=HpOxRxCv+0e9RQ4ILmNREt3lv1xBmn+ZKxBlxcOGAmU=;
	b=dzjr+tAB1Xfx5gMMD4ezxfQYePxv2IkPxcnq7lffvTKw+WeXH6mGllnrWo+9rXD4FO6E
	 LaSLMb2pEiv6n8GMW+cCEbA98s6TdzDxArUfsIKzLWjXGEAKBEx3rKxL71D0vl7UTOJJe
	 jiW0UpZbKaCrYlrrzjWfLMuwYdJJcMy32FT2enV3/V9LihOxS6zO8PGzTyjgH8OSxTklN
	 fB+FjNmeH2TGOCbGCZirAsbH2oAsgnxR/kutDHQxODGQkl6s4/mDLIkcqBGjrB20Ho+kK
	 QhEi/GlJhuoX4XkTQUBeIImZ1Sryjwcq3Xif9Un12mf/YmDObUjcHpgr63OaJWp8zRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XEcElt2K;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91F09606A320
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 12:31:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91F09606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XEcElt2K
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c5688a6079fso43768266b.1
        for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 04:31:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797424278; x=1798029078; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HpOxRxCv+0e9RQ4ILmNREt3lv1xBmn+ZKxBlxcOGAmU=;
        b=XEcElt2K+6ZVp8oFb3MZfIDr6IzPsZUy1W50yAhoiPJs5nRGcd4f/KYKOp8jJ5FjKh
         96S2jxAxgQxo5gDqfuhhRFEiFAWaThqOonV1wgJECzLsIyA8OLtu2dq9D+IuL2fTT2rJ
         4t8ZW8GlCqvwaTgCsKVErVxKQey8/rq3vXIa1aWHjBHZrDTo45TnUZBgaVk97fFxkVTW
         Rx21iTWzP5DDLMgsVqdmAN3vgciFzMDATLCodUs8qIdM49O0s13O964QKspNI2YzX0Pp
         Un7TmOKlzcH6BsEA9MWjwEODQhUXoqHMBkTj/YBBdvCPJUwc0enRkkt6592U2cJZSgq5
         xfXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797424278; x=1798029078;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HpOxRxCv+0e9RQ4ILmNREt3lv1xBmn+ZKxBlxcOGAmU=;
        b=oXIpLAtyU4PQGXz3GO13D3VpMQL5+HHJgBnm6Y2eOEm2PQ0IAFu/5VxvrlpEZVXw61
         gVZ5n1B0OpTi1m90rc9lWr8a5RHsWFR4zRQopXdgV5LYNA5XYbtTZzy1TP+RzE6catgR
         v1E7MR4ARcL1yNIYIRKxw+EARFzQ9dxd4PZk95sV+J1Uil/SEt9VIvGR99u0OO5AySBI
         nnbB06rzMUWXLbjiJQo7yj2Af+bJvegD7HL9XJV2DCmNkKoFHGZIblISFgnqca69mfJF
         F3dcswrAHHjUkWdvKfEfgXxvz7/nTqzbtg0Z2Dy/XbllI1G3NgIEu8qtj0Z1EqcncZnL
         Zhdw==
X-Gm-Message-State: AB4q+uEGgtDGe5Cn3j50CniypD+UdGFhYD1sRxmV18uSe938xf7s0oAA
	1Nn/9VoO8V0aFaSiSSVrYi3rmLs9dFa1bIgG6oL5PzLJBq+8exQx3M5Yubh76UEM
X-Gm-Gg: AZFdTZdw38E+aHxG8AithLaG2J41c55vmm4L11hbDIB+pLJ5+uKAE13MbkZrQo8+R0/
	fo8GtHsRpJjhVvdyw+rby/9kI59rWjmpafhYDBPfS9YTeyVuQ+YfLlF3+czOwvZa4jqsELzO56I
	wXIIz3Sb4cxWDioaBsMhwAxaI6kvMZ8TZGYdOEz1mpgj8g3MSRjRSiMiiDCy0nUhkBLsDBLTbOG
	OSD6csZQatsGCCVCpmsTmak73VpiCpzCECYQ3vIpVil4mC3dSXTKJVZ2TQdBt2HoW8h5o91BsOD
	sr40Hkbi2zp9rpKuDeNg7T8yKr6Jcq31FDK4W1BOzWoFJxZmPtAdSSodjccn3IB+Kj1Uaymwsei
	MvB3ZEHRBcaJetjtGocgy7s631+RtqAP/nKSTxrZCZ9k4SgKthGzRddP+xSjv4g2mBDNZUFhru1
	PJb8r77ccW71z8t+3GIH5c8KGAJ5F3SXcDtiaHUrZAaVy283q6hxuEmT308rVQIr780OgjZkZ4+
	RhGGRDgzF6VDRet9tZfHGjDyWzgYf5OQLskcYoU8OPc4aRNLlV5PGWkkWS20+8lqoN+f3kHOU4T
	KVFyimBAAY1T7kbgbrfwQYg=
X-Received: by 2002:a17:907:774d:b0:c4c:9abd:7373 with SMTP id a640c23a62f3a-c567500bd0emr118601266b.33.1797424277703;
        Wed, 16 Dec 2026 04:31:17 -0800 (PST)
Received: from krava ([2a02:8308:a00c:e200::25dc])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f2722sm5127541f8f.50.2026.12.16.04.31.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 04:31:17 -0800 (PST)
From: Jiri Olsa <olsajiri@gmail.com>
X-Google-Original-From: Jiri Olsa <jolsa@kernel.org>
Date: Wed, 16 Dec 2026 13:31:15 +0100
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Subject: Re: [PATCHv2 bpf-next 4/6] bpftool: Show section of section-relative
 address location
Message-ID: <ayKEk-r44z_kXfcU@krava>
References: <20261216114153.1076562-1-jolsa@kernel.org>
 <20261216114153.1076562-5-jolsa@kernel.org>
 <sashiko-outbox-272930@kernel.org>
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
In-Reply-To: <sashiko-outbox-272930@kernel.org>

On Wed, Dec 16, 2026 at 11:48:44AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] bpftool: btf_loc_param_str() emits +- for negative signed
>   section addresses
> --
> 
> commit 6cf8496b941d6f603b4c1838c2f0d43a42ecb190
> Author: Jiri Olsa <jolsa@kernel.org>
> 
> bpftool: Show section of section-relative address location
> 
> This commit updates bpftool to include the ELF section name when
> formatting section-relative BTF_KIND_LOC_PARAM addresses.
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
> Can this emit "+-" when formatting a negative section-relative address?
> 
> btf_loc_param_check_meta() allows the flag combination
> BTF_LOC_PARAM_CONST | BTF_LOC_PARAM_ADDR | BTF_LOC_PARAM_SIGNED.  When
> such an entry has a section name and a negative value, op becomes "-"
> while sec[0] still appends "+", producing output like
> "address .data+-0x10" instead of "address .data-0x10".

can't happen, commented in previous version

jirka

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414324;
	b=Zm1igEnFQdzGQxlsoWsEbNGuw+GKuinDGckm2lNLyl8vnvJqzve4IgoLwPxzRzxtlvR5
	 ljtvMAlWl9j4eoAP9e+7Qw4u0rMEwcu6yi3cQyguy+av8xOBcxlK2kZFEv1yYY7p86pkU
	 7wyB5fIPm2Jv6j+W0SXUzRSej4XHs71zoT/5tPgCG/A/jXSn9hrRiahrX5Q712Fucb0cZ
	 Vn3JMX/QIydsjVp3u5ABYkvTmDyuQlb2P7Rc1mVI14Dvyl10PY6t9a8Alwn0tTK/i2HhY
	 ksWWKF5ynqhndUQ2FDu4tRnFxfHSyUNWrWuj4HYUTbawt94H09xFeqFNzTWacIkR1DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414324;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Ru7wpn04Arf/TKNw9gpXPwBJh5DATcbWJ7WyRV/28VY=;
	b=OgKKAzSQA6hi/jrjlFAAPeo0QYjwdm6hezchul6tLsZ014gVbOmeXt/IZzEt+XY5Xr9l
	 TmmVFIpJiTYLgWhqecFRFWNj2zxbclNRGEhxmNDYEJc8iPttBcTm32Jcl26/hbvBymQMS
	 cIfzhTvxUbZF+iOPe7faEVTN9LNcwOYrBuGEINDY008d3anhcDvWLeGEL7eG/8j5+GLrZ
	 hhh/YrQRdbVNwd+9QTV78gI7lPyj4uG2c3zANxy+QGuiEr5aG2pYnrPpMPKHmRf//1Tsx
	 KyjEsOCu+qdsB0kqHy/QfTNsMCbbqk+R59PKCiWHLCwiyKF5zXaeOX0xWJmdGmL63+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tx5fSJvn;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4510A606A31F
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 09:45:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4510A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tx5fSJvn
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a358881793so1059029f8f.0
        for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 01:45:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797414323; x=1798019123; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ru7wpn04Arf/TKNw9gpXPwBJh5DATcbWJ7WyRV/28VY=;
        b=Tx5fSJvnzfITHeM54VC87EFH27ItVcLiCVkcGgfrEWkBOyak5j0/7r9maxxCKRRkAC
         EKndoPtxKibMvfjZuBW+fMztV4q/xo30eyO/0Tdm0BjFeMgs3a0nmTC0cYK7pjE+75+x
         3GMZSRoYxf2pQKvLfCEb8iAp8YrfxYhMKjlPByoV1J63GB2b+SOj07rR9WHY1la2s1PS
         tGD2wkQBVVN/WdS2cauwmKt4giIzyI48zeYy8cZ6x1FWPqYq53/NKhY4PqOrlRYRL5E8
         BDDqD3U3hhudUzj1XADnO0iwnlgeQXtQpmvrwT9gr2FaZsTYPsi7BOfm28TJuPVIC1/I
         414g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414323; x=1798019123;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ru7wpn04Arf/TKNw9gpXPwBJh5DATcbWJ7WyRV/28VY=;
        b=PU27QYM2y99Wiah4KB+ZJ8UetO3X1PrHnG/huObDgnnAvNS72GX/A7lHwOAVYEIooQ
         fQ1dGSM+u0k7AGx+vAtmWTiu0pk/7jugdd75qfNRde/xW3Cpo6eEdmyH0aikvtNILQKk
         Q00euSzZp6rwTBTyy637GbY3yFwsJBGcjYE2J5q5MEEsQYHVEvlV6CpjSUApMGqbpi/m
         LRzU8Mm9jedOPsSd7+kM2PQfjIpOw+WEd+vK3skzTe6kmJfB1jJZ4uhFyYCeVmLTZQnG
         y+awQH9tc1mBXHmL5UERP1RXt13TeWOgk7DWy/Vms1BRAIVFHBkYVZK6083qpWIV1h4m
         szuQ==
X-Gm-Message-State: AB4q+uGxqU2nHJqU6QAVfTOLoFLcvAmZoc+9qWpEDzfs5isHJQDXUdJS
	7CEF9pAGUf1T8mV8W7kNd7SGfMuzVpu4gWJHqSUpCRq7HYIgg9Uk3ndWa0pvkGjA
X-Gm-Gg: AZFdTZfgHssooDfYv2aZuNK8Z+TZaZPrL1BW3btOScAtWOMzudzpWiC+aFT8RhmLqP8
	CfLkx9AKNDLyHFJm64HTtdstT8fyPaXUhEp3Daq/n1if75IGq3r9f0b8aogWZgpCq5YTyIwi9Y0
	bAhFUvbUBkurMAXdfgSX8HVFVGSc48H/MsIlR7vEo+aaz7gTDGx0vQsuqzLNqaNEdniXzYTYibS
	+cV5lJoW6G6CX1HbeYnEcHz+p6G3TlZox79ng/52+m2xFm+gAMyMZVQ8nYKY3QhH9CJIsgn0CoA
	92nsRXxahxXpd+sVm3yRM1VsY+29iOT5t4HRRC8Ql64lz2QMfyEsx9pItXow50Be4KS0zOor4PF
	BeAVW6+Ueflg9W8SM0PGyHWJe1WqD0XrXlUnmUKk3B+CECCb1kjPaJdmvroB00xSfvpfpHQG20X
	cy++T+3XYX0KO1Hujx0/tQwB+dGJ9+cP77eP6ILNrjeueWeYddLf247RlWwSMnsQ1vhXOq7+Wq7
	WuZFzL14EvcFzerAV5DDeOyNcRxuTHWMmBI74+AEJdrRd5uwJ3XO/M+n9hfnldslSty0sllijNG
	he5rCPKldJEBnECQPhVs3+c=
X-Received: by 2002:a05:6000:1a8b:b0:492:b1c5:6db4 with SMTP id ffacd0b85a97d-4ea5c13c731mr3468323f8f.26.1797414322555;
        Wed, 16 Dec 2026 01:45:22 -0800 (PST)
Received: from krava ([2a02:8308:a00c:e200::25dc])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e7f7sm4329675f8f.9.2026.12.16.01.45.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:45:22 -0800 (PST)
From: Jiri Olsa <olsajiri@gmail.com>
X-Google-Original-From: Jiri Olsa <jolsa@kernel.org>
Date: Wed, 16 Dec 2026 10:45:20 +0100
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Subject: Re: [PATCH bpf-next 2/6] bpf: Allow dereference of
 BTF_KIND_LOC_PARAM address
Message-ID: <ayJdsFJUGKa9An9A@krava>
References: <20261214213350.856157-1-jolsa@kernel.org>
 <20261214213350.856157-3-jolsa@kernel.org>
 <sashiko-outbox-269506@kernel.org>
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
In-Reply-To: <sashiko-outbox-269506@kernel.org>

On Mon, Dec 14, 2026 at 09:43:25PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] bpf: Fixes trailer cites 33c5a3278bdb instead of a3df11403e8c
> --
> 
> commit d070ab1cda43f5da86b9ec9724d843414b81ed67
> Author: Jiri Olsa <jolsa@kernel.org>
> 
> > bpf: Allow dereference of BTF_KIND_LOC_PARAM address
> >
> > The BTF_LOC_PARAM_ADDR | BTF_LOC_PARAM_CONST location describes
> > a parameter whose value is an address. Many inlined calls instead
> > take the value of a global or static variable, so the parameter
> > has to be read from the memory at the variable's address.
> >
> > Allow the BTF_LOC_PARAM_DEREF flag for the address location to
> > describe that, so pahole can emit such parameters instead of leaving
> > them without a location.
> >
> > As with the register dereference, the size is the size of the value
> > stored at the address, so it does not determine the number of value
> > words. The address is stored in one or two words regardless of size.
> >
> > The section name is allowed for the dereferenced address as well.
> >
> > The 7.4 kernel rejects the dereferenced address as invalid, so BTF
> > generated by newer pahole that emits it fails to load there. Allow it
> > in 7.4 as well, so it stays compatible with such BTF.
> >
> > Fixes: 33c5a3278bdb ("btf: Extend UAPI to support BTF location (inline site) info")
> > Cc: stable@vger.kernel.org
> > Suggested-by: Alan Maguire <alan.maguire@oracle.com>
> > Signed-off-by: Jiri Olsa <jolsa@kernel.org>
> 
> [Severity: Low]
> Should the Fixes tag point to a3df11403e8c ("bpf: Verify BTF_KIND_LOC_PARAM
> vlen, flags") instead?
> 
> btf_loc_param_check_meta() in 33c5a3278bdb ("btf: Extend UAPI to support BTF
> location (inline site) info") did not validate p->flags.  The
> switch (p->flags) allowlist that rejects dereferenced address locations was
> introduced by a3df11403e8c ("bpf: Verify BTF_KIND_LOC_PARAM vlen, flags"):
> 
>   Fixes: a3df11403e8c ("bpf: Verify BTF_KIND_LOC_PARAM vlen, flags")

yes, it's better, will change

jirka

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496411;
	b=uLw6RqvvLRm6pJAh8lFtws1Ip2yDEPX8bOGBEGy83pyY+waUh5YD9+XRiBuyuFOH+fCM
	 Lh/yVjldueoYtmE/ja3MBFGMi6UJOeRUFwz2zPRZxq4ZVRmzhAAL17NfOpwQ7ixHk+Nyr
	 u58QeG7ixw/H+89STZ+hFfISViOIIo13LInnPOWsD5myYqBERwsiF9n+SJjhIY+cXGxxm
	 /k/fBCDA+g6PuKBN0sUGupjt2mTe2sGT8BGVHFtbB6xRMNt25F0cvp9QFC6Ah88OOayXy
	 a7lPQC/yICCnamkqZsLbuLck7/VOVKgqxQ82R7JFUO+zquyxR6O4f5STiWpxQWdKx/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496411;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=XBNFBQgZNfUC+Pouf05s81ck4IBcErl0rYe/SD7IsvA=;
	b=RLp9XqHadP09csQbtue1EA4/xp78FFvN5iBZZl0oDgmr8oG0tJwK59NHfd0gHdX/CnXI
	 5UTRvWDOx1yWbT7HIT/uu3jqXcxuyQHXfn54kMxMl62zBdWJ7QNXC45DhN0CT7mCF2nFk
	 Be30fsZXlcjMI5ydmPTZ4gsPimassnkKA3RZ7mV3O/dY10GfpmMk/lztTsKtkX4QbGVfa
	 w5whVZ7AIbhwVML3ntbw5qeAnrb/Mzob6ZndbSG1URUjfydS9uwnNs1V/73VNjRRypdmW
	 0XzvHJcldyqZOszM19QX2SBUbRD53+lfCiU1Cy3vVqQPqtGelFjVHpqEPfhgN2vEeMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zrje86Fg;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75618606A682
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 08:33:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75618606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zrje86Fg
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso2968215e9.2
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 00:33:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797496410; x=1798101210; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XBNFBQgZNfUC+Pouf05s81ck4IBcErl0rYe/SD7IsvA=;
        b=Zrje86FgcHRd1rbed9bsn5C/SYSSWL55xUOdWj+Xrd1tLYg2lEbBr1wYBqQYbs8Bov
         jAHfesRSempcWjY/82/W2rOa4sRg1aYKZ6rJS6K8HnxHntwTjiWYly05U+Umzs0lHFo/
         NJ4tWhbmQZvZ+N90170fw7jfSdZDfXiR7hvPLvqA8mh/IGuih7PEZnS6Us4qFxQl0mSK
         FCzzbq4sy6kDZhaxNeiv/W8Zu9pp2N/d3IdeY9KOXaycJvV2qs/kXahClE+tLXezQT62
         nyAKWmmmaTVQGBKQ6wP6TqKC3w3+W10PFAPdlfy2xwQCegWchmMogYcf2FZLiyNLBt9w
         PYWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797496410; x=1798101210;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XBNFBQgZNfUC+Pouf05s81ck4IBcErl0rYe/SD7IsvA=;
        b=DI831ybA7hOLfh1UhAUqB6SDW2bF/OtrQd3zzFdgjasDPOw3gDXTFiLWN6QAgRVuxS
         Kn+w5Uuxb92GUel4Ek5nFlwvzW9olnBrZCmRvjFPt6HG5nZ6Rse5ZZ4RR10k4AdkqZmZ
         9m5xJis9Ct+41DepIrKVINQ7PaM5IOoK3FBW0ZrLKoaTIp9DCvqJhsdWLYF+rwMdm8ZA
         ow8hMywUnUbYhj3yJmFNaVu1eySm4QYsX0golUFOzWFpDi1ztfadSFuFfP4HO50iIGQw
         PSBa1GosVVb4c6gpZaSGHmvK3//bX4Nm2PjM16b9Pw0dQz2+llWxgOSzWYJ++SNOr42b
         yFYA==
X-Forwarded-Encrypted: i=1; AL+hErEmT8YZZSqE3S7hLA0S2cpXaP1xmkXdfT9IpWKclFIfsl3YzcsWeurgu3JjzKfAsz3XoNU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFGY6FEWX5xoF695eo7sHoW4JtbmYgPhNm5UBzmXxxm6e4nhEYZ
	uh1mylr12WQfUr0Urltaao4TIW0dPiz3ISfvM3t6gS8vVXaBas0KGMk7xAxW9t9K
X-Gm-Gg: AZFdTZehEHDNJpDqbiEHw9EbKejtQmhhcHlVmQIG+juSrgNW01BO267xBs51zqV+n+h
	ZmQ1uQ8p0LKCXYXeH25/6je4IkKQk2HxcR/jQurcpsZYIrRXAS7BUFfM3/uCfLd4hpmhgQV46FL
	T+uFUrCr2qZNZycVkE2d3rhUCRG6eCpvsc8603RMSub0D0jeosJjsEt4CR3zPOUobqI7ak8n0CO
	pGN4ZNmMAIDEPxY8zFO6a/oN4+ah/+JxQpqMczbcN8QRXyDxzvTAgO6IBtpXT24QzqikN2JEkYI
	hhCSvBfryQ/tjDeSjMUN5XivNq5ArlwIHLU9OIfZ5OUocKIQ1cpdIK5RVVnqWk7NX+EHQey5Iwu
	rgnuCYg3HVD54b5Wpl2/E6fL+1083yckpCx3ZQCSJ3c7tJRwor33D71XzCcJt8zAYV4x3TZNO05
	nuE7HavCkHxF2qIfZ6dUGgZshwFslnSKH0KTQ9WdE7o/L8cKBQ6lFbT4xhlsdFN0LcL9QJq0zoU
	d039Kxhd8pXQgGy+ksnLDzEETtpTLcNwHmrrYYbE0nMMDogd0kY85m/gT1g4L283Qwms/2IhTqU
	QuH+VYJMiLjiGwYHEhIYI8w=
X-Received: by 2002:a05:600c:a295:b0:4bd:867b:6940 with SMTP id 5b1f17b1804b1-4bd9e0fdd70mr14286145e9.12.1797496409524;
        Thu, 17 Dec 2026 00:33:29 -0800 (PST)
Received: from krava ([2a02:8308:a00c:e200::25dc])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcaeaasm158875005e9.10.2026.12.17.00.33.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:33:29 -0800 (PST)
From: Jiri Olsa <olsajiri@gmail.com>
X-Google-Original-From: Jiri Olsa <jolsa@kernel.org>
Date: Thu, 17 Dec 2026 09:33:27 +0100
To: Alan Maguire <almagui@kernel.org>
Cc: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Alan Maguire <alan.maguire@oracle.com>, bpf@vger.kernel.org,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Eduard Zingerman <eddyz87@gmail.com>, Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Quentin Monnet <qmo@kernel.org>
Subject: Re: [PATCHv2 bpf-next 3/6] libbpf: Add btf__add_loc_param_opts
 function
Message-ID: <ayOeV1pqKysVwEu0@krava>
References: <20261216114153.1076562-1-jolsa@kernel.org>
 <20261216114153.1076562-4-jolsa@kernel.org>
 <71d43758-f5a7-44ed-8551-a66b9bd6895a@kernel.org>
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
In-Reply-To: <71d43758-f5a7-44ed-8551-a66b9bd6895a@kernel.org>

On Wed, Dec 16, 2026 at 03:11:38PM +0000, Alan Maguire wrote:
> On 12/16/26 11:41 AM, Jiri Olsa wrote:
> > The BTF_KIND_LOC_PARAM address can have a name, which is the name of
> > the ELF section the address is relative to, but there's no interface
> > to set it, btf__add_loc_param always adds the type without a name.
> > 
> > Adding btf__add_loc_param_opts function that takes the name and
> > flags in the new struct btf_loc_param_opts. The name is allowed only
> > for the BTF_LOC_PARAM_ADDR location, which is what the kernel accepts.
> > 
> > The btf__add_loc_param function stays and adds the type without
> > a name as before.
> > 
> > Suggested-by: Alan Maguire <alan.maguire@oracle.com>
> > Signed-off-by: Jiri Olsa <jolsa@kernel.org>
> 
> one small thing, but LGTM
> 
> Acked-by: Alan Maguire <almagui@kernel.org>
> > ---
> >  tools/lib/bpf/btf.c      | 52 +++++++++++++++++++++++++++++++++++-----
> >  tools/lib/bpf/btf.h      | 13 ++++++++++
> >  tools/lib/bpf/libbpf.map |  1 +
> >  3 files changed, 60 insertions(+), 6 deletions(-)
> > 
> > diff --git a/tools/lib/bpf/btf.c b/tools/lib/bpf/btf.c
> > index 189d0496db3b..b94d9ef8853e 100644
> > --- a/tools/lib/bpf/btf.c
> > +++ b/tools/lib/bpf/btf.c
> > @@ -3414,25 +3414,41 @@ int btf__add_decl_attr(struct btf *btf, const char *value, int ref_type_id,
> >  }
> >  
> >  /*
> > - * Append new BTF_KIND_LOC_PARAM with specified size and flags.  Values are
> > - * added via btf__add_loc_param_value().
> > + * Append new BTF_KIND_LOC_PARAM with specified size.  Values are added via
> > + * btf__add_loc_param_value().
> >   *
> >   * - *byte_sz* - size of the type, in bytes (1 through 16);
> > - * - *flags* - combination of enum btf_loc_param_flags values
> 
> nit: since flags are not optional, should they continue to be a parameter rather
> than an opt field?

ugh.. good catch, it was merged, I'll send follow up

thanks,
jirka

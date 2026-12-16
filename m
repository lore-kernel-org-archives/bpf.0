Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424272;
	b=sWQsRuDvA6Btat0B6dOi3i6oommB+awX+MhXjwex/wFRk/E/6QbAom1GBrB8HYz5OC8u
	 oXSyjVuwKsR1jGidsuH0RFO3X+z+yB/WBYIJ7CQx0P/xR9nMAp8lFs11ZU+I1b8IuYBSx
	 FWVNoSfy/LQqZPEkQL/j8UQvts56Vt8qJwbnY7H3P5ie/rWIq0IDddNwhLcqDSTuIFqR3
	 r67oFJ29fOK4l+W1KzRTHkfr1FbX3KwAXs/W8L8fIU0BLG7prd1Vcf28K1GvizJoW0TdE
	 vguyix7zXSpl0Wk8NGlidgPTeoazZPWI3bMreqCqtt0Er8ybcxIXdygQy9FVPLDmZLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424272;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=AbtCb7RvGNRnpZhf5R6gBplxgmz9Ygsc7uXhQb6tAZA=;
	b=4vqB2EXWY+0rbNLgLES7EglF/Qqq2TYNuvJozUXnDkHk7OeK036R3TD/aBXMZyfcTZDx
	 g59FB/T8zmaBvWzVsX3XzzKgDc6vkqox9d6eWQY2EHAQuXF+l9EQEr9+B4fLP3yCoYxgR
	 app8XGapsTnSrrYME0ODyzVkKaF3r3HMwgqBsr7Dml375qKj6YUeAHS9VsCn/1xoFpWHp
	 3v5vcdnqmNq3jLRWCwiEnuZdf0+ei/WSda3WlqDjscx82Nlv2Wbh8lArGj4OBvbvRO736
	 JGU71JjbGN0wC59qjQ21TO7dCMZRQvnjM/SdaiFrPYQifg/55yvAcpbH+jTqOC/ZwuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Oc8zMG5j;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8381606A31D
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 12:31:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8381606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Oc8zMG5j
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-49d05d51553so14110235e9.2
        for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 04:31:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797424270; x=1798029070; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:date
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AbtCb7RvGNRnpZhf5R6gBplxgmz9Ygsc7uXhQb6tAZA=;
        b=Oc8zMG5j3wglHzpRXGQHv4NoERNeBTUYPcS73WpGumFYnB8QPcYPmMCpolNrrcLBx7
         LqN7j+9+2JENrN93orDc7tsrv4o1UGHjcNlf/VpnxZRvsEvL8h74zJ/xYaP1oFn1x34j
         hgWegYVUHikjJHMZADCFq8zyOel/yT7UXIIlLLA9xI+zqSCtAE1FSKs1jylc7DkuUmZ7
         RG14J24Oxxd9iAD/Bj4Mm9ubmsGzBKyRqBq0A5be3rwBZTXLdKizBMZn3iu6GmBDXRvA
         uZfGwR5ERmdeUp+jfFWHBQ2Znd7n5NtwF/IwxFhO/KKqz+4t6d58ooMISP1S1PNBoki5
         fHUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797424270; x=1798029070;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:date
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=AbtCb7RvGNRnpZhf5R6gBplxgmz9Ygsc7uXhQb6tAZA=;
        b=NoPIP2ppCu2myKK74+uHOx4sLTg8RXbo9DeT3XXjuHeawuGfqVhCiV77w4fk/id/fG
         O+WaznI1EJyldosgW8Jq4bqRyuIdzCJaYFGvAi0yI3uWhnk8bwybqQnS1oWmGy7sU2dh
         y4wKrJZTzxnTdKI8pQ3u4iBsksHpDe6pYfugkiusBs9+BszUQfnpduDmO6q+eHgvSo4y
         3x8oTsAq9/xCwdvn8KVyeZ92Ql5xrzGWtnzPyzTIbvneuOcVoqpnZOFFeoFVtnut8k56
         u89wgrwbEFlnPSeHeXibQ+PZ9K9aDwDfA4OnPWNdnFpPLBZOO/3s06VpnOA/cebiXdQB
         TU1g==
X-Gm-Message-State: AB4q+uF/F8b2BbcUR5YO/o5iLRxgOwq06kGsx2cy6AvRq4o5jTuZBUxO
	1yZU96ydsNI3mwNdFuRVjZPYzRPYId8sDn1ccET2dQGWlbzttJkIGsoN
X-Gm-Gg: AZFdTZcKivP4balqu3OEpX/aKLMYE7GQbEub2IVxR+/gP4zUgRf41k73xPaeJlMHwz7
	PQSbS7ioKk3Hp8oX+Na24M0PzYxcSdXT/wTe+MPmxUTqRUSED1NYCJv1S4LCXOTFScrAfIi85/w
	06nmRVSpmZQOCZHMPfmq8wbFc6SW+KBwIsZv0SBcwyZ17HYGEoldYuEk6BPn4OQcRki+RJPPVxf
	JCb+ttDsEZd8RMkibQ6m6yRvXQmJI8YlStqEinxGnjssxbJWH0WbPSVhVVMLvnJuJf4r5odOKH3
	tNboME4OcazFM405/8mWDDql8om8PzzNJYxVbyHnzSN5A4xCtADpa4/tt87D+yGPSYYIUt1uojh
	lHBX2ub+m+T37+6aeg0pD84rSkhaXx62agFiSnh+yc/aibvrlktfigKyYLHX+p9nPgCNrG9ZFec
	RQi18/feIdcyuGfHGnUk6acTDjTppTmxcBOKHveiAyk9lvJTso4LcBKg8KSZKvogVEUTBCFBh91
	ryuK7It2snlLNwAKyd93lmFq16eMtuHKUPSj8SRCiGTl3Qcgmwx9LEnO3WI3tGVu31ZspTORbLi
	y0yznyMTnGWwUW9bkbdT3Eg=
X-Received: by 2002:a05:600c:4f86:b0:4bb:e992:1ddc with SMTP id 5b1f17b1804b1-4bd936d290fmr45366555e9.31.1797424269946;
        Wed, 16 Dec 2026 04:31:09 -0800 (PST)
Received: from krava ([2a02:8308:a00c:e200::25dc])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e75a6sm5187541f8f.52.2026.12.16.04.31.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 04:31:09 -0800 (PST)
From: Jiri Olsa <olsajiri@gmail.com>
X-Google-Original-From: Jiri Olsa <jolsa@kernel.org>
Date: Wed, 16 Dec 2026 13:31:07 +0100
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Subject: Re: [PATCHv2 bpf-next 3/6] libbpf: Add btf__add_loc_param_opts
 function
Message-ID: <ayKEi-3b2qhk9Mmt@krava>
References: <20261216114153.1076562-1-jolsa@kernel.org>
 <20261216114153.1076562-4-jolsa@kernel.org>
 <sashiko-outbox-272932@kernel.org>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-272932@kernel.org>

On Wed, Dec 16, 2026 at 11:49:15AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] libbpf: btf__add_loc_param_opts() sets name_off rejected by
>   kernel
> --
> 
> commit 5988212d9cb08858db35078b4062bd045352ad83
> Author: Jiri Olsa <jolsa@kernel.org>
> 
> libbpf: Add btf__add_loc_param_opts function
> 
> This commit adds btf__add_loc_param_opts() and struct btf_loc_param_opts
> to set an optional ELF section name on BTF_LOC_PARAM_ADDR entries, while
> keeping btf__add_loc_param() unchanged.
> 
> > diff --git a/tools/lib/bpf/btf.c b/tools/lib/bpf/btf.c
> > index 189d0496db3b1..b94d9ef8853ef 100644
> > --- a/tools/lib/bpf/btf.c
> > +++ b/tools/lib/bpf/btf.c
> > @@ -3414,25 +3414,41 @@ int btf__add_decl_attr(struct btf *btf, const char *value, int ref_type_id,
> [ ... ]
> > -int btf__add_loc_param(struct btf *btf, __u32 byte_sz, __u32 flags)
> > +int btf__add_loc_param_opts(struct btf *btf, __u32 byte_sz,
> > +			    const struct btf_loc_param_opts *opts)
> >  {
> [ ... ]
> > +	/* only the address can have a name */
> > +	if (!str_is_empty(name) && !(flags & BTF_LOC_PARAM_ADDR))
> > +		return libbpf_err(-EINVAL);
> >  
> >  	err = btf_ensure_modifiable(btf);
> >  	if (err)
> >  		return libbpf_err(err);
> > @@ -3442,7 +3458,13 @@ int btf__add_loc_param(struct btf *btf, __u32 byte_sz, __u32 flags)
> >  	if (!t)
> >  		return libbpf_err(-ENOMEM);
> >  
> > -	t->name_off = 0;
> > +	if (!str_is_empty(name)) {
> > +		name_off = btf__add_str(btf, name);
> > +		if (name_off < 0)
> > +			return libbpf_err(name_off);
> > +	}
> > +
> > +	t->name_off = name_off;
> 
> [Severity: Medium]
> Does the kernel accept a non-zero t->name_off on BTF_KIND_LOC_PARAM?

yes, patch 1 allows it

jirka

> 
> btf_loc_param_check_meta() currently rejects any non-zero t->name_off
> before checking p->flags:
> 
> kernel/bpf/btf.c:btf_loc_param_check_meta() {
>     ...
> 	if (t->name_off) {
> 		btf_verifier_log_type(env, t, "Invalid name");
> 		return -EINVAL;
> 	}
>     ...
> }
> 
> Any BTF built with a non-empty opts->name will fail kernel BTF
> verification with -EINVAL, and Documentation/bpf/btf.rst still requires
> name_off to be 0 for BTF_KIND_LOC_PARAM.  This also contradicts the
> commit message statement that the kernel accepts a name for
> BTF_LOC_PARAM_ADDR.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261216114153.1076562-4-jolsa@kernel.org?part=1

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424286;
	b=f7F++JVoOpMuBntCO/DVi2ss6AyEK+Ttr7Ycymvcafu6HLcDv6nqUYmWPPGjsoadlsGk
	 cuNAzIXKT0OXLcAXHbcVifpq6d+vuhD1SOwV7HBnaBXkD2uzMHM1XePWOvAuObGP8C4AI
	 uFpmau1lxvf+tAm5PwjosuU8NMUI3d9Lktmii3UEFqJPlJpju7dzema0eAj7eKWXlZvIu
	 JXxcCiUeunM8dqaRbY6php0y9QPyUfSiY8xDIj0o5LlTLYwGUZfV72TkZ/iLY8cgXUevi
	 7VK47MC2eIZzmDzAob8XVtVkuuE4IQhJN8yabELfT08pEpkrXK37ZaHqtvAra66LH3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424286;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=NfWG04Ycar1ZddMEDb4Y0kwm642PsZdwjsV8CHnSqB4=;
	b=1FPDrtGk9ks+sPQl9/dxyUGMlJFGZIImx5gj4cA7ADPryuwHCn8tEi20XDJmYuATznFF
	 /Q6JCLuA2z+5oROeHUjSSEyNmYYs79OcsWphXIOY0OAixQ0QeXiVzAMBu2l/QH5UvitDC
	 wayPfFazedlkv4R0SOJ8ov2NJ68UHXltFCr8/WaNs63eVTgTrEa6XPx/8ML+GBdktyWG5
	 rqnCi/Hw/sQOJSnAjzP9/Z0WrqsvjgbR+D7TJpdG2rqTIuGOUGVOQyxwR0+i1cgR72+Au
	 1i9VGlkMEErxAji4uo1ZnXrEKO4JxokSz6d4YuHZa3SYyu6viXGyR21ijwCCs7Nwevw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MlzzRz6W;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C281606A31D
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 12:31:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C281606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MlzzRz6W
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so15518245e9.0
        for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 04:31:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797424285; x=1798029085; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NfWG04Ycar1ZddMEDb4Y0kwm642PsZdwjsV8CHnSqB4=;
        b=MlzzRz6W1odbWcDCumr9glHp00CBe1e/UtYgU+0Tr8lJUrG0AHWVp4QnR2gKiUnk5/
         xgyIQsJ69kFJY0ZFcv5hS9k/OGr900edqaHr8E8wqhsM9t7xZcqVdUwOzPdfgX8gUccC
         guPc+zRAKUoJLy0Mt3Y7RofYAcg49R3ADfdG10W8+bfKFGSSMMkwkJn29wR3G5CaBtSP
         A2dFKLGQ23p1cdg0tWCUQhy22+Bgp1jGD+i/fAg9KUlJm0M+Hxa1cwjDtvO7Y+lTVgJo
         5emfidny/7FJZC0ib58BaqKuCNc8rtiC61XAfXf/7rhKva90fKz8fC7VnfINMfzmumcI
         VskQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797424285; x=1798029085;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NfWG04Ycar1ZddMEDb4Y0kwm642PsZdwjsV8CHnSqB4=;
        b=CBaQPj9pViq8/Cf7C/DpxoR8YOSh02RRXOTA2HwOpJvoAx9z5KjxY5TupwRFAZvMXS
         MUf2fJLLq0vynE9NT/Wuc1hObm/+Ia7ghHkJUHr70FtRK1QrCSi4OLdhRHOvqG1DZoQN
         Eh2huavkcGnVdBdwTar0Yn4w6OdMylRRWvLHcliVMtPqWTH6Vvgsk0LvE1iLCvn4iwr+
         XmWYl2TlYkLogmUE3Qd0oAmzw1iDTGUzRTmlcvV5sRe5BY9Ybtzndehd4woarQwnOQ6j
         MOkAMYJYWQbSiOJJwZNDCKuDgfZOU6HP8lJuEG6KETO8+/Yqu5WAjncnqCCRl7gVJq/t
         YE5w==
X-Gm-Message-State: AB4q+uHf/xb66qg70a1TX0yxmVV6GBUQSS55M2aIIacXWV5xeDm7sEho
	RMLZF9vOZ0+9xlHLGN6CrStcsMrPpLbHojJOQ1gSGuxGMexoAx2GBbvPGaxnWUsP
X-Gm-Gg: AZFdTZcdfy19Fh+oxUEyawS0w2Xlf0Xb4emAfR1GxofSwheZRjWTNnoouQuEb4fXUKw
	FEJ7YrpHLEgnnbJggyYIAH74Vxc7mQKU6tVWr4tns6EvxtFhvLwBgBpYlpi5TBylWuM/zqUs+4f
	g0F3TrT0GIoLJ2Tq//wgpjzthf9Z3gN+YlumXHXxxtjCFiFb0KBeHit0USmEcDKA2Min0CH36Kw
	1dO5z/96AoZmzavTxYFRodMq2KBDJAb+9ejJqrCcwBuoLPDUMVtoF9S6+UeXU8YA4w08RrBsv1y
	upmCyPY5DbTbPWFJqzEd9NaFNsT/4EMt+i10a9Oljnlr1qt2ByRN/rNF9mlkjfdx3+l/bX+esyH
	Rw6Df7LTqQMBnlaqte7tvJqHGjxBwVLTeVdm0xqEgLAzClggEEHO8liKLjYdRFNlrOo9kh4xqbf
	+2cm+GQxBE9uz3ryUoVRYlSjA6/wEEN1RoR/bPnXJlJyNk2CmBl5jsZ0//ypG/MIjOnY7YL8kRr
	PE4I2jZXgYSaxwawF3bOEGSSvCBet45UVSUTVGY9JK7wNm1YOdrda/TXWYKqO64l3KuxvQcuVCq
	vgJOgRc1QPWUGMvDG4dR3t4=
X-Received: by 2002:a05:600c:3492:b0:4bc:309e:7353 with SMTP id 5b1f17b1804b1-4bd93cb7110mr40684055e9.8.1797424284626;
        Wed, 16 Dec 2026 04:31:24 -0800 (PST)
Received: from krava ([2a02:8308:a00c:e200::25dc])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897b5d08sm139737635e9.14.2026.12.16.04.31.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 04:31:24 -0800 (PST)
From: Jiri Olsa <olsajiri@gmail.com>
X-Google-Original-From: Jiri Olsa <jolsa@kernel.org>
Date: Wed, 16 Dec 2026 13:31:23 +0100
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Subject: Re: [PATCHv2 bpf-next 5/6] selftests/bpf: Add section-relative
 address to bpftool btf dump test
Message-ID: <ayKEm1LBy-53g9ZK@krava>
References: <20261216114153.1076562-1-jolsa@kernel.org>
 <20261216114153.1076562-6-jolsa@kernel.org>
 <sashiko-outbox-272924@kernel.org>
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
In-Reply-To: <sashiko-outbox-272924@kernel.org>

On Wed, Dec 16, 2026 at 11:47:48AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] selftests/bpf: mk_loc_btf() fails to build due to missing
>   libbpf API
> - [Medium] selftests/bpf: test_loc_dump() expects unimplemented bpftool
>   format
> - [Low] selftests/bpf: mk_loc_btf() uses named LOC_PARAM rejected by
>   kernel
> --
> 
> commit c1ce2f88040212a67814f9cb1a82b1047abd1d59
> Author: Jiri Olsa <jolsa@kernel.org>
> 
> selftests/bpf: Add section-relative address to bpftool btf dump test
> 
> This commit adds a named BTF_KIND_LOC_PARAM representing a section-relative
> address to the bpftool BTF location dump selftest and updates the expected
> dump output for LOC_PARAM, LOC_PROTO, and LOCSEC.
> 
> > diff --git a/tools/testing/selftests/bpf/prog_tests/bpftool_btf_dump.c b/tools/testing/selftests/bpf/prog_tests/bpftool_btf_dump.c
> > index 3600e7eff992a..8ba540d18ce13 100644
> > --- a/tools/testing/selftests/bpf/prog_tests/bpftool_btf_dump.c
> > +++ b/tools/testing/selftests/bpf/prog_tests/bpftool_btf_dump.c
> > @@ -202,6 +202,10 @@ static struct btf *mk_legacy_arena_split_btf(void)
> >  
> >  static struct btf *mk_loc_btf(void)
> >  {
> > +	LIBBPF_OPTS(btf_loc_param_opts, data_opts,
> > +		.name = ".data",
> > +		.flags = BTF_LOC_PARAM_ADDR | BTF_LOC_PARAM_CONST,
> > +	);
> >  	struct btf *btf;
> >  
> >  	btf = btf__new_empty();
> 
> [Severity: Medium]
> Can bpftool_btf_dump.c compile at this commit without the libbpf API that
> defines struct btf_loc_param_opts and btf__add_loc_param_opts()?

patch 3 adds it

> 
> In tools/lib/bpf/btf.h and tools/lib/bpf/btf.c, only btf__add_loc_param()
> exists, and neither struct btf_loc_param_opts nor btf__add_loc_param_opts()
> is declared, implemented, or exported in libbpf.map.  Building BPF selftests
> at this commit fails to compile and link, breaking bisectability.
> 
> [ ... ]
> 
> > @@ -239,6 +244,11 @@ static struct btf *mk_loc_btf(void)
> >  			    BTF_LOC_PARAM_SIGNED);
> >  	btf__add_loc_param_value(btf, BTF_LOC_PARAM_FBREG);
> >  	btf__add_loc_param_value(btf, -0x20);
> > +	/* The address relative to the section, stored in the type name. */
> > +	btf__add_loc_param_opts(btf, 8, &data_opts);
> > +	btf__add_loc_param_value(btf, 0x40);
> > +	btf__add_loc_param_value(btf, 0);
> > +
> >  	btf__add_loc_proto(btf);
> 
> [Severity: Low]
> Does encoding a section name in BTF_KIND_LOC_PARAM.name_off match the
> current kernel BTF verifier and specification?
> 
> btf_loc_param_check_meta() in kernel/bpf/btf.c currently rejects any
> BTF_KIND_LOC_PARAM with a non-zero t->name_off with -EINVAL, and
> Documentation/bpf/btf.rst mandates name_off == 0.  This test encodes a BTF
> format that the kernel currently rejects.

patch 1 allows it and updates btf.rst

> 
> [ ... ]
> 
> > @@ -433,15 +445,17 @@ static void test_loc_dump(const char *btf_path)
> >  		"[7] LOC_PARAM '(anon)' size=8 flags=0x6 vlen=2 values='address 0x123456789abcdef0'\n"
> >  		"[8] LOC_PARAM '(anon)' size=8 flags=0x2 vlen=2 values='const 0xdeadbeeffeedface'\n"
> >  		"[9] LOC_PARAM '(anon)' size=8 flags=0x39 vlen=2 values='*(fbreg - 0x20)'\n"
> > -		"[10] LOC_PROTO '(anon)' vlen=6\n"
> > +		"[10] LOC_PARAM '.data' size=8 flags=0x6 vlen=2 values='address .data+0x40'\n"
> > +		"[11] LOC_PROTO '(anon)' vlen=7\n"
> >  		"\ttype_id=4 value='reg1'\n"
> >  		"\ttype_id=5 value='*(reg2 + 0x10)'\n"
> >  		"\ttype_id=6 value='fbreg - 0x10'\n"
> >  		"\ttype_id=7 value='address 0x123456789abcdef0'\n"
> >  		"\ttype_id=8 value='const 0xdeadbeeffeedface'\n"
> >  		"\ttype_id=9 value='*(fbreg - 0x20)'\n"
> > -		"[11] LOCSEC 'inline.text' vlen=1\n"
> > -		"\tfunc='foo(arg1 [reg1], arg2 [*(reg2 + 0x10)], arg3 [fbreg - 0x10], arg4 [address 0x123456789abcdef0], arg5 [const 0xdeadbeeffeedface], arg6 [*(fbreg - 0x20)])' func_type_id=3 loc_proto_type_id=10 offset=64\n";
> > +		"\ttype_id=10 value='address .data+0x40'\n"
> > +		"[12] LOCSEC 'inline.text' vlen=1\n"
> > +		"\tfunc='foo(arg1 [reg1], arg2 [*(reg2 + 0x10)], arg3 [fbreg - 0x10], arg4 [address 0x123456789abcdef0], arg5 [const 0xdeadbeeffeedface], arg6 [*(fbreg - 0x20)], arg7 [address .data+0x40])' func_type_id=3 loc_proto_type_id=11 offset=64\n";
> 
> [Severity: Medium]
> Will test_loc_dump() pass against the in-tree bpftool?
> 
> In tools/bpf/bpftool/btf.c, btf_loc_param_str() does not receive a struct
> btf pointer and never resolves t->name_off, so for BTF_LOC_PARAM_ADDR |
> BTF_LOC_PARAM_CONST it outputs "address 0x40" instead of
> "address .data+0x40".  Without the prerequisite bpftool formatting change,
> ASSERT_TEXT_EQ() fails on the LOC_PARAM, LOC_PROTO, and LOCSEC lines.

patch 4 adds the bpftool section output

jirka

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797250778;
	b=OdhtalVPUMsZ1EUOL7Nog01jOJvWyJrtms8pZYQwbtFHa5PVE4FAycvPRCAcSlWq9EK/
	 lKExltK5hXv1sFM4Eqwt98uVsBRqJqblszq1u9y8hC+Ofb2133uFQ0KePBkqwlUIoOh9g
	 73x3l2iZxgEmCRu2tdEFcEO6ncUVKN8jY7fyC29IENS/2YBXnx0/nKNk27HcuFPG+zh3D
	 0g+E0Fnm0ptG4XgtZmZFwMMNWatie9zlPgijqXyceBRALX5Kja38uEpWTwTcO/d4mafNX
	 rqpx7we1AyXA60D2rxP3cX6/Zqu6gcN/F/UTbGa67mHbFfvhO+hZxRUszNCc0Fz9t4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797250778;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=SOdNPGqJAlRGCglOw+E38xGuCc3e0AuXkIp/+U6Fy0Q=;
	b=XXddTuDX92y8J6OrKdGC2mjz8sAphB/Ft2wgAUVJ7Vkh+uJw+Jixx2glW5nWuk0p6jKY
	 +dQazy6EWksa9Z3X9+qUHq05BvvHiwof5hD8pCpQNMC3sr7AUXcnwKItAOx85BoNvUUFJ
	 5UYIRKP1c+GBIaslzyWx6zFZ+WJDJc5MHXJi0D7c5tOn8HgD4h3tcqxJwzpX/UJkb7OPA
	 VIO6M/Uyxbkzq6gccmyotOEbTj+v2IZovAgBGxi9xjFZ0OCLlsfL6IUu/APAVaD2opyuk
	 UJEL0Em99ADp9b2QPjU0Jd0XIhK5myqPS3vZqX5PH5O+AXCBlpAQFGDUUSAF63RYeyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B7efC5DI;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70EA5606A327
	for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 12:19:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70EA5606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B7efC5DI
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc1c8e8e73so19695285e9.1
        for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 04:19:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797250777; x=1797855577; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SOdNPGqJAlRGCglOw+E38xGuCc3e0AuXkIp/+U6Fy0Q=;
        b=B7efC5DIoME80NlgMriPPLv2Ie4XpWc55hqwSkNbXV5jV7bmaU5COhPPcqJykXSeK6
         zj8jGi4FJ8bk7bBlwEty8XL+GXiaU5VXgK2MKz+qnYI4OCDXxmRY6TmmvSBo8r/DaUJa
         HgjRIvkw72G/wErD101hALyax5ZyPcPmtVr3v15NfUYApKAeVj467RAfuFC0id58hSMu
         h2ssaCM43hIcnw+7rrUPFmLB02OjUXtBMWZuLJv4B3o70oO52qYb+zw53bYlflvslglO
         L78o0kF0EhqYEpSzfcFtQZpqoDVmktd+JGkgpzHR4NgdyJvIzjLrBCoAf7w0soWDJe2w
         KQgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797250777; x=1797855577;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SOdNPGqJAlRGCglOw+E38xGuCc3e0AuXkIp/+U6Fy0Q=;
        b=TFfczRhHXcat91xucEEuVTJ/p2l7gBIOtw6XqAacDFPR6pHPjRQ4Xo8LmEt2zHU3Jj
         zsbF6wHGCLH1jJjQbxnYivoSurWzYids0qxd6H0wWbs207LNw6aOthAqaex1Z+zy8Q1g
         fQK3IcTfCd5Jz630uXddnSlasXnPRVCPmq0eSOOCA9Mc/uO/JlbJfpRbpAYuWTUYpTWj
         KIFH3gy8O9zxw/qeEI9JJ/dTl06rJCkt1PfVdHD4vIM/Fzo3GBK9SICV5xermqqijmzO
         2xKxlxqg11IuwQSl02/3j+wGsBkGPlhO0n360RU7C7tXWhcmC8tZNOGCyItw5Fc142mU
         mDqA==
X-Forwarded-Encrypted: i=1; AL+hErE7Xc/Fq4CLMw5OWFWerw4loVOY4wpPBHty+mmv05YP+x6B4XrwdJ5gmWV44FObE6NXKUE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+EnrkLx3IUudlsNtlnTElOcgTWdagdDTBIXiAGuW21R5+5Dg92
	D9oocLhEjZprkHDJt54ySVm4DvaqfAFCCK9hd7tBgBeYlEEiziUCp0eg
X-Gm-Gg: AZFdTZdUn3iRHOA1BiWESIsZKe55Il4L+/j8VYBiH7UQ16+42/5mH8LKPt84jCbP1vs
	6P5iLCJA6pr3Lkn84db+t78hlVo9n9u2929U4/lukjCkKCJjKH42I5K4QtZsFeajwI3/kgY0sB+
	oP+aUgLdOcamsS0hP2zbu79NMzsO6hKr4rKT4ywtVtAsqGz4cRmr6a9tdojpZAKkA/ab6fzvbR2
	oejfhFIJAHGxjZnIb83y6wVMxYxMG4DsiZr/BWsDPkKlOK8BI8CVAjuVJAOI1O2aNYzL4R7PLDb
	6izMpDGaE62guH0xwIoZf8ZntCbIKRW/IbwCJtlMCs126ZdU1UuxXb6tbt+VIWECXd2iJ+aWpsH
	BcqnGtcbxY5p10JjSoIjITeOxeWncmMdI9dV8MFeYcrZtMqJRs1vTl9mrLuSzeZeRtpN6QgmqFz
	lC472PI8tkibvIiSUaHqNTb2JsARN5tZ2KqfLwyptJjK9tJ8FnNyoMlOhhJDT7Uc7AJduS7GeVB
	ssGEL9j+7x7qMbKHwzZs1RMmOValJEtcIu3yj6DEiLjA1mfg5pNmZybV4ViE+GSqRRByKpCat9m
	dbw6Wl7c64yS0S8VFW9s3RQ=
X-Received: by 2002:a05:600c:5397:b0:4bd:87f3:b2c0 with SMTP id 5b1f17b1804b1-4bd87f3b4efmr18790355e9.2.1797250776509;
        Mon, 14 Dec 2026 04:19:36 -0800 (PST)
Received: from krava ([2a02:8308:a00c:e200::25dc])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28af70b3sm253919315e9.5.2026.12.14.04.19.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:19:36 -0800 (PST)
From: Jiri Olsa <olsajiri@gmail.com>
X-Google-Original-From: Jiri Olsa <jolsa@kernel.org>
Date: Mon, 14 Dec 2026 13:19:34 +0100
To: Alan Maguire <almagui@kernel.org>
Cc: acme@kernel.org, ast@kernel.org, andrii@kernel.org, eddyz87@gmail.com,
	qmo@kernel.org, dwarves@vger.kernel.org, daniel@iogearbox.net,
	ihor.solodrai@linux.dev, yonghong.song@linux.dev, song@kernel.org,
	bpf@vger.kernel.org
Subject: Re: [PATCH dwarves 0/9] pahole: Improve BTF inline encoding
 accuracy/usability
Message-ID: <ax_e1hd0aDN7VbL4@krava>
References: <20261210121908.2046792-1-almagui@kernel.org>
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
In-Reply-To: <20261210121908.2046792-1-almagui@kernel.org>

On Thu, Dec 10, 2026 at 12:18:58PM +0000, Alan Maguire wrote:
> Inline site BTF describes where each parameter of an inlined function
> can be found when a probe fires at the site, so that a tracer can read
> the inline's arguments from pt_regs.  That only works if the site is
> encoded at the right address, and a location holds the argument there
> and can be evaluated from registers and memory.  On a current vmlinux
> many did not: arm64 sites were encoded 0x10000 short of the inline, and
> locations were read at an address before the arguments are set up,
> taken from location list entries that do not cover the site, expressed
> relative to a frame base no register holds (BTF_LOC_PARAM_FBREG), or
> encoded from DWARF expressions that compute a value, hold only part of
> it, or give the address of the global holding it.
> 
> This series makes every encoded site the address of its inline, and
> every encoded location one that holds at the site and can be evaluated
> from pt_regs.  Where that is not possible the parameter is reported as
> unavailable rather than wrong.  Function BTF is unchanged; only inline
> site addresses and parameter locations differ.
> 
> vmlinux before and after the series:
> 
>                               x86_64, GCC 16          arm64, clang
>                             before      after      before      after
>   inline sites             565,313    565,313     772,083    772,083
>   parameters               936,767    936,767   1,190,975  1,190,975
>   locations encoded        797,640    749,942     955,656    758,968
>     of which fbreg          37,355          0       3,510          0
>   sites fully located      446,918    412,656     577,296    488,169
>     of which need fbreg     27,356          0       2,591          0

hi,
I haven't tested the parameter values, so not sure how useful that is,
but I ran the attach benchmark from the original inlined tracing kernel
support patchset, with and without this change, and got the following
numbers:

                                     base     with change
    inlined instances attached      19947           19953
    skipped                           748             772
      in notrace functions            563             574
      refused by kprobes              185             198

so there are 30 more unique inline sites, 6 of them attached, and 24
skipped (11 in notrace functions, 13 refused by kprobes)

so no big difference for the attach

jirka

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796260546;
	b=G/7/XCxfkFiV9IbWdRDROPlr/clPDLmrckA6Q/UGlV4flmfVzU9muadKJImlhmubEizQ
	 i8QNW5+k7caMnXrRY2rmtJ1vfeomDY0/Hdi/CuWz/MWTqtlL67vd+CS6K9Uk42f/zSHWl
	 RoHX7RjwX3Y+oHFRa5/gIRu6fWX3se8cMCt5gZ0h9iCUxfrU5VdIVaW0Dq/ZUKNxSj5eE
	 KYaTnf7BPHcBk8tdKcUScNecCgPpQH7pqRgQSjI3BUNIFfwync8lVEdLGAv+zInn1yVaI
	 /JmbWRUWjxv+oqthjQfnry8tElDP0/HoNCSBfHTM92Vkz0H/r9o/ExcA+08sqx9306Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796260546;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Subject:From:To:In-Reply-To:References:
	 Content-Transfer-Encoding:MIME-Version;
	bh=KF8tlfziNB9qKAZp0jXZY6xy43rJJaY30xOsArpvzSg=;
	b=jvvBin7lFQcKrdi7Veeg91iBIqIARi0E/8FvwwFNjHXaeaBR5k/vPuEtuAnhCukGcVc3
	 /EUJmnlS3xnixdsLul6TFoe64ifRPtyXrajnz2Oj/IWFAVOlVfACpmkvlgzWI5xfg3oG0
	 zR1Y8woGWtVx9BGuP+OLw9Idr+SIDlUDlY1VEDOvKbwTv87Un/ZMsNkE3N32tZ6kISfu4
	 P6g7gGg6rXtAQQLwOxKSk16pFvzvg+4YS6RMQmvnXGVhcvPf1WkeYHRvm9IIFkA8JA2gs
	 k8MhsXPcAb1S36JQtpbE63pXevpXsljlT24ATHfyJwbSYrjU6Ij09avMKxfVLBK6VjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ftPxZb26;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56900606A322
	for <bpf@vger.kernel.org>; Thu,  3 Dec 2026 01:15:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56900606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ftPxZb26
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b567ae3c66so2437416a91.0
        for <bpf@vger.kernel.org>; Wed, 02 Dec 2026 17:15:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796260545; x=1796865345; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KF8tlfziNB9qKAZp0jXZY6xy43rJJaY30xOsArpvzSg=;
        b=ftPxZb26hDEGZg8yrUy+eR36brQcx2iHpal6sUYo9xlwWDBvxsoRrG8Rwxjb3ZOaRj
         mGewS6kqmdpPr0hsa33PxWI2+TTjv5bP9g0zMecYKkZeK9pV2WbYlS+PcDGdH3dyM+1x
         7SF4G3iin0P2FEXscX7DpDu9CujOXlxY+Pzu9rG5tJVDPKSIhFjP+svw1cCNtXBjAeDI
         0Je9Gow8B7SO6xVTg4o1P11AVkTjLNLZIPeZCb/VDWxpF4oLxPZykxV/G8CZ4lLR9C5+
         gH6TH/qpzMLChN2jo7C/JJPBGk4jd4aATXpNjeLFkgHYjBl0+ExIwTDIEw4i6K8CI+Nk
         uPaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796260545; x=1796865345;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KF8tlfziNB9qKAZp0jXZY6xy43rJJaY30xOsArpvzSg=;
        b=GJweTtwg1BFSIHkwPplKK48FWnI9Mrk5sDcnzdf7IS7xvZ17vpAlV9x9vtFGZW9Oqq
         QWzbALbN3sqC/edxMnY/1jPPcZgif9f0eHF527CIdJCSBq7OCEE8VQFeOjtMa9Xt5kf7
         mdlu4BnAsoaavzYNds0o7ym+CdeEE6tQ2+RaPcrXlxSqD3MQU/y6U0KYMzYDqCLzQEoG
         QVlhgwvASmYn0cbDkIptjc30btwGRbM1N9R5kKzO01fD6uwxkKz9E216JXpwh6cUbHFQ
         VOiHnwlR0haWcPl6XaNKS7j6h4tJ4zQMfQ2Rfsd/Ua783g8IgmEktk3/ZSz/WP5vYipj
         cBFw==
X-Forwarded-Encrypted: i=1; AL+hErHHQnRTpIp3zkmJuM0Is7q4eqDckHG16QbkLsU87fT6/kOdt7sOG/tccSyLs6BBAxZ4vKc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9f9nuPLCj5qaYt8pgzBm0WFmEqLHOylufO4AOF/yoVYEV+EGnW
	4WSMV3cxa7EYYmUml5LMnU93Hzp2tsAP01ZFO3JKNlcBWJJqi1/JclKS
X-Gm-Gg: AZFdTZcuKNuBGPHKoVQoeikwY2KigV702yTEzVXptcPm10TenUEGtv4t0kYJaRsvn2O
	wVUNvQ4h+niDuXpjeRKdj+7op5YpxUFMd8CRlu9kUVBFiX85SjbqG8rKIQPz9UgW6ylbp/eWMvi
	U8ET5my+EOt7WwftZ7hcU0U/RqeK9ZVIsQgB+OF7xEsq0jW6rj2IwSqs2HrLIE3WC6uD/jPo9+V
	GtYd6cEQQGq/vkblFVjph8t0RLcIp4LqxW/8nD0OGvY9XSUMvUUuw5ctMLaxhk1fRmlqISRyx9N
	1T7k/Fq77CcNwisj+3K2uFD6+wxjOaOXd07I9IDpPFnzYiq7NCSX7l3bXyPguyuhE5Er8AH1S/m
	n2IUwTpwV44quolg58JbatZYeclbkI2ffR72/VaU8Bpksm5RbYpe3a2BxWbC5r5qIhCOxD0FvNT
	9AAPdREzVihCQZ3GQ5hp7/1fOUG34RuajF4IrNQUe4luhxMC4N1WLUsxlRZYZ8tLsHpdCNTTVB4
	p3KRTMA000u6E4E4K1UiDedyVeO7UE65xPoOnOHOv2dgBqKj2vGnScMcvBx8Qqtv1QwoTeMvKjG
	C7338YF5gUB5okeseauc0zoD2BOHwEorn+rzFWTVDkfAo8HJqLRqKREPeYU51dx1yWjHh0hUsvD
	ku7sgYuGmWR5zn6Pv6NpR5feafvQv9U7yaFk4L/vwhUCL6pucKNWNp1A=
X-Received: by 2002:a17:90b:5109:b0:39e:21a7:5df5 with SMTP id 98e67ed59e1d1-3b41c92ca38mr42462482a91.24.1796260545323;
        Wed, 02 Dec 2026 17:15:45 -0800 (PST)
Received: from localhost ([153.61.198.250])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c78821a4sm1593663a91.12.2026.12.02.17.15.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 17:15:44 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 03 Dec 2026 01:15:44 +0000
Message-Id: <DNAP7YBJG9QA.W1RKAZQH78XW@gmail.com>
Subject: Re: Help with eBPF's use of ELF for developing an alternative to
 `bpftool`
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Josh Marshall" <joshua.r.marshall.1991@gmail.com>,
 <bpf@vger.kernel.org>
In-Reply-To: <CAFkJGRfh_xV+_uk-Ch-EcxPW83-qaSOKTCOu1tEXQbfWa13mQQ@mail.gmail.com>
References: <CAFkJGRfh_xV+_uk-Ch-EcxPW83-qaSOKTCOu1tEXQbfWa13mQQ@mail.gmail.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, Dec 02, 2026 at 04:19 PM Josh Marshall <joshua.r.marshall.1991@gmail.com> wrote:
> I've been trying to make an alternative to `bpftool` because I
> disagree with how it does a few things.  This has involved digging

Which things? If it's a bug or a missing feature pls send a patch
for bpftool.

bpftool doesn't parse BPF objects. It calls bpf_object__open_file()
or bpf_object__open_mem(), and libbpf does the rest.
Your tool can link with libbpf too. It works from C++.
If you're writing your own ELF parser and libbpf alternative
then you came to a wrong place to ask questions. sorry.

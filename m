Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797663396;
	b=UISUvTTgD6rN1uS+sJobrPCw+P1ExI6az8aske3K4KkTy+aXn40J//bNVRGCdw/DnDf5
	 kfnw6Ds72wH3X5b3FEQmu+4NkhCSjwyl3hhMVlB9knBRsI2lAAcrwthGaawhu8bi7qkQJ
	 GLusUZQ4Vo/DD0+ZPa4kEL/q0TzCsSYdCW2yyvbJW/wAQxEUFhCG8pn7Pk12nBbJRgI8E
	 8cM0QF4iaPyPa5JRbq+bfSBIl4yzOPeS5rJEKPgFxHf94RFbJ/ORLdRTz37OfHkPDT1QO
	 rWUWHBTwlJrrEJqqg9oJcem68P5HjbA4AKI41qN1PT35tLt5EW5vfM7rCFcp9P/s9ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797663396;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=iArmiSglU9/3ksaKCji2siJazi/qRmHycqd3ZUd4AlI=;
	b=e8R6X/Fhsia1OAJbIAabBzUjLt/KuEjhg2cm6i15Y3clFFj3d8QrMWn1fiSXSMvfnuhg
	 WzsxXlsMSfpxJ9Rb2Wc/UsTK8b2McI2BC2q/E0hKpe3OtssM9WDPHPwxZ5YnuhIYH8veQ
	 4cid4VNm607A1K1pw+hTe2i3QQWhjdzBs4ng//W+AWUJnZfWxOWZsdql76p8/qyJBRlUk
	 EZidXK0qYJdqgq+Jh14+32JSGlm8vA3IxPMG1OTzLYM2w0/BfnA3fXlFH2i+YBOsH5xf7
	 KcqllsW7yPub7HlnzwZaZsWLALj+uKeMx7MV2LnGjqkx1k3cmr1p3xnYnKOXCb00UOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="rRs/BS0F";
	arc=none smtp.remote-ip=209.85.221.177
Received: from mail-vk1-f177.google.com (mail-vk1-f177.google.com [209.85.221.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CBD5606A32D
	for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 06:56:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CBD5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rRs/BS0F
Received: by mail-vk1-f177.google.com with SMTP id 71dfb90a1353d-5f1cc963ce0so469991e0c.2
        for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 22:56:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797663395; x=1798268195; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iArmiSglU9/3ksaKCji2siJazi/qRmHycqd3ZUd4AlI=;
        b=rRs/BS0FS2/0paA1tfhbC48ilB1AIihBghHiELjQ4RpTfZc5KL8YUFgPEYNzGWtxD+
         TIylVhWBTafyzztHbUOjzQUBMEaynGL3rX7WSF/5W6jIcJXh0OuPwE9oD/b2NcxjjFzC
         AFVxxyQcAt46IihD+J+ebZ2biABzuS4MyIQrqEjH746W0aZILiJNeRvK3se7vtpqmR1L
         80j44xu80/eExnzg4TFDrrRfgMyGE2QmjnindxLexx8gn+odRuI/zhahAKnX66toowZT
         63O13fnaSwV+DphQeFO3PD2waWT8CdZ42Cqm2HsgDVORJadzW4dtIIvJMmiwHFamHDqt
         xn4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797663395; x=1798268195;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iArmiSglU9/3ksaKCji2siJazi/qRmHycqd3ZUd4AlI=;
        b=nXdvNzxCKq/OL/t/vrHlJshULOtfbvMJn6SKOI6zyjsNpiBOr4E9Sw0PvElaL36Jio
         ZtlV8Uwg+tHqjXR5F8RRDcwq6GXTFDlyh3jhGqsYhdQQVvrpc2cy9La20MBnenuSxiAE
         2pQcL4CO+Qw0n0U65jNvuuqmSho10DJZNEZej2m4s3Ow4roe2Yj2WUfo58z8MmgHMDWa
         Dul7goTAYmnBqjs3Y9pkqXoqnoJvXRtBOrMk8yVkUARGfvZhA0HKsrbSHDUudm6UiDtl
         kRsTq2BZcLpMhnWBo3exIJ/tog3dIYeJCdvW9yj0L9jeG545D4VDoJOgcnNaywtCoDQ7
         jqkQ==
X-Forwarded-Encrypted: i=1; AL+hErFabhjoX9L1yPoGH4xm5tt67LeYmpXnPOxdJS/Wm7LfjlB8FtE8kQxaVuAVVK/LePJmeU0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEHCafR9AjslCEkAi30lMNH5QiwA0lQ6oXjZQ0BndhcFUz+i8R3
	EBTeOGrXcrv84uNCOc68EcxvVfij6qPumpsL9ARc0c0QqU/vVzaLQRTn
X-Gm-Gg: AZFdTZdUIJWf81pOAwQ5QDxJtKRnNzTcQ/trvveJZflubc0w60zUCTfjr+Cb71Z203y
	5JuMTJ09R7wxIdPsN3usu9i/DPVCpFyiMjfZRSS1gFTRmmZirRzXClodtzEhhCotkvg0oNVucXz
	S5BznWVA0LhU29vM8t/R37YPwu3mFZVG/3rDd3WkmzIeQtGFmJ0ICDNJCGnDPqjcWaH4gGPUOJ3
	vu5LyCoiWIltzYrEPyQVY+ZUtFtTnKzlFPXeHwwdc9mSS+zk59OIioMFXf+jfz5eX7j3VgUc237
	sRw0WR/wBFYGOhxSmVzNAkQGFKWIqlRCXp1SoNibdQkjoeYexzmacH69Bur8DZaITo6CSfEDyMA
	8ZjpmA0ez0bstlL5aLYMfU7NY9aq08fMzLtJBmETrKR0EJ3kwN/LD4aoiu/IgCi7ZN+Bi/ysOKu
	zM6hh1Gmwg8uuIjiI7k6mhn0EBO8n7mcvE05bOnLfu7NoOBamF5TDyfltDsGsaytT+0CMvmEDyJ
	8exXuQxcB55lCO2ZP+ntsl1no9Dzba1o+3u66SpWwhOm/v9tHCsWZPoh2TUl3jpcG8H4Ezm8d88
	z3UmkkDjMwOLSFmSalcUJ9TI5ww/ymTQ17tLR9pU9FhiDFvLn37UJkl9w16ab2JvpPOMQEc4xRQ
	2ffHBskrHuz5Hd4QZJOhkghAkbAf76kciT+QJR1B+85b8QzZC9s2kGs11fWizG7lK3MTH1uC6+Q
	+u
X-Received: by 2002:a05:6102:370e:b0:7db:b809:81f4 with SMTP id ada2fe7eead31-7dd930943b5mr123605137.25.1797663394907;
        Fri, 18 Dec 2026 22:56:34 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a359247d3asm245741241.8.2026.12.18.22.56.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 22:56:33 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 18 Dec 2026 22:56:31 -0800
Message-Id: <DNOIHL82V5AX.AEYTVNQJO339@gmail.com>
Cc: "Aaron Tomlin" <atomlin@atomlin.com>, "Kapil Vaswani"
 <kapil@presceralabs.ai>, "Andrii Nakryiko" <andrii@kernel.org>
Subject: Re: [PATCH] module: Ignore SHT_NOBITS sections in
 any_section_objs()
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Piyus Kedia" <piyus@iiitd.ac.in>, "Luis Chamberlain"
 <mcgrof@kernel.org>, "Petr Pavlu" <petr.pavlu@suse.com>, "Daniel Gomez"
 <da.gomez@kernel.org>, "Sami Tolvanen" <samitolvanen@google.com>,
 <linux-modules@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <bpf@vger.kernel.org>
In-Reply-To: <20261208174344.478067-1-piyus@iiitd.ac.in>
References: <20261208174344.478067-1-piyus@iiitd.ac.in>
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

On Tue, Dec 08, 2026 at 09:43 AM Piyus Kedia <piyus@iiitd.ac.in> wrote:
> Only a caller with CAP_SYS_MODULE can load such a module, and with
> module.sig_enforce=1 an unsigned one is rejected before it is parsed.
> By the code, without KASAN the copy reads kernel memory outside the
> image and oopses if it reaches an unmapped page.

That's not a bug. The same module can run any code in the kernel.
The loader trusts ELF after the signature and blacklist checks.
find_module_sections() runs after both.
See Petr's patch in modules-next:
https://lore.kernel.org/all/20261119-module-elf-validation-v1-1-69a74a84552c@suse.com/

pw-bot: cr

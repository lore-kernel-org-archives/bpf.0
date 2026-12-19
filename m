Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797656792;
	b=ka6U/p2FgHLtK9HElWnNWUjqyyxF0J1w5EqyPY5ah6mBqmae963QnYlJVV9jHiCThWSp
	 gpYvSo32avyXlFHAMh5ZzA3aYDWCQPYhBhHuN8Y6W90c0odUKTa2YOB3ozeBFdUxOSIFJ
	 9FHgUmehHHC8SPjYhyv4R5Vz19FIXLPzOGvEqnrHeQjaWgZ+0eC3G7DSCJHuQQf4KHYBp
	 ElVOjUefwui0U4d19/qzdJBlrQ4LDxwEp/pLAApORmRLrGjOhxaPmgn4qj23kYGLLaL9M
	 WyV/4G7e8pIDXwcK4N9pAz/pwK6A3iVIMo4bbSekanoR0wqAivFGOf+N7GsEdlKURxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797656792;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Subject:From:To:In-Reply-To:References:
	 Content-Transfer-Encoding:MIME-Version;
	bh=AMVZE+yTfnMfHSPQ7lQu7dS1EOLSgAPfru3T7A1OB00=;
	b=R3ubHMXXT754Ky7N7pzQdV9ClGqtDSbvVO/8qigKGXfrkkZxZ7BfiI4we7qtZO+XimMq
	 JijQLOD+dRniJ7RxWlApcr2wHN+Ug4GsDQ7hGPetMAhxZ+qPfJSrmC2LE6yXg/NwkOM3y
	 hnkzeNgzav+Pej/G7/QsRJAoMKHhSqPlkneOIrnKrCnWxpQkd6QFtnRGw5rsqb36u9pUV
	 KmBzrcx/dFHJFgwzjC0nJ17QkFrn4aJ5eVAxVcGfc0bGnfWGT4SGGYJWCa9buYc7eQPpH
	 TbWT82dxM/VDKjUY8O9/klI7Y2EStC5DbRKDmItTYPWIHTAgbNoUjuGQQAagvihoMdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CxD2juXW;
	arc=none smtp.remote-ip=209.85.217.46
Received: from mail-vs1-f46.google.com (mail-vs1-f46.google.com [209.85.217.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B307606A32D
	for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 05:06:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B307606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CxD2juXW
Received: by mail-vs1-f46.google.com with SMTP id ada2fe7eead31-7cc81984fceso889925137.0
        for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 21:06:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797656791; x=1798261591; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AMVZE+yTfnMfHSPQ7lQu7dS1EOLSgAPfru3T7A1OB00=;
        b=CxD2juXWgBqHD7dv9V+6VLFaRxVngeioLnEtIW4CVHfHg0A4H9t8PGunvG8zIQ1ZAY
         r63628eNRu6yHF7aHf3t+RgNvHUq9RYxZUb3+Xh6rMOG65zqAQXukOGfar3ya8ANrbuQ
         R7+qSOJleiX2IGTx3W24vyJbnbtHcu7LaQjsZdkItaNA4vXjb/oEFuWAKIZJT3fi/2Ar
         S8ZCBqLWdb9QcPzkId0GrMudeQv7yj2qJdw2px/5lTblGZ+DQe+bSBx0jt9H18D4uNW/
         tic13+4mZQwzxg+vdH96nID/RQPd9xH+09l6yO09nEEl8HDQr0PNUbr1Z0//O34fQu9l
         ijsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797656791; x=1798261591;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AMVZE+yTfnMfHSPQ7lQu7dS1EOLSgAPfru3T7A1OB00=;
        b=T7VvVTuFs3yP+XOM30BHn2VQVOqSoLUVqHF4FZIRAoryQ7nC5Sry4LzYhatMwGhm2w
         xiotWIEb0PL5I+CKGUSad8N9EwqLOkzCGSvUoTvQGoXQr9zVYhZs8d6atxLzl14thjKe
         n5TtkL35JaL7UOYiXTgSBqmBhV3AAHh1tPaiiJXZBO1nVMNR4t80DQgbS7pp7za8fweX
         1QNWpmT9m5rNG7b/cDQkELA7sn9U80dCkX7hSEUISaspu38ciSgZCBU9UVzx/2AY249H
         tejci2ldKc8IV0OFw9jKSbSwgB6A8xBh0FjvdnGY+nNIvVOoGfmRGP1ItvPnzCTT2ycm
         8NWA==
X-Forwarded-Encrypted: i=1; AL+hErEbAIrXXE83on7FQ9lpt58fpfssiLPz794Nq7+jjP1I4w0Wn2Rp1hMpsLIZ7wXbnhxFhXI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHlnEYDVsVWOcN6TBnTC09/Q/u5pph0EOWI1lKUvvPeGsdKUTWx
	WOTbRhJ18LbJXZalf+DHgOpbKP6lFlkI7axOLV6yGYUtTbYBHh6kAyMF
X-Gm-Gg: AZFdTZeP9Tqzqtg+O9JjqPZweoAsCzfNHn1LhBj5ozxWNzau9lhpYCwyQ4Yi8FIYh1/
	dt0yQKfaQH/ItbaP4uWlZ5P+6FSVHgcegyhoSubaVStlcCjJIuDr5stiZmgNCmWuIdOMp1gUGjt
	Nysio7Xw90VkYNwVd25RZWYFr3ZnkofoxJPRX+OQLYwVTlyI7kHyIwfIWkgD0XA1SPUxl9TqwVQ
	Fz5pwqaBHGtr2cCZC57WZmx+po1Ocg+27uymXWR1ksJ6nolvIdms15lWKK83wLnOlp1HyJTfm4M
	zzWDu1dhSff3Yp1y+yqmC3cozFtxrHK06JPiu18YxymbMZzzelC5Si9GaMICYGUkdgya879PkKP
	RvzxR9fikAE11GQUyiM7ZwZCrjpFDWwZS/IbS6qDwxzv/sFUmtcaaYDpl/HlNZFvi1xGQjpPLFn
	S1iUHlHS9xdIp0CG0qUMKVuO8de4sSFlFedV2xtypThdnAO5hajcY5bhiX2SnhYH/R/vdlLR2R5
	/aFCM5LL6lYQT6cXQXNj8D2rDvQVMIHW3ZcStqkQezvLqKm+fmajk11EzugHLkBn98QRCs9YJBM
	q1/8SxYHdDH/4HM53TP7ea9pzoL3eq5OFQae80KkENPgNSteuxWF78z7zdcCcM28bgaLyndOEp0
	ZF+gmunPNxDwtHKhTaF/LDoLHAWrOW75bj4Ap9g6PNLJeWNkEQ9OGFsA=
X-Received: by 2002:a05:6102:c91:b0:7c3:8150:83e7 with SMTP id ada2fe7eead31-7dd9084592dmr193619137.9.1797656790873;
        Fri, 18 Dec 2026 21:06:30 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dd908c9b56sm262811137.8.2026.12.18.21.06.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:06:29 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 18 Dec 2026 21:06:27 -0800
Message-Id: <DNOG5BF0T310.PX3O9XYXPCKJ@gmail.com>
Subject: Re: [PATCH bpf-next v3 1/3] bpf: Put unprivileged cBPF in separate
 packs for JIT-spraying mitigation
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Viktor Malik" <vmalik@redhat.com>, <sashiko-reviews@lists.linux.dev>,
 <bpf@vger.kernel.org>
In-Reply-To: <90da8db0-2861-4314-89aa-7874df9a463d@redhat.com>
References: <cover.1797585110.git.vmalik@redhat.com> <2b9f75664390005e32a36e5705f86801beaa8ebd.1797585110.git.vmalik@redhat.com> <sashiko-outbox-277185@kernel.org> <90da8db0-2861-4314-89aa-7874df9a463d@redhat.com>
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

On Fri, Dec 18, 2026 at 10:53 AM Viktor Malik <vmalik@redhat.com> wrote:
> Good catch, we can now limit the bitmap_copy and bitmap_set operations
> to the case when unpriv_cbpf is true. I'll update the patch in the next
> version.

No need. bitmap_copy() runs only before the flush, and it's cheap
compared to IPI + IBPB.
Ignore the bot here.

Applied as-is.

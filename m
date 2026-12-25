Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.225.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798230096;
	b=Oj6s56rOnSrMqRWgnTeaQr1GOWY5nfTIZ3wmay2eG0SsJGGvVn+EQ8dpHGpHXo/bmBjt
	 uQr3GN/8MvF9vvwFu6s9tspkDPthHDIx2+5zmitmg4FpXFiZ8/EYObMm9Wp2EAzSITOfZ
	 SvBUS//fy2tpFodd2ZRbDhP3gSr3+fihw7lPzX9621dGq8vatidrQTzKqu4hanMXkAJQu
	 ar5ChFRbILDo6nXavk1QQaWGmAgXS/rt6aQlD7JRfs33uUX6pDEFV00i0I80n4CJxyarX
	 UpqXAjqWshP7HT6d93Zp0GxaQ3ki3uiUewelufQoX0hUJvcANz7cHoUUyb2Xwpt8hnQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798230096;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=XjrwvP+hg0CRbrI2kYlbx6I4G9Udd9ARFStSChpF73k=;
	b=MuMcTXtyVwG767WRNmZ3wWET/vM0JuXOp5MaWYJ1SKpAKXRkErnLNlFPgCShiqV3zqkZ
	 pBgThDp1mcS4jLr4vg1jn/QIXVdyCpxJiKiT/1gXPysVRmhQyYLjaVlWweDr8osXTRE4T
	 1q+vIqDuy6IXmA51jMmDv5slVm+3mgNQUW6ue5m+pfcCMmvdJXDIFpI5V3pY46CRXXgve
	 siLSmkE3dm+PEVhpPg3WlyX6WGpeu8YJy/eFG4B3MWU1LiwuGDBoQacK2okm28W9a9sS8
	 ldsjj96X+peIGbPjMJPUOzkRTuhHVlBanlBR+PhegcXjlz3pIcNirsIT2MwDjce2Cvg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J7UAY7pN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.225.75
Received: from mail-wr2-f11.google.com (mail-wr2-f11.google.com [74.125.225.75])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8A13606A31A
	for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 20:21:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8A13606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J7UAY7pN
Received: by mail-wr2-f11.google.com with SMTP id ffacd0b85a97d-4ef70e93884so653080f8f.1
        for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 12:21:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798230094; cv=none;
        d=google.com; s=arc-20260327;
        b=ozzb3eCuqzg+nqWRo1FSg7A7t1CjdgdsywXivh/jvTp2BNJYQx55+A0rYd8sAHGTct
         nV2qmpn575q7rF91tflZqL1ZcNu11KYzNT5nGnl7QyifSTj7uUz/YbMktmTSRT04Ol3B
         uNp5O/RoU35jGno+2y0kbTQegoVhQm0OO0+Q0fi/RXZrvO+8v4pRolUeE0ZEl+cTrPjg
         mm1JlVIQRg9YcYWTSWrgmWDIOvbnvhGb02tsVdetC8LPd9V9EWNoCcMruSKuPbiuTVBP
         b+CAXq2JcEAULVdmsZaUu6LcBVbQorfkbNL2AednYJ09OgJpJ+j1kltFCq7Fbfg0uatx
         TuGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=XjrwvP+hg0CRbrI2kYlbx6I4G9Udd9ARFStSChpF73k=;
        fh=ek8qO9I17VdAdczI1yMfAYBYOHR+ZWKBwsxydxK/2jY=;
        b=OIq2sGkz1IJ/ObTAst2B8xooyIrD8+xTWqKIL8/kcOHR/fI2wbZDgSc/wu93M52S/k
         LzHCDVq1c/CH8YZHgmifi+8NwGXLrt5TeuC1yneagkRGgLUm5jauRLWCv4mqJ06zVE5X
         Twf2Tl9cg6fIGAUW9MIhBAE7iSLJHfStuZPiu/NZ6ZNmc2vkSr0XfLlKAs2SS0OBKilh
         IGL/vWenCL/K4sUqfp09vXvfS8/rZJKpcWs/Y3l0Kcf2UhxnzVWxcTz9OWgovAvlLi+B
         M5eHcHkR8uvvok2uDOl81z+Th5//d1zi1z+iJjAMaI7IP9nlDufNpXuQiQJ+897QxWa0
         7s5Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798230094; x=1798834894; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XjrwvP+hg0CRbrI2kYlbx6I4G9Udd9ARFStSChpF73k=;
        b=J7UAY7pNf+5df2A1iDvQPRHq4JcH68USo7y1fDWZQbgUSVNZBUCPWvH4dUS9NpuAmX
         Lw02jrTVjs9EzzoYQBrNXdZjfbpqqRO74L+oq7YtPoLsP/7J15gHp2RyGZFH7hsJRJE8
         VVKp910t0FQVKNkkOjhrNlV6Acx+Rgdpzvh3J5EcqEdtyf16NQApAIdlf8yYOlDEXgSI
         jpLVvcex5nBSjp1RjuPdgMlO6yStLjZzSj9m+pQObl1kL9wpxtcsm69xIDiG14e7MD3o
         ZOn+bnR/4tX8Qo791hoHkPnUPXNZGPIctQ2LXeFbpRASmJmnJqUJyRcyH0l95UHekE8r
         A2qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798230094; x=1798834894;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=XjrwvP+hg0CRbrI2kYlbx6I4G9Udd9ARFStSChpF73k=;
        b=b/bgpDUvRzkfk8mrieXDk/RF4A/xgM5euwaSipkRQBEOl/dou+oBBm0UHJF8XLwTYP
         Oy0sPhoc2/phW3ekFppet4gVSRpt67KjKAWP98hnfNmn7zRrtPZBOGzbHT1aMCj5gE07
         9EoL78ipNcdjapbK6LbXzBl3ILIUVNRS+xu9Tf5kMQ3F6raR8NMiarVbNfJz1YIJX/t6
         kUV9dlWcNsA4QLjC2gwPV2oKDQP5bUcGvcCYEnf/DOQFddczJ5KDme2pvX46gfkX/KDh
         miL+jUTyyjiy1WciMf+ON4wsoj2yogkNDtZ+lA31FZxBrkVcq8dDbc8qhXynpf9DHV4j
         YVAw==
X-Gm-Message-State: AB4q+uFLUU4F6INwp+l56Lu0tLkZzvzFormd5r0/NoqfOGEBDA2sjugc
	bQ4u/73DUuTaAe18PHKExxQNeNQggwmJxRtI/+ICSORon6sY8+3bOpr5NBKFalaSR8080TUnz6j
	7Y/pFDegAmSFEmXbyXFMWu1Jb2l0wiT0=
X-Gm-Gg: AZFdTZe+Ef5K6K4CPSL02AbvBsi+fM7x/QrXnEvz/tSJ+4R7PbwgfzprGRDbhqveAtd
	Y0eGlaeNJiY3OD+trW3+TSe7AqBT2NFuaaA82EGpDqvOnG3AcRSLHY0q4t/HwxLVcLiwkLkh1np
	2X5ZmljeEyTox8tN/qPcn1xGMIQ/7cKOyIMgfOtpvCnF85KMWBXh9MTy3SBR3rDcRTP7knPtLn/
	w8I5WLwml7v+gy0y29tVxISYCAcgw1wOwXuSovAkfpFokQRtn++h6IN7JJi3moJLBf5coy4xR7x
	L3wYQe6DxjkSfnF4wtGwwKJE4V7fTINUSx1KxlaHIJrlRqGlz+e9uh5EguaVN3RMfbIfaLdv9wa
	BeMSIx6/xA134IaFepeqLHAdba/uLItHveLRlCgXdjjFo01z5DoqpsnQ9RFmegRuVZNoBdFgjkT
	OYop2KUv9/Bm3zeF97Db3lDmCvn4nAJVQ1bqDDL94z6TyYD52aRKAs29kYfMkpJZZKPB9jKeyF4
	nsB0oj/2ydWmBriPA6qcR6B577/PKmPkXvGqSYuYSuba0TVtUyW3avYZQ==
X-Received: by 2002:a5d:5f4d:0:b0:4ec:1f58:3286 with SMTP id
 ffacd0b85a97d-4effbcc109bmr22683651f8f.24.1798230094006; Fri, 25 Dec 2026
 12:21:34 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1797349889.git.memxor@gmail.com> <716d3d570aaba7f18e1f3c4310cbaa8b73bf6b0e.1797349889.git.memxor@gmail.com>
 <179738367697.23203.1640421223779271971.b4-review@b4>
In-Reply-To: <179738367697.23203.1640421223779271971.b4-review@b4>
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
Date: Fri, 25 Dec 2026 21:20:58 +0100
X-Gm-Features: Aa3M54qUfnAHoaz1hEHZehOw0jq3YgKl7hZFxUz02w7mPfBQ4n8d-KB6OXoJ9UI
Message-ID: <CAP01T778aAcJyVCPDY3T2zG9+eJLG-LwEeMsX+n4gL0+VVC=Dg@mail.gmail.com>
Subject: Re: [PATCH bpf-next v2 05/10] libbpf: Add a record API for consuming
 BPF ring buffers
To: Tamir Duberstein <tamird@kernel.org>
Cc: bpf@vger.kernel.org, Alexei Starovoitov <ast@kernel.org>, 
	Andrii Nakryiko <andrii@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Eduard Zingerman <eddyz87@gmail.com>, Emil Tsalapatis <emil@etsalapatis.com>, 
	Ihor Solodrai <ihor.solodrai@linux.dev>, kkd@meta.com, kernel-team@meta.com, 
	Xu Kuohai <xukuohai@huaweicloud.com>
Content-Type: text/plain; charset="UTF-8"

On Wed, 16 Dec 2026 at 02:14, Tamir Duberstein <tamird@kernel.org> wrote:
>
> On Tue, 15 Dec 2026 16:52:13 +0100, Kumar Kartikeya Dwivedi <memxor@gmail.com> wrote:
> > +      * bpf_ringbuf_commit() clears the busy bit of a record and then checks
> > +      * consumer_pos to see if it has to wake us up. We update consumer_pos
> > +      * and then check the record, so without a full barrier in between both
> > +      * sides can miss each other's update.
> > +      */
> > +     smp_mb();
>
> The tools smp_mb() falls back to a compiler barrier on LoongArch.
> The same problem applies to smp_rmb() in patch 7.
>
> I'm addressing this for the existing ringbuf implementation using
> compiler atomics. Can we use those here too?

For now letting it be as stated in the final 10/10 email, also this is
probably something to fix on LoongArch side in the tools header as
well. Their smp_mb__{before,after}_atomic implementations are also
broken.

>
> --
> Tamir Duberstein <tamird@kernel.org>

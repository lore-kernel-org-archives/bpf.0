Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796491895;
	b=NAopOyIlvQ0XRTGyoENvOCvDQlE7RVvHkWz/RO//lEu8QdXg3VHZMdRB4sRvwqb7lAKx
	 WrQKRAlb7J120hReUvsnVdm9Mf9v1CFEJpQ0Q1VVfWo25md5cOZzztzFNHrnbBrZjiNyA
	 6gy96pQo9zRCKSgoiU2llwgxb6XF4Kr9L9sHn6lswWQoILIAcI3G2xOm0qN12+7N3u9i/
	 kAa10HEtod5EVP609HpCDogtycdoN/PlVjBU0KxKDqePq0b+sjhXm9KrnQe97/svrOVyJ
	 8g3SabM3Nh7sL3BxZIy3c6P91TkvjVBf8XPAq4Wul2imEtr4D5HBxPdO45q2oU28mCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796491895;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=+IVqV1uOEDRamoIb/0CXXmIePn8NSs0mjnbYA+5oj4w=;
	b=jP7dU1ozsClVqhgSrMRchT2ETVHenETiL3dSfTs07xnJd1K3Sfkn+ip4Gll0p+92DhEO
	 OXuQCZJ4IZXvCVaA4/p0AH6v44ZTaJwqO4UwtkWwoPRQCZsGvyQjeUHJiVouZz9o8BZ0C
	 QYtYBG2k9ERRHtu4XozYj4xmK3/z4H2TBklIEq+AiVleZxyhOq8W/hkSFwhJI+n3xRMxC
	 2/u46q2pSX7MGQ3GdkWzyV9i30WeRul2ZVtpq04CSuHRHOVO39hEMsYfEWjvGpo+N8Bfx
	 EdUW/zkymCrMWBUpiDvaPBdRaNYWvA+FuFWXAST31rXYwZKxAmZ3cG+tYG3hT5644aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l83m14MH;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3FA4606A32F
	for <bpf@vger.kernel.org>; Sat,  5 Dec 2026 17:31:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3FA4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l83m14MH
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f04fab527eso18972755ad.0
        for <bpf@vger.kernel.org>; Sat, 05 Dec 2026 09:31:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796491894; x=1797096694; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+IVqV1uOEDRamoIb/0CXXmIePn8NSs0mjnbYA+5oj4w=;
        b=l83m14MHzxye/eyyClccv7x5E5BCuW66bQgruJ7Dri0qo+CEXiuy8YVVrkCPVOPFZX
         etyGWIwANaiw3DFiOjvVRpYtXKortSSPpL5TIL02Ylj3gZlqydTSOlR0o65HwYOfrk0C
         b+CmYdE91/q1IUBPVISe7zuVMdVfHanS4Tl5JDzbOoEbfXSiO5SdkUUxA9AFhc+C1INO
         YMVFFlV+FJ8mJGbMGZLYHTur0etIPFWZhi5ymWytvr35QC7YVBNoT3UJTHgGSTWJg6a9
         3XAoc5aVIf/u+JgPrqFNRbS1qF4Hk1sCHUdlBXcXYrH69cxoS6tKOrHwNhDZ9rKrJgxc
         9wiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491894; x=1797096694;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+IVqV1uOEDRamoIb/0CXXmIePn8NSs0mjnbYA+5oj4w=;
        b=zYw2Qlhc3Pu3q7Nb8AY2VDBomM4bz9dBqoYtKSafehAB309rZYMJNUgHeLqloMn4yi
         k4KyPE7ItKPDyFBMWaednmQEmQi+M06ix0ehtaZcyiYGFzpFQLaJMFvghxvbgK2TL35R
         R+s7LH61MSOt8dsjPkh/EpqScILBj1iHQBF2yYNhu8EGy/OCl1jMMEXFcOsarAWpOgQi
         vXpCCP0KoNJM3czaZhVNLFIbn5/YOGFRye3Bu5+2FfhltQXgPNE29LewK/4/xN3Xdwuy
         PFrDRlkV0LSqomVo3g5NBt+2PcFGD7/O4xLRj/Zr3ncupMleMDk5A+J/aXKWsNikhXhP
         bTgA==
X-Forwarded-Encrypted: i=1; AL+hErGa/SCU1DhWbvG9SuVpCsYF4+9Re5BEQghFcpdflo9o4aMVURgO5eAIk7A7gGQ/M6N4DRM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGG7Twr1+UjlgxvC3NhuVTDMY0AjBHABuSOc1MMsyd6ZHQZOu3J
	70RmNLlCGeW0DRTMv7wCtIxUlGHO/EA24zOuL8vNyFGzYO3gtXZihaUl
X-Gm-Gg: AZFdTZcKYWPq6u3bqNzSgVNYG91qnSSGyi8c1Lu2TgAUI8FOyYkwl6oSzn+/TYge3cB
	0vjGzhyWgMYS6v7VU4ZjAT726pvE4QqawhuYw2nsNkl73uF03IbcRZFaW57Fu/sSlQTuqBuIK1F
	G2n3ADxOG6S3wYRFCFpFtZMZtyvpgSXXOg0g8G1sHpjhaetgWgIDLG+c+UJzLHP4+fjC7ZYdcD/
	zheDGn5mFTzNmxeMyatlCO9ATOyIUum+yJvJGFRjkgIvCxOUgniPSErcSCPUcsc192gLc3bzYLk
	DfOEn0s8UB6wBIx0TisUlJY/JDeZWz+tc59qi9Jy4Cp+UC0ovcEeP3UMIo2q/bg25hyfVHGZl/3
	lfSkT9PZ46zorzIL4IHHxHbk+YhGn+JPlcj0I3WdK/gi9MXnyRf0MbMRCoVKgSMNvq3RqeucnU2
	WOhtiO9oRyEqrYj5fcI0QDK4z1E7XLREFt9SJ7qxF0khRZg0pptZeVc5yNtx6SRSLK9s8nx9BnG
	H3HtJOskH6DmMUr/ZsI4/mPe1kIP5L/lXhhvl/h+T/yb+Mycfec/uHwmnNg18K2824Q09QB02gb
	j+5RhPdQxO97jD4TxlJ2bEbUGJcWMDrUcsOdZsT2P+UVyt8XRKr0yI6IStXJpRBK0sgB7X85DZA
	JUeDpUJBX6CLx+I3fguiuxM8Cfn34SWdYHJk=
X-Received: by 2002:a17:90b:2d4c:b0:3b4:889:883a with SMTP id 98e67ed59e1d1-3b5e06c1dc6mr5270400a91.66.1796491894159;
        Sat, 05 Dec 2026 09:31:34 -0800 (PST)
Received: from localhost ([153.61.198.241])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c73287eesm14881913a91.0.2026.12.05.09.31.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 09:31:33 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Sat, 05 Dec 2026 17:31:33 +0000
Message-Id: <DNCZ86DELEZO.SA0UEQ495IEX@gmail.com>
Cc: "Anton Protopopov" <a.s.protopopov@gmail.com>, <bpf@vger.kernel.org>,
 "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko"
 <andrii@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "Martin KaFai Lau"
 <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>, "Yonghong Song"
 <yonghong.song@linux.dev>, "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>, "John Fastabend"
 <john.fastabend@gmail.com>, "Viktor Malik" <vmalik@redhat.com>
Subject: Re: [PATCH v2 bpf-next 0/4] bpf: Refuse the vmlinux prototype for a
 module function
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Jiri Olsa" <olsajiri@gmail.com>
In-Reply-To: <axP5aOcFUGIWjwzA@krava>
References: <20261204154705.1411391-1-a.s.protopopov@gmail.com> <DNCHP7VXXVZU.31FXPPNYLFNJ1@gmail.com> <axP5aOcFUGIWjwzA@krava>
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

On Sat, Dec 05, 2026 at 03:45 AM Jiri Olsa <olsajiri@gmail.com> wrote:
> one nit: the btf_own_func_id name seems a bit misleading to me
> when the module does not have that function we keep the vmlinux id,
> so the result is not always module's own id. Would something like
> btf_remap_func_id fit better?

Good point. btf_remap_func_id() is better.

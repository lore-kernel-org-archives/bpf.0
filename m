Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958213;
	b=Sv8HUuKVQxqcyRDuDD5X/OvoIbZVQTiW26yvfIv5gAc/84ey8WkK8eIS9ST2NeH5rfWr
	 ZJ4LfPJq9Wl+DJ+TImaVkXpAo9itzjqAVPDNENV9G5tRxWRvzYMlJVeS1RIwjr0aTHhr4
	 Ltjypg0KIEeIhd1NCI7/BAuFESy3XpTZc4kPPmOm3IutTLbDp7ThcEQwLtSwKEiQ5LIFx
	 LcKYyaX5enng3ws/ARX6U409rQvw+DExzicFWPeOPX07dkt3we4pRLsEzNhv08v2CtuY2
	 oJnOsqQq7oCfVrR6WrROFIW6zwq71IKGZHBwsXaA9/AHzI6/Bt1h5Gll4+OlqK8Darg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958213;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=otrfbtCMLXrg5ojRhKcbCHHOOjAGa3D71Mda8KLQLIM=;
	b=tjzj1QYoeExZScT9+5LCuvf/RKQ9nSdPp/99s/1ki2bKanEp8Fj2wfVIghKsdIMM3dkV
	 1uiRCF2xXAEs3sX+v+0or8bIQgnJyZCWw1NqCvFnWRt86JvHfzz1NG5cvi57dSvCWbr01
	 SSlRzeHlIW7Tv5YYcu/f+tNsVdF89dz2TiaFxj9cSVKCb4wqXotvpLJkeBnxv9CrfTrIG
	 vpxbKkGgei4wNpzfJ20FsxlpqMicvq/2VSr0dzZAr1EMisekWE4jPAdcH6si/umnmtgX0
	 rVvf9S+Yov3B2l9LO9fgX8bVzEg3oUoUC4s1H4o+XyrGhYN554HfB6O+i5UIpVnFFeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IwiPJSjF;
	arc=none smtp.remote-ip=209.85.222.50
Received: from mail-ua1-f50.google.com (mail-ua1-f50.google.com [209.85.222.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C4C4606A31A
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 03:03:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C4C4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IwiPJSjF
Received: by mail-ua1-f50.google.com with SMTP id a1e0cc1a2514c-99075306daaso260520241.3
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 19:03:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796958212; x=1797563012; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=otrfbtCMLXrg5ojRhKcbCHHOOjAGa3D71Mda8KLQLIM=;
        b=IwiPJSjFxqPoiTn9Y9tNN+qj6uB4gB/F3ScE5riuoTzOji5iRHwd1bDYktYGUg//Pz
         b4k/RnMNtmwrv/0GhKx+Y2bNJybb9YkrelGbbV4+RsxwEMHCE5AWPg4rK2jdXIf5ygAr
         nmp/4Cuz6BqLQyVOPH7axcMY6XE4PRs2o8H+o1OMDvXY8ciTbfLuA3+bDNr+a2TnVgMw
         y0ZwI5HWMwvUbf/VCOVgwXJeehMkrzG2zr+gse6AlhoFyTJBypFAgWGY9qQgBKJASKgn
         NEFC90y8IBmgBQtxo7GbqC8ohD2npEGikkT+9OgAwe4G3AUwlCUc3Lx3D8V1XKix19vq
         UeZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796958212; x=1797563012;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=otrfbtCMLXrg5ojRhKcbCHHOOjAGa3D71Mda8KLQLIM=;
        b=0qGl0vJZTx5kJWc4p8KgzOs1lsrY0QJ9Q0+N69pmp8TWxWBcoTI7l0Jdyx0Ga+El80
         ePftXBsWYRNSHV6VGGHden852Qrx1QLZnuUb+JfL0VfzkDfFJXsHBBcJbhajP1qDHrR0
         j3n/FZCyHZP5cw2LeOBh0sJ6OdqbmRb3yKsde3yUCW/oWIrSqIWrIb0mnMyFro9Cy39w
         cg2fHWjDPCPs3AWgufwTWv+Y75jNMB8NLNQdr2QHH/XgZaQuXqAKObj148236NxfIFmU
         1JACFxOMOkvcp0YXcXVielMGCMGopJeXaAndVqG7YZz3eFpdarCcZf8u5hblBx/nkf7n
         yfZg==
X-Forwarded-Encrypted: i=1; AL+hErFBIYDYbUh4Fqnwn9fnSb56BQ/asJEjMgvwXkmICC2RdRKCE3L/Wh+seG9AnM98fz8YCBY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFgIIgCZwlTKtmfTyffQx8zGAUHuL5iTHKVbtY9ii6RJDrzhK9O
	OsOSdZcENLSXO5/P0Y7wXMfW0YZgqp+RU9fBOf0SQvvdaxNu25vr7sLF
X-Gm-Gg: AZFdTZfWw6MtYHLtHBR9NV5GAAOQA8KwdGpXFOPxWXkA/zj6bRxxsYyE7Y5WU/98rxR
	EEXFKkgUQxFrCtLoEB85qG/Fc/c0DCwfMy/G034O1IceLYlU+udxg1bBvxmb1EOu08Ujn7klph/
	PvjQBFr/n8o9PBI868vlGzv0CZdiNytPbcttsabXPRAhvlOb09nptbHamJ3UXruIDgk1Cjt+VZH
	4J//W7W1nB2E11aOvU/MaxVU9H0AV9JFZ0BiJqnCfAIqMaIBWXnH/yx3fjmaiX9URQ18DsPYCsE
	3TgIYfpS/96yhQX9jnF3i0WL1P4SWbp//4OIpjcS/9brT1yznCuq5yFCqAZmLKnfSs9qVGg2C6+
	l8HxOoWhemfNAU/1OmQ3Wz+ZHejmOU3lV8zc6XbVzKnnjz10Mik6nsVAWruLAvZwb973wL3KaN9
	7cwCQOqmeCTNoSmZqztGxVzBuWExJTnYFbFn+VRAKimDLySkB5c1Ne4R5fBKnryYonR5yhvNOGt
	orsgo7cheEuFHkJxU6CKE8xKsdfg1q0U+mp+avBfcauuaJYUmQlXKW00sl0G4s+F8HYtxVxKiOR
	26DpjAU5xijZ+3NPxYvGvn//6SljQTFGINylewdOGJ39Bz4SiNlGnjZpq7RtR7HKO1u3Trf4JRD
	yojR1LKn9lIWhD4euVdeFzSCAMYRda+joVg==
X-Received: by 2002:a05:6102:1606:b0:7db:1e51:2732 with SMTP id ada2fe7eead31-7db73362b16mr911408137.27.1796958212028;
        Thu, 10 Dec 2026 19:03:32 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a12d2a46a7sm527445241.3.2026.12.10.19.03.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:03:31 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 19:03:28 -0800
Message-Id: <DNHKISSS4Q6E.3Q31EK5U19VXX@gmail.com>
Cc: <kpsingh@kernel.org>, <matt@bobrowski.net>, <daniel@iogearbox.net>,
 <andrii@kernel.org>, <eddyz87@gmail.com>, <memxor@gmail.com>,
 <martin.lau@linux.dev>, <song@kernel.org>, <yonghong.song@linux.dev>,
 <jolsa@kernel.org>, <emil@etsalapatis.com>, <ihor.solodrai@linux.dev>
Subject: Re: [PATCH bpf] bpf,lsm: Drop inode_free_security from
 sleepable_lsm_hooks
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Sechang Lim" <rhkrqnwk98@gmail.com>, <bpf@vger.kernel.org>
In-Reply-To: <20261207075954.1032730-1-rhkrqnwk98@gmail.com>
References: <20261207075954.1032730-1-rhkrqnwk98@gmail.com>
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

On Sun, Dec 06, 2026 at 11:59 PM Sechang Lim <rhkrqnwk98@gmail.com> wrote:
> @@ -334,7 +334,6 @@ BTF_ID(func, bpf_lsm_file_post_open)
>  BTF_ID(func, bpf_lsm_file_receive)
>
>  BTF_ID(func, bpf_lsm_inode_create)
> -BTF_ID(func, bpf_lsm_inode_free_security)

I'm not going to accept patches that fix one bug and
ignore another ten in the same spot.
Do your home work better.

pw-bot: cr

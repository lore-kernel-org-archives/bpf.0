Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796881438;
	b=dyhMkTBZIsKDhJ+5vKpkyZ6pl98CeGc5PZLxXedS4UW7DZ8t8BQ8+0cN3sgVhJnR/dLA
	 JIr3EdHEG4lkddWTBc6uUWgzCjPQx+4zYO2KeHnd/qz/AcWovJ2rXW/Lzm3Mc71+uuK/V
	 CFRfhPvLEYA1JMfkfWvvxV1hg7CrWybPYIv8pGJQuDOyplgVQ/jrVt/W3ysO75xN4Ga15
	 6bLFforAhRG7BKqOjEY0CyMM92rHSrImiUdQYlkXDOznQ0FAegA8v8dMjI6PBG8QsJFXv
	 PgF+/EeYZiMbI2du0mZvFvCHoo80cXZgTvUwm0iAdTbLfrl7KP2I+DwVBCVZvqf6L0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796881438;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=WTG6/lWNswbWMIS5PhYudmk/fpehlnkCkRzuOMXiLyY=;
	b=pWe6R2Mht8bDRHeaYzzC4FBA79r1u4w0U3yTepS9PzuauFvpdBaxE5UqnKlLFgQUL5TN
	 OvNEleF8Jg7lm5Y9LGpXrQycugPhhOxRkJGwfp1QOHYhj3vMLYbsN7QsfhX7Bq4E7qC2C
	 2fY6EVmgSdMryrNtP5bUx/akhWSEWAuIZyEmn+Ri06wFp17NJVq/GHtFX4Tz1V5D6FUjJ
	 jpevhXnFDdpn7Gn9sGWakoHjqaq4WTvieI6Q8/JgDlBbmGCoejR8Q837jQk0e2hCgk1kR
	 0XzBeXM+hWub51+jgiJvVjiAdYaJa2cf0eOXNw33B/s+zFWQ1i/5ugzJJTxkQK1J/SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jwu7UU2R;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07D8D606A31D
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 05:43:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07D8D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jwu7UU2R
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b54096b2d0so191863a91.1
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 21:43:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796881437; x=1797486237; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WTG6/lWNswbWMIS5PhYudmk/fpehlnkCkRzuOMXiLyY=;
        b=jwu7UU2RBn47LPuU2RqQ9Do8dXHVr8mkD4PUTBZAVwQvjgGt0aVjh6iBPcQjZREjY8
         RE7Gm2c12GbxHZHXG8Twnuiiul8YSgx3Fb5Ck1UZ90fxTh13RtrZCU6saw363nGA9Chm
         Toojrys/8AWaeVAwrtohWG2GWyk8y/Io+X/i3SQYEOppw0ZKlYcp+TqYYNfH08SyBx7u
         FZvWMbVTYn8klgEpchsAoiuo2T5dVapAY2ggL40clvqr9bDWbctYx46OLWkuuBkD/Ge+
         friEDL+IN81dFj56Bw+rz0cQVtzWBTdW4c+SIik+Sevh7kgPVxpR24DO2h9FkEKPJUu1
         ddzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796881437; x=1797486237;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WTG6/lWNswbWMIS5PhYudmk/fpehlnkCkRzuOMXiLyY=;
        b=Es+RVQdvfOEP0uVfwrJRUtJ7eH1GwTTPIWgNoY5G76ud3a2hDnqfZ3G5bfrrhtgRW9
         pGLTdvgmfWWdVgPpC3mSHwiXEvvsfb9SNYgBc2NAu68iblCtyD0ocuH0t8PFJNzfBANM
         jn+EKW46RsMn6I+WkvSoSuU6AtXtHxsJea50OiGHGjFbcjNhZ9zF3EPZoggXX9ypxL5c
         djuZTCzkGZ5vktitoAsDv9+dr4BOoF0rWVY4+Ql3PsudW3ZpsdgOlMwr5e0EoqPRN5nO
         PclQu7NoPHKFpNvagDQJGrOdi1Lu255d4cPh0yRcX85mu9ptksqlNQziRE31IBLcKGD5
         nCwA==
X-Forwarded-Encrypted: i=1; AL+hErG7VpmmvQdjXYsxlrOVsuEadmg+H8+enkG/zOh691tVk9PIBloP/VOsbEsPqHoo7APRm4g=@vger.kernel.org
X-Gm-Message-State: AB4q+uGvH4OjMuX5CCVwKiZbLBWk/esV2Vy3D4KxmZMoeHo1ElTv4f2I
	R83U7VHYj5oYaIVcqyFDahwHKrH0OvjbOgiUVR5usoTiripSg5DMvFJD
X-Gm-Gg: AZFdTZcw6RgFecptCve1Z/Gy6G/d2Xcz/6hnKw3u8MXuMQlTiG2zdt8w7kgjqPz51zF
	aXtVV7nE7XROq3jQeSowZ5tzCjH5LnoWjF20YyBtbom7zwNaFqVOqmUfUhyBbFaOp1UeGHed/cs
	9jWx3ku76i8mPNjgbQWett58P3vlm/r5NCInwPZLKLKSGaSbX6Q/jg3Lty3xyYDKkH5O8phL/oE
	yXvif/quHMM5labivQns0Ec1uORLZwhRWqM98KmHTMbxiCBJaw9UwbQyzet6nf3Waq1EoQ9yUkJ
	EYDP/J878yABbejkCZ/6RvYFiZ82DfkTXb1HjR5OTPaus8EDFdfr5h1Nb9l+5Oi7ZIxzXIoQGm2
	oLhTFFMT2QafF8HK4+FX4iEPrwl/WwVUHXu4oQK+O9OjRbgPPfAZwqAIeN2uESPDGIXCkh3yecC
	uWnvevW6GyV+Y7gkxFv7CmKNSXgXoQFA5zGJ1ui0CwAke/Egj0JIhslWddTULgkU/6VA+BW3c96
	mjgo6n5fDmBV+1xuvh0bdt03ZHNuFfXGNHkyUw1QEV6Ln9Q4qVwwc9cQciOfgB1YSxchhImhWnX
	5E4ViKj5a+YwqocDwRSh7xMrFbZdenzmuqwlQCPQyaMwRDHfrtfyHyB11JsJ246tNKJCu2YrXUt
	QLn64VYlVjChCmorAIJ/nOAmukBiXXh9sOpqUYcK0OXXnvrIyCb4uPTQ=
X-Received: by 2002:a17:90b:4f4c:b0:3b7:e5d1:a174 with SMTP id 98e67ed59e1d1-3b86f361400mr5079060a91.22.1796881437133;
        Wed, 09 Dec 2026 21:43:57 -0800 (PST)
Received: from localhost ([153.61.198.250])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d40b826sm2181226a91.13.2026.12.09.21.43.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 21:43:56 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 05:43:56 +0000
Message-Id: <DNGTB41UAI8Z.2YDS0R2CQAY3J@gmail.com>
Cc: <andrii@kernel.org>, <eddyz87@gmail.com>, <ihor.solodrai@linux.dev>,
 <daniel@iogearbox.net>, <memxor@gmail.com>, <martin.lau@linux.dev>,
 <song@kernel.org>, <yonghong.song@linux.dev>, <jolsa@kernel.org>,
 <emil@etsalapatis.com>, <shuah@kernel.org>,
 <linux-kselftest@vger.kernel.org>
Subject: Re: [PATCH bpf-next 0/4] libbpf: Harden BTF parsing and btf_dump
 against invalid BTF
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: =?utf-8?q?Mehmet_R=C4=B1fat_=C3=96zkal?= <mehmetozkal12@gmail.com>,
 <bpf@vger.kernel.org>
In-Reply-To: <20261210052021.119122-1-mehmetozkal12@gmail.com>
References: <20261210052021.119122-1-mehmetozkal12@gmail.com>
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

On Thu, Dec 10, 2026 at 08:20 AM Mehmet Rıfat Özkal <mehmetozkal12@gmail.com> wrote:
> Only crafted BTF triggers these; BTF produced by pahole or the kernel
> does not. All BTF on the test machine still loads and dumps with the
> series: the vmlinux BTF and all 97 module BTFs.

No. We don't do defensive programming in libbpf. The input is trusted.
A crash on crafted BTF is not a reason to add code.

pw-bot: cr

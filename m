Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796016639;
	b=OwlQIkSPQYooDG9oyXX1RLMeVroLVvwppT99G6BEgUUqOWISCVgBQ2yRI/ACMSmIrO74
	 YNrF04MCqAmIQp8hkXoLMPD4qgCpSGmSPw+c25032+BT3lf8o4RyRI4tLhaQ5lbVMyTmg
	 WVU7oDp+MG5w8xMoaXl+lQPyhTsLWIaI83kWNrtyYAvB32eTxeqhjuYl+GTPm/0Fnb99y
	 NPbf8GLsE2+ewOYPkbLkNJCM5MqgLxJ7AKKdev6zMMvTDHvc93dTUS1vmtXFXnUVwvJS5
	 4yyyY0KDjIZcZ8CGhT0Y6UvlssJiz12AYxSY1IC4X4FRzJpPIGNUc+s9doeEDdmOqog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796016639;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:Date:
	 Message-Id:Cc:Subject:From:To:In-Reply-To:References:
	 Content-Transfer-Encoding:MIME-Version;
	bh=8HOeCYB/1hF0udg+4PCL5Qvw9hRXA7kGDf5bP+m/X2w=;
	b=PesPEjIA/pAnK6vIjlXfkuH6s5wuVcNGh88pTiGHP7uLLYs7kJVc1PljrZkWMOIhE1DP
	 3DsV+Riak2JhMwIS2riGTgzf6yABEOieQs4YA9+VQyEdIoSEFt8CB4C1lvGaPkztaOmHY
	 PWCwPAQg9cMrXXaiGd1gl5BBM0P1zDdqDxOWK7QawJEbSELc5CT6ROP9Qbagn+JjnQB+5
	 Yx7v34AU90LPuEz1y5+mPoRu0dOZEJ5TIldrynCXYxnKJr3DwleSYI/yypE3DZwLPdZrc
	 GWtULK0zR5FDbZz8RnqNCkiBfaQcTKwFTNboQ16aKR2y08O8DSux0y6SSRJSYkSveTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AMQrECtJ;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D379606A31C
	for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 05:30:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D379606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AMQrECtJ
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f0464dd6b6so60309315ad.1
        for <bpf@vger.kernel.org>; Sun, 29 Nov 2026 21:30:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796016638; x=1796621438; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8HOeCYB/1hF0udg+4PCL5Qvw9hRXA7kGDf5bP+m/X2w=;
        b=AMQrECtJe4O5QmpFMO65irPd5qszUdcN6DgbDGw2UPgXS7sMEOmSZ2eK9HU1ly6+2x
         eFW9SAgHUFHqPL29gIsf8XF3BlmTHEY0dG2xk4IsA/3NRpzCs0Yg9+/0MI3RzTPN1Fno
         QKDkHfA2TE7RXmSk/jxw6kgmAJxXXOud5fjqLmSRvkXLWreIKqFTg7OtGPiNBLjVkuXn
         nYpiPjlcUlupO8p9rhEe8FruOnYdLRTnNwzgU8M79u4y3LMGXcLp/Dtf15EbqIF83EH2
         V+AoSpd+nrySTpppLTJfnOw/LEsDDeh2vMInz+z/7COBmPfZBbLjOJc5ZaGeN2jWuSbz
         DmLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796016638; x=1796621438;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8HOeCYB/1hF0udg+4PCL5Qvw9hRXA7kGDf5bP+m/X2w=;
        b=pV2oy6E6vSZt+GjL43RLigd1/OGmC2E86POYQKsQLB0I4HFGCJOYWzNoLCY6X3mGHN
         n/20eYrhRXHNvUuC7gFAyFvUDMx6RpO+6Llue3NdbIscqZai29nLMWbS8gACRhouByRd
         8L1xXi2ceo2393bmH5EDQob+U4uKfby5f2edanWTkwJcTVj70cHiGaS2qQMWpKKq2d2d
         vhGJkiS8yMtHeOGWuMncrZNonnNLvUf7dDlepGNBNsHUjVVXb4r16r6+FozvPfD6XtqX
         vGze9LTsnkuJNmEoVXFlweeczDrqCMveRRhSNKhjV47nQa4HkRtU34vcQRk06M8JlcvK
         57oQ==
X-Gm-Message-State: APuU4Z/eDSoFQb0HlOT3NV3soWtl5/x4eo8ehExsi10ay7YHA5zuLgZ1
	Pn0wgHYck8k2RNk7fGqTzYJ0prTpoxsIjV1/7/NOgapJ4xjyZrdR/zY6
X-Gm-Gg: AZFdTZdi0RaXHYSAN7WPA1U2lRF9NgqqHGw5Nu3tQgZXQWa6mM1a8l4VoUlbbFVZUl2
	cfrc78aKy8cL08Dp3vcuN7uiFtQ3cOKVRVHq5XFX9jAlNFamKR35t0ut3LusF9YTeSzeMTpI/Ef
	Cw4/CL6RgP+Fbua/Y7uTMsay3w0vVdZkSz13LC+6JQ0rf821G6/UmtuMAJuIsjEWoT+2ujW9rJi
	Lm30vwQnsQU2vXtm3/uPJpZkglAHg7oVCm9mLv+0j9C04X6TcNB25DQTF68TdZ/lhv+Sni/GTfc
	06/lUWU742krzvXP83bN6pLWBf2d7oSU1OtzWfKNoRw3upDXYZtPylVfC3neggSnUdliOs9wxUC
	U5S2YwdqBMFO/hDET6FCn4XJBDJRT6ARs8GhL32LJJfIM/UXWTbUSqkt11p+typ/yLm6uJELnPr
	zZYeWfdGCbqYzWcul481xF3OS/2sKjEBEqJAxNwIPO/vHETZQEYZDi1ivQl6KZv7UuHV6u0J9UN
	4MNyMkbzarDFMgtDbEJSaou72IsxIb3Rn2AXLUm2jPNTuelV6tIEcvnp5sUrDjKHLx0BBsgeV8+
	Dhi/NA9vxhd2llxSX5W13an1jfn7drHm6RZ039h9yxc0vwf1CPfEB3rEiqfEmbA75g/LLfC0Lp9
	t2IOozBGnWZ5smlYyI55joD9FO1EbZ/3h/YE=
X-Received: by 2002:a17:903:41cc:b0:2ee:1a20:2276 with SMTP id d9443c01a7336-2f03ef870ffmr339094655ad.8.1796016638303;
        Sun, 29 Nov 2026 21:30:38 -0800 (PST)
Received: from localhost ([153.61.198.250])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f10c9casm159853045ad.52.2026.11.29.21.30.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 21:30:37 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Mon, 30 Nov 2026 05:30:37 +0000
Message-Id: <DN8ARGULOD13.2ES34FRWS1M2B@gmail.com>
Cc: <bpf@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] lib/buildid: Prevent overflow when aligning ELF note
 sizes
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Thorsten Blum" <blum@kernel.org>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Eduard
 Zingerman" <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi"
 <memxor@gmail.com>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Song Liu"
 <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>, "Jiri Olsa"
 <jolsa@kernel.org>, "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>, "Andrew Morton"
 <akpm@linux-foundation.org>, "Shakeel Butt" <shakeel.butt@linux.dev>
In-Reply-To: <20261123142510.51241-2-blum@kernel.org>
References: <20261123142510.51241-2-blum@kernel.org>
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

On Mon, Nov 23, 2026 at 06:25 AM Thorsten Blum <blum@kernel.org> wrote:
> Commit de3ec364c3c3 ("lib/buildid: add single folio-based file reader
> abstraction") changed name_sz and desc_sz from u64 to u32. As a result,
> ALIGN() could wrap malformed sizes near U32_MAX to 0, which would allow
> such values to bypass the overflow checks and parsing to continue with
> an incorrect note offset.

That's not a fix. Nothing is broken.
Only 0xfffffffd, 0xfffffffe and 0xffffffff wrap. They act like size 0.
Size 0 is valid in n_namesz and n_descsz and gives the same new_off.
new_off still moves by 12 bytes or more and stays within note_end.
Such a note never matches: that needs name_sz == 4 and desc_sz <= 20.

pw-bot: cr

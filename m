Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796463490;
	b=Uu06D4TivwzcfYFleOm+jyoNvZWh7OoF484FzVjBrPClwBoq6ip7KMWPr1CITbgEd+MD
	 qjnpGbcemeaVk0Vbbhk1kBz6eBIuZiKOdTf/W0INUEbTMyDRw+qep0dtmQuDYA2atfd/J
	 vA7/y99Fb4BBipfCh/wRAR/34AkVKdtJ7Bzr8TX78H+RWUBL7+AJjXAm6sDrugvE7Q0By
	 dWJNwGIIyf8y4j8fVNb7Q4DqquVccne0P3wU3q0gj8MB8bMsOwc5vihwjhwTNMpLyr7vl
	 7QK6wdQQh+ikrJDWqvaxdkkxBAico0bumhJOa25m4LQ9MTuWZyKg1Beh/KVhysf9Nlw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796463490;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=+zpTkJnhB6JpktRgvib42QtbtTWJ16DLQzIbnHp+k1M=;
	b=tJ059VpuJ4EOndjTIKT6gAUqVzk94O3Ddl+T7Vx+OMPitktKVbX3OBOXHLbIvRS/UQtB
	 HwN4qJkT43MfbSM7zyE4Zyi93M0D9ReWj/imbapp9qmlAr6us+gwxwl8y5zz0IDcdzL8q
	 lM938i17jEXMqWZPBRp3qeEbL4bZunVSeNBCFWXwx3U0WHE7fMsB4J40IZcIkCZJQud8m
	 RgEGdfMosU96GSV6wzs9sUI0VtYXgF5g6xuDs2t8wlRcax2PRHMCOpTOWWwFSKPLnwfte
	 3NZuikwDObUG3bWwZUsbw9+vPYqt6TUoaip8Kpg14o9rrS5VmsJsqq7IqAgWedruvhQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dm1czYwm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08416606A322
	for <bpf@vger.kernel.org>; Sat,  5 Dec 2026 09:38:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08416606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dm1czYwm
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f03eeda984so10623055ad.2
        for <bpf@vger.kernel.org>; Sat, 05 Dec 2026 01:38:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796463489; cv=none;
        d=google.com; s=arc-20260327;
        b=UvHBMrbwosXJfF6E8gQ1lSPpXomM6Wu71mZI/04caQOhyedSbbWer6/+9THZNOcicu
         IspZY5CNCV9jlWtz/QtpLaRLFNSEJHpesHYFixDPNgd5O6+hBGTLQhHv6pQYt0POblFP
         dSAULHzL+jwA4krxJBk9OfRh4O9xQfK2LfX8OIvTPIDkATW41+0XcEMpn0TbwTpsbAEc
         Psbjj8k1sujVKmwTbH4b7Nb2xSl6WCF6+rDtPuh/XpXo/Wu73jQ+b/Kev/KPlAdtc3Nx
         LA0WHSXVQQI2/wggjaOul+m7Rs6PhhIYEqScfeNKiqwTVoHmkvdB/zm1hbbHgOCVDuEX
         TExA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=+zpTkJnhB6JpktRgvib42QtbtTWJ16DLQzIbnHp+k1M=;
        fh=wXYJ3AZ8Gzb9VGsuUclcvYptdssufix37v9U1nZGdIM=;
        b=mXN3PuwfSmfWMI/ll2kDAmxvSOlr1TKzQvv4m4npIhmCb35ZowtWEFF9ZcMbwE92DM
         WCJtOyaQEgg521l4eYOypmrPL5r/r1EXfXwDLdhfNYcJK28cA61Bbar02lDYXjUXVw98
         /4Z+IDM70qsO9VHBpxjHKWQuytRrIEkI4z2qQeqyP190+4C849iH4+0PF7KrsmJzy+JG
         Aw/dqz39J/pjomDW7U55xDcvcRCGxz1WJXIMVRK67gJ/RrghHZtrT9SkCsYpwQiFVsaN
         Djcdf7U0/XhP89IlIsqn9bIflG3XHha4GjwjcBeOyw9jf3GZpPRK4bTgQFDA6o/OGlKt
         4u1Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796463489; x=1797068289; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+zpTkJnhB6JpktRgvib42QtbtTWJ16DLQzIbnHp+k1M=;
        b=Dm1czYwmX+w3PkTn8myNixxIFrLdHhGqqaDW9wqRhe91RVPdAob1gugLTwtNg5hOr2
         E8aorWDo+JjIaT+vjzmd6j5YDXccHUe48Oj4CbI6QXI4mOP7lNYDY+1RepFZr//0Zqy0
         yD+nbMdiYuE8eB2eA0x8nPq6O3l32uTBtO4QJXfX5B0P0uJuMZU5CRUk5Y7AwQENIyz2
         RmBNVe4y5EP1WF3EAZsmd8hwc9nkxUCHkdRIaZB4PEKd8bKqAq5NWnw+ReRHW6EjuvLO
         LbzicIAh3ZEVPaJPSunJYGYOZFbGFXBWgjH7SJ4FNo1V1yBSmQdI909qI4hunKhCyARh
         3fmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796463489; x=1797068289;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+zpTkJnhB6JpktRgvib42QtbtTWJ16DLQzIbnHp+k1M=;
        b=YLCsNaxnhExTsl7eqZ6T6n0oosopzittpANpdwPJ9i1bckNTRSmA9NnUG4NzaHFZWm
         ewSB6k1cu38k9spD8xu53jjNffHToYwWe7YJFv9Oo8xc0Gce12AQwzkwilfEkET35fKw
         Ow7ZUBNDOZ423lOtr6YF02mr2+h4qOE3HXW7JscAXpMliAJVdEc3xS1jhD91bFNYlkMT
         ylb3yNluFyCFeSQtf6Z14cce4R8Q8wRROE4BJYI+WlHBWDEHzo9wJk2gBuQSZ5YG0reB
         1ptnt/SA0IwaK5ZMDKBvoZ4Mmp+aZBsmnapXqqJwzdUKHjCFTADgGfLDN7dsgOBoJn0d
         BkRA==
X-Gm-Message-State: AB4q+uF9QlDy/qS9ayOanDk2ZN0fpVICjbWj2pBrFbhFCGsbPTQgr5ac
	wLbPoedJnWyD8inWydoOFoLZFxM+2vClkjIVhHYt5SodQLjzOTy7ajjqvl38naw5u1b+avXL63w
	CWMuIf+I0hEZAtyz39J8sMWLHOkQpK6s=
X-Gm-Gg: AZFdTZdjNRryly4CrI5Obcz+FfpwAGzUv/o/hDfwODBPtPJsbT3g5bhNwYaoXdsIwkJ
	OZHxcURDr0p9oRxLH6xKIpD72kjKtBVft3e6teyjeNKJ58hgbcYZiPR7+izLV0SVY8BOWqrI0Ts
	s8U6T9YqIhON/7gCHn23dzZtywCFop3nwXTMAGPD7tDw37c2sdVZwKjwV/97nHE5nZ+nOLdpODT
	2WYmsOvqO9JliP4fsBRnpCBh9nVJZ4Eutb43Qy5yN/RQCxFbFiABn9X42vjEsoqPV5e7fzw47ur
	AGHdvF4iQs7WoAV6nO1VaUP2tfG4oYPrzJUmcZZM2SiRiM3bA16FEFIFUYQ5GaVa1hw8/r0Kkx6
	JjbxiYfRCf6QRhDEVvx9tiDAPp3rZ0E0PpwaVyzThmfzmO8bqLhxTWGbQ
X-Received: by 2002:a17:903:1a0e:b0:2f0:a586:81d9 with SMTP id
 d9443c01a7336-2f1ba223d7dmr46004335ad.50.1796463489276; Sat, 05 Dec 2026
 01:38:09 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204065906.1256-1-denghaowen59@gmail.com> <20261204065906.1256-2-denghaowen59@gmail.com>
 <CAEf4BzaYgGrBnLxRGnjeCK-gEUb7X1Tg8NpHpB4=9P+SrUSUrw@mail.gmail.com>
In-Reply-To: <CAEf4BzaYgGrBnLxRGnjeCK-gEUb7X1Tg8NpHpB4=9P+SrUSUrw@mail.gmail.com>
From: emerard <denghaowen59@gmail.com>
Date: Sat, 5 Dec 2026 17:37:55 +0800
X-Gm-Features: Aa3M54rXU1A6J-K_85DAIgLZw-pMmXih3XKn3X00Ig9RMpDHmlzRKe0i7nTBW7s
Message-ID: <CAH8Ge91mRo-jSJ4LEg4vs_UwPiwVUX4vQWk2xhizSHpbt8pP+Q@mail.gmail.com>
Subject: Re: [PATCH bpf-next v2 1/2] libbpf: Fix integer matching in CO-RE relocations
To: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Cc: bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, ast@kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, 
	martin.lau@linux.dev, song@kernel.org, yonghong.song@linux.dev, 
	jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev, 
	corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org, 
	deso@posteo.net
Content-Type: text/plain; charset="UTF-8"

On Fri, Dec 4, 2026, Andrii Nakryiko wrote:
> should we just special-case "char" or "* char" explicitly?

I checked v2 with both BTF signedness values for plain char. It
matches signed char when plain char is encoded as signed, and
unsigned char when plain char is encoded as unsigned. So the match
can change with the compiler's plain-char setting.

I'd move integer matching before the common name check. For the
exception, I'd special-case plain char only: if either BTF name is
"char", require both names to be "char" and the sizes to match,
regardless of signedness. Other integers would still match by size
and signedness. That keeps the bool/u8 and long/long long cases.

Does that match what you and Alexei had in mind? I can add tests
for the mixed char cases in v3.

Thanks,
Haowen

Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797651541;
	b=4c5cJxi2uFgpT0UaBE8ZQmD2JS9zZ0kZUd39m9hMjEt6iZxBG7qUjf+d33kVBJHNLHjd
	 2NUfX3h5VTOq3LnYpBMLnX6UfROubqbj2Lu20+e4MSt0RZ7ZY0D7bBBJG1e6e3vtpqR/I
	 i09q7WitX2hXdfeBvkwNWjtxNtntJf+3EY7X6pkkQwJSpfSexM3a3LTIvHHcloLoI4HZT
	 ofxr8gc9s64SKUAjNXkbOBd2YR7iDDs0I5ixkITtKa3dQcRRh7ARAxGElnejwXyLEHLnd
	 X6q+o7Ajeijfg4KrqXLUwJx1vvp6YadzRgN3xGQjwXFNe8FTtQB4uETxWsl4GQux6tQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797651541;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=IafUVInd0RnQDFfz9zO9/JNRfSoO1/WjXRGUL61Q0rU=;
	b=AzUa3GZpmUjIwBg8teyN8BJs/R8ktloFL/vmTxofUVCWFzoIKwC6mAnY4rwqB25vNoMi
	 AqsDh7S6PMOVHejrIi1vI/AVZaGjOMZj1L9z6lif1heIjFKJ+5Nrr1DHkoO3o83+uuM9m
	 hkHWrwQ9jdskAZMHqzrivD0AXM7m37J2qjev5NslDGQpF19PudA79STGFlWDjrKdnVy6X
	 sAKzBd0v/xM5eb6upSqfSJfTPn5cLtAmZHFuqW1pTCKc7NitlzKts1HMyscI+gtvgrMpw
	 u9Zub/LKpD8kN4MDsdmCx/extWzsZX4/QQ4SnIFSBHsjEGZTKllrwDVyCaE4/mzcYhw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JMNilarn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17A6F606A32F
	for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 03:39:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17A6F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JMNilarn
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-71ad5f20016so1780686eaf.1
        for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 19:39:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797651540; cv=none;
        d=google.com; s=arc-20260327;
        b=Qjp3506iMJyg7sA6hSg3xa6XQOsetU7cTqAFLlQxbi+DCS811n42wSrrFPoHm98vv0
         Uy9DSKrzNxJ1/CFoyrwQ+/WkCLFeNLvzhOb7Cc9wS5hEtOVozOvyoepswwSJgw7o3qxH
         SMSOkF1nOfM4uc1pAn5Rt2W6fHA9z2SAaXtWxlAEDsu6mLC6l81jh1KkHMtzzHrpgGez
         RD2NlSXZlkTI3TjVUokeTp2zcvm9+sCbiAdlUvGYAcsLEbNspjAC7dnpYlOGDSYACT2f
         IEDN4e8A3WsYRqTO/y6pB/Q3IPjY4C8xz9Roq0dUR40Oig/Yr5xKLpwhBpon6CVckttg
         iwgw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IafUVInd0RnQDFfz9zO9/JNRfSoO1/WjXRGUL61Q0rU=;
        fh=RzkUetFMaPoyG1Lk3ijF2gWn1tQRqhaHEx+ftyHhimM=;
        b=iaTHcDddNsbDL3r+7jlE9wuaQ7sokxPpsWrhLDT/G4K4o8P1eh8ec3ZbzMyoJjgBE7
         lOoImGXTPVXRJ0bjUYexN25Y5P1hnM6EgmZHvd+4bqg7kNnuPvQ4PmjfvV//09DAJBAK
         2TbY/UAkA6GMKvUunFy0dj2QM+WU9s7vw9w2D/LscaROtTgvSi8zwFDbpifcJ0TJZqlC
         4AioE18tAhfWL6VP/rPcDZvO4KbQ+Jc3g4uwanTlYxix61Z6r7Evv66eUC7pRhu8nBcN
         1BN0SSYLoW5P7epA/lq42j18KoLdcSeLk36j04xrgwnW7uvb9Sz45jOUZq7nODXCvEUX
         uIrQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797651540; x=1798256340; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IafUVInd0RnQDFfz9zO9/JNRfSoO1/WjXRGUL61Q0rU=;
        b=JMNilarnyLRDXNeRLEFP4ivrPrp/mFODdSWYYJGQzRKAaUr0yzgM6ASSa3gOJbZ8HK
         Zi2REWEKrnP8QZkLBQciJYTbL6p8vaAyvgNY6OBBMxyZuOfD+7tVXUwV0kyNhwZAo+5e
         mO1smxhlNAUJMyuMQKqzulRPvzJxUkB3xZy6mInrme6MFrHKAN9pzI40afjDrFrue4F3
         BN60XY+dD505uMu6pzr5Lr+BiXb54a0GTGOFrSfM0Mg9OCQuVSp1G4fSKcemTV2Uy7TM
         vjo9qeImjMNHe2d7X65/cG8lS9tKEosEeacuzF4JMZ4Rq7UxDnJ3EB0JjSxYY8pkjf1G
         9BvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797651540; x=1798256340;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IafUVInd0RnQDFfz9zO9/JNRfSoO1/WjXRGUL61Q0rU=;
        b=S2ULAC9YKTYoqfUJpr+0vMVvXgU4I9l5AYtNpBDYD9lu/hv3e+M4RUmzoIMYXemJFa
         klcyAL1tOzCTEujOeSHC/yJrngahAAXNCp+8PTWw3H5imWEKUWZ8/J3YSlDPuCyf2+o6
         pof32t/atdwuFCLV3086VKEJ70IW3so8FEondGesUEMD7nGH72GuA04EGRmVZK5ru0qZ
         517YIvPUeUDetAQYAxUg9coHowAJGV57P7eb4qZQKHkP0uYdPSavG9KCYpoJ7/kzMai5
         HX10YTLupFo7O4zpulFwHg/+U7OD31YqfV0X+BlHKyX7/Y8YcCWwlf7JIYZqI59IUETd
         jgSQ==
X-Forwarded-Encrypted: i=1; AL+hErFv6TXvbm5isGHcgCUnF5fjaHYfyU3vOw6ymrEKDTuRUKuG4ZYGk0dJV+DNloSnUJWXgSg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEy4xyGdWhXek4H9CojKc16qVO4Hh4gG8ZWJr0hdqjDomQJiW7r
	jNfkB63B0SRYLktuzjBcXvcHFaVFOlFOH/WitAuAxr3tOFYWbo9Lq6G6EdQ+7BGVAAt5qG8IGrZ
	kSHt6uR1opc4uR3apLfsyJQbo2YjTd6I=
X-Gm-Gg: AZFdTZdnahMjHUZlizo9/aevHTRsNK/SZM24/SWb79rMu01bNt4DtMBvyOXWX2nXSxH
	d84KiDgfZArrzoE21mZoIm5lc+4NYmaELpU3xY+5YqhVoQhV85Ltzk8RtI1zqX0+YOEEVJVyunO
	QxN2MUs93UDYQqj38yryf+a4yRViETTaT+ojFH3NYm5LBQUMjRLs4myJqEPtjOZpJQuZdjevVxT
	UIbpoWTOH43gP3DLvt8DUDX9VO89xAqJlQdscKtyyvbo5qmm1GBTmvG2DGSwMFW/BDsalm/0+bl
	6O+6rroy8dsNHG4XHqPtPi0aNsmMpDX2yVTxm2Vx/5+fyj1fVpkgG8nJgTdhrAhKjR/G/3XfjXB
	Fed49CzBQTqpV9EvI7/GaGPWYUI7um6YWCEkVqUivcfLRR9jafEid18uEfkZgHoMldvZf242knZ
	O5KT+0keaJqx7xWYLwLbU1/Wmtq4gI6Swq/T++rsxH38pzv8hC0xBcNzLHD1RoASFiTWArOXC3
X-Received: by 2002:a05:6820:1395:b0:71a:f390:ae50 with SMTP id
 006d021491bc7-72ecd8aed91mr256482eaf.84.1797651539949; Fri, 18 Dec 2026
 19:38:59 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218094821.965419-1-bjorn@kernel.org>
In-Reply-To: <20261218094821.965419-1-bjorn@kernel.org>
From: Jason Xing <kerneljasonxing@gmail.com>
Date: Sat, 19 Dec 2026 11:38:22 +0800
X-Gm-Features: Aa3M54ptYFyhDgOqbiGYh0cF1D9EqBP3fQ1njilowjezmgT6LPhloHfL4IThmzg
Message-ID: <CAL+tcoAyfMAmCjQOO88FQuYXFuAuxrjj2foBe9dODp=h80hbag@mail.gmail.com>
Subject: Re: [PATCH net] net/mlx5e: xsk: Don't call virt_to_page() on UMEM
To: =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
Cc: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	"David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, 
	Jesper Dangaard Brouer <hawk@kernel.org>, John Fastabend <john.fastabend@gmail.com>, 
	Saeed Mahameed <saeedm@nvidia.com>, Leon Romanovsky <leon@kernel.org>, Tariq Toukan <tariqt@nvidia.com>, 
	Mark Bloch <mbloch@nvidia.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org, 
	bpf@vger.kernel.org, Stanislav Fomichev <sdf@fomichev.me>, Dragos Tatulea <dtatulea@nvidia.com>, 
	linux-rdma@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 5:48=E2=80=AFPM Bj=C3=B6rn T=C3=B6pel <bjorn@kernel=
.org> wrote:
>
> mlx5e_xmit_xdp_buff() calls virt_to_page(xdp->data) before it checks
> the memory type. On an AF_XDP zero-copy queue, xdp->data points into
> the UMEM vmap(), where virt_to_page() is invalid. The XSK path never
> uses the page, but with CONFIG_DEBUG_VIRTUAL=3Dy on x86-64, the
> translation alone hits the VIRTUAL_BUG_ON() in __phys_addr(). Any XDP
> program that returns XDP_TX on a zero-copy queue triggers it in NAPI
> context.
>
> Sashiko, an AI code review agent, found this while reviewing a similar
> AF_XDP fix. The AF_XDP selftests have no XDP_TX case, so netdev CI
> does not hit it.
>
> Look up the page only on the page_pool path, its only user.
>
> Fixes: bfc63c979690 ("net/mlx5e: Remove redundant page argument in mlx5e_=
xmit_xdp_buff()")
> Signed-off-by: Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org>
> ---
> Sashiko report:
> https://lore.kernel.org/netdev/179754629455.3147.9179560257079764002@kern=
el.org/

Thanks for the fix.

It would be better to put the above link in the commit message with
"Closes: ". No need to respin for this, I think.

Reviewed-by: Jason Xing <kerneljasonxing@gmail.com>

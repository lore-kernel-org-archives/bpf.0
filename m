Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797607718;
	b=dw5SApj3cR9EC70wHpAvCn2MdEI40GuI3cFkSznKcrXyNt1mlkVhFO5s35LeXiAsZQ4X
	 YPNhYYgkLLLUNDXuy8ncIcy3UB8gY1bUqmTrAO2JGeYrc/TexGK4dHzR4b4xf6WiCUoqy
	 Z/BLZgoJCmQ/xuf/VGCZdABeIB2nTmlyniMaxdsxmanb9IoVB7eh09Krs3Rkel3zaevWt
	 oK/9aFTE9mNa70t25urx4zreNmP4NhiTTyGI32gxLGNVTL/vJJTjsAEo83qhw+diC1J0g
	 4GtRvOZlySMZPZDVGsNNe87TvP3p7BLW1bsFEpN8HVO7z0YUv48aGQkIg+LvMXWR4ug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607718;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:In-Reply-To:References:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=bhXcMddhfc9TNc/Us8DUf7fV98dTgbXw90pglQr2oTQ=;
	b=Yka4p6sxmPWAwn3MHeDr9Hw9Skwt01/114EiSKrr0tdb4PBl3fwa7aEnCMaGRxcPFXIs
	 x7J+IQ/OBzRUlCpJW2gBBNlDi7Cwq1oEsoTfn9fa0KmQ4dZ98rDAtrhGkr5hWGZhBJ1tx
	 RjOc2ZK2FpvHlKSztbjltjeGREsN6ibJ59TnLHlKGQhGfnip4LpB9aHPrSILbEUFuSN8D
	 thNwuVl8Q1X3n545GXY3cp485d4zavNA6JmDw+R41iq0cCaHFlTeaAYwfLtxgv+t8Ji87
	 EVXH49lB9633VKKEqtSA7GT/q0Kotx0RxX7MGmS1t+le/2OWbGgambtG+j9d7wHZ0lw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cer2G9Og;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.53
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2211C606A336
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 15:28:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2211C606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cer2G9Og
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-921d556c05dso8904666d6.0
        for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 07:28:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797607717; cv=none;
        d=google.com; s=arc-20260327;
        b=BttvnGOGFi3Q9FDtGsZBg3yDm1oTNSudTgZ75fwKZ52C9o/tZI/GHtBao5dunnp6wd
         pxDH3QDX6QhHSzq7FeEc3DutGwxnzsWNsypPygmXG1juIaS0WWWzEUAfc716CnMXQytU
         T18nYOn4W0Lbn0COMHTiKqrJ9e5LfNfHnla4nyRyzIyg2jpimBACApIdSlaXJQnBgbxM
         s0gJMuVr3SJPkW5lZ1Z/OXD4pUzBqscwFtvQ1ud4Blmm7pI6Nc+nYyfqehJzMuzJLGFb
         HUrCsW/Gk1oLflC80/WKAgOK80yOMjtE3B1WGAMakJC7T5iSPg7VKowF7Roms2aK6lMn
         yjeQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=bhXcMddhfc9TNc/Us8DUf7fV98dTgbXw90pglQr2oTQ=;
        fh=XffTLmc5vFtbpU26LgC0lElXzj9p7v6Iy+cfxoOxESg=;
        b=T/fWAyicZqDEcwRb5WNB8SxHKka9onLqAqbTJPLJE9a2/l+r2G7izCRwzqaH/zyb2I
         u0gpkF5kAs4iMytHuq3GTllpdi2nXqJ36mrE2kxmiITRheb2XKFXPKAso2//hCAIfWhG
         g3frWGvZhnVAv7GDFcgmKb6/9VhxFVPZL797LJHZX0DkHzfd8yMxz3oGnvkaS9dLPLox
         m18MER6plNvBYK01sSP4BzcLUksnh1bl7dwQP1kypupXfBdZkVVP43Tb1c6b0l/WCkzK
         YUESxf7SPW4ncLlEg7py0Wc5NRscr9xSn8eb01Lahi72UzUffA0FLjK1BHlaAdZC5Iyo
         ZZuQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797607717; x=1798212517; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bhXcMddhfc9TNc/Us8DUf7fV98dTgbXw90pglQr2oTQ=;
        b=cer2G9OgJVQ6FN1RPZBDf7RFM+uWjhBzj07Wb+HyR3DYqImT+qm4hBgLTn9h2XnOeS
         ujsoySIoOMWGoG2gtN5xRKy6bmjalxSzeReUDcat3s6Cp2ucd94lqyILJsyW1POz2nTR
         6wLNKU338593Ycrj9X08ox7rWoW0SELiR+dZMdefv0uLsrrhBMp+DSGZzob5XOW1OO9q
         zl5ys71fQTbXWCgO5/Gw/WdK1V3Nb9bKatUHOGXNY00vf3dv7BQ7IJQMvKrdMgZ8JaYl
         t7iishn17sUTPX2n9QDN6UoXohLWOBaT8pFqehALO/CPdsAB+EN2gUU68pQ93h8Mzr4S
         JOaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607717; x=1798212517;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bhXcMddhfc9TNc/Us8DUf7fV98dTgbXw90pglQr2oTQ=;
        b=CEZhqVNF34ThZG74TMG50RptQEpR8vw76ckJmhZ+39XeuDKnyl2k4kJWo28muwO8Ft
         GS5jY0DYY+j4DAJDRFkMfWaMFIwE9mmaybTj4TylMddaUVkKgKUEYt/m1Z5Lvy9FcU/7
         gFOHPafPkX9lb8blhlGcKZHNIykXpaWwDoMyvQRS8/1r52snFvMiDHtDklqmiD+tuNRR
         6ICjUB5A3hsbr7XltjC8u+29PM9bjeNSgUQ7PtqE/aTKWTnR1MyWZYcSyuIQ5I9dzojP
         raKIFVYfe59qc3IeCaetSqiDkEsOV8XDGskbAtRUcLWZR9BBkkdyECIgHA7+mhf/cGWP
         UbLw==
X-Forwarded-Encrypted: i=1; AL+hErFiml83H1eKVpnwk6/gEZOEbjJYF5pFQF8DDB1K2Cpd71xX9w8jRN4LPntjHVy6DCowZhs=@vger.kernel.org
X-Gm-Message-State: AB4q+uH1Iwlka0tvX6GCUYOmS8lyTyRsckrN6+0M5YgAcEGdnLTSvT/i
	CYZeJ+v9z/vpDNlRWE/OEl4kpXVz2fdYkmTSLAdT+InUkva/urDqf3zW/t7OO1ODcRjYNKmF0JG
	Lfwfw2mkogDO4S1ubVUI/0uqHngIx6i4=
X-Gm-Gg: AZFdTZcnYYNqbCjp5W0q4Duc5M1W6N0ySfA/jcuO/708RZpCZJgjCEC/rqKkqcPBmrP
	33hqoV84n44RLWDZ1vP8k5vK22Kp43XN44X2M0mpa+K2S1smFcFcUtcBegNIj6MKDRAiV3sqLQ+
	gEaTjYeUZcWymYLm4J+DE//Ra+LO2sTgSgV6+JC9kphYPDYQ0LW7M553Kx7N7EjdnUteUXdgBdq
	jzK18jHbc11YIXHF0SG3zHDMb9h6akPeSHphv02VfCwwZqlOg4cQBY/iOat32JmYK6Sx9/lJkDq
	HRAL+HjBDcabDXKtfWk+hYO9HzC4LxPuacM5u/Z0mxmry5uXGKkRdk9TMHg/9zE9pl23fudSwDF
	maUIh3aXKjcEgRp8c2FFEq81GwCz24OUAWoBbEmaGmrcs7bDlEnipnUqDFgo=
X-Received: by 2002:a05:6214:f64:b0:923:c1b3:f9bc with SMTP id
 6a1803df08f44-92469a0b0aemr4140706d6.19.1797607717072; Fri, 18 Dec 2026
 07:28:37 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 18 Dec 2026 07:28:35 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 18 Dec 2026 07:28:18 -0800
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Fri, 18 Dec 2026 07:28:02 -0800
In-Reply-To: <179756854528.3144.17912419392224309999@kernel.org>
References: <20261216151816.29692-3-samsun1006219@gmail.com> <179756854528.3144.17912419392224309999@kernel.org>
From: Yue Sun <samsun1006219@gmail.com>
Date: Fri, 18 Dec 2026 07:28:35 -0800
X-Gm-Features: Aa3M54q0D0IBacdCTCqoN03vF-KGh9zoBau-kVQwHEOq2Aj7dUjgkZQC1_OwJCw
Message-ID: <CAEkJfYNexwUD9ckjtSgas0yeqJOj64j3Yt6_0ptM2J=bSPnrrQ@mail.gmail.com>
Subject: Re: [RFC net 2/4] net: rtnetlink: Check request credentials in
 cross-netns newlink/changelink
To: netdev-bot+sashiko@kernel.org
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, willemb@google.com, andrew+netdev@lunn.ch, 
	netdev@vger.kernel.org, linux-rdma@vger.kernel.org, linux-can@vger.kernel.org, 
	bpf@vger.kernel.org, bridge@lists.linux.dev, ipsec@lists.linux.dev, 
	jgg@ziepe.ca, leon@kernel.org, jv@jvosburgh.net, mkl@pengutronix.de, 
	mailhol@kernel.org, subash.a.kasiviswanathan@oss.qualcomm.com, 
	sean.tranchetti@oss.qualcomm.com, sd@queasysnail.net, daniel@iogearbox.net, 
	razor@blackwall.org, idosch@nvidia.com, olteanv@gmail.com, dsahern@kernel.org, 
	steffen.klassert@secunet.com, herbert@gondor.apana.org.au, 
	maoyixie.tju@gmail.com, xmei5@asu.edu
Content-Type: text/plain; charset="UTF-8"

> Could the skb be passed through do_set_master() to the rmnet callbacks?

Passing the skb to do_set_master() alone wouldn't be enough. Neither
ndo_add_slave nor ndo_del_slave takes an skb.

> If not, could the commit message, and the new comment above
> rtnl_dev_link_net_capable(), describe these NULL callers as reachable from
> userspace rather than as in-kernel callers?

Yes. Userspace can reach the RMNET bridge callbacks via IFLA_MASTER.
A NULL skb only tells us that the callback lacks the request context.
I'll clarify this in the commit message and the helper comment.

This series leaves the existing RMNET bridge checks in place. The
tests described in the cover letter didn't exercise those callbacks.

I'd prefer to handle the slave callbacks in a separate follow-up to
keep this series focused on rtnl_link_ops. Would that split work for
the maintainers?

Thanks,
Yue

pw-bot: cr
